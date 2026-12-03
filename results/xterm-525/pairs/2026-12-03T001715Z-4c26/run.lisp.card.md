# How xterm acting as a colour VT525 did against DEC VT520 / VT525 (DEC Level 5)

xterm set to identify itself as a DEC VT525, the colour member of the VT520 family, in an 80×24 window. It stands in for a real VT525, which ttest cannot run. Screen checksum requests are disabled.

This run recorded outcomes for 40 behaviours: 32 pass, 2 refused-by-policy, 6 unobservable.

<sub>Verification of the rules themselves: 32 awaiting re-verification; 8 draft.</sub>

<sub>ttest scorecard · terminal `xterm-525` 412 · standard `dec-vt520`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Opening a gap in a row](#ecma-48-edit-ich-inserts-blank-characters) | A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. |
| ✅ pass | [Deleting characters from a row](#ecma-48-edit-dch-deletes-characters) | A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. |
| ✅ pass | [Typing in insert mode](#ecma-48-edit-irm-inserts-written-characters) | A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. |
| ✅ pass | [Blanking out a few characters](#ecma-48-erase-ech-erases-characters-at-cursor) | A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Scrolling the screen content up](#ecma-48-scroll-su-moves-content-up) | A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. |
| ✅ pass | [Scrolling the screen content down](#ecma-48-scroll-sd-moves-content-down) | A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. |
| ✅ pass | [Scrolling the content leaves the cursor where it was](#ecma-48-scroll-su-sd-leave-cursor-in-place) | When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Setting a scrolling region with origin mode on sends the cursor to the top of the region](#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | Origin mode makes the screen act as if it started at the top of the scrolling region. |
| ✅ pass | [Scrolling up moves only the rows of the scrolling region](#dec-vt100-scroll-ind-scrolls-only-the-region) | When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. |
| ✅ pass (animation not verified) | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. |
| ✅ pass | [A text style stays on when the cursor moves](#dec-vt100-sgr-sgr-persists-across-cursor-moves) | Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. |
| ❔ unobservable | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. |
| ✅ pass | [Inserting lines inside a scrolling region](#dec-vt102-edit-il-stays-inside-scrolling-region) | A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. |
| ✅ pass | [Deleting lines inside a scrolling region](#dec-vt102-edit-dl-stays-inside-scrolling-region) | Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. |
| ✅ pass | [Printing the displayed page](#dec-vt102-printer-mc-zero-prints-screen) | The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. |
| ✅ pass | [Sending raw text to the printer](#dec-vt102-printer-mc-five-routes-to-printer) | Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text. |
| ❔ unobservable | [Returning from the printer to the screen](#dec-vt102-printer-mc-four-resumes-display) | The screen starts with EARLIER. |
| ✅ pass | [Printing the margin region or the whole page](#dec-vt102-printer-decpex-selects-print-extent) | OUT is outside a two-row margin region and IN is inside. |
| ✅ pass | [Ending a printed page with form feed](#dec-vt102-printer-decpff-controls-form-feed) | The same page is printed twice. |
| ✅ pass | [Making room for "zero" characters makes room for one](#dec-vt220-edit-ich-zero-parameter-inserts-one) | When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. |
| 🔒 refused-by-policy | [Selective erase of the screen spares protected text](#dec-vt220-erase-decsed-skips-protected-cells) | A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. |
| 🔒 refused-by-policy | [Selective erase of a line spares protected text](#dec-vt220-erase-decsel-skips-protected-cells) | Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. |
| ❔ unobservable | [Saving the cursor also saves whether new text is protected](#dec-vt220-erase-decsc-saves-protection-state) | When a program saves the cursor, the terminal also remembers whether text written next should be protected from selective erasing. |
| ✅ pass | [Erasing "zero" characters erases one](#dec-vt220-erase-ech-zero-parameter-erases-one) | When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. |
| ✅ pass | [A soft reset switches typing over back on](#dec-vt220-reset-decstr-resets-insert-mode) | In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. |
| ❔ unobservable | [A soft reset makes new text plain and erasable again](#dec-vt220-reset-decstr-resets-character-attributes) | Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. |
| ✅ pass | [Scrolling stays inside the margin box](#dec-vt420-margins-ind-scrolls-only-margin-box) | When the cursor moves down past the bottom margin, the terminal scrolls up only the text inside the box formed by the four margins; text to the left and right of the box stays where it is. |
| ✅ pass | [Inserting and deleting characters stays inside the side margins](#dec-vt420-margins-ich-dch-stay-inside-margins) | When a program inserts or deletes characters in a line, the rest of the line shifts right or left, but only as far as the right margin: characters pushed past it are lost, gaps open at it, and text beyond it does not move. |
| ✅ pass | [Inserting and deleting lines stays inside the side margins](#dec-vt420-margins-il-dl-stay-inside-margins) | When a program inserts or deletes a line, the lines below move down or up; with side margins set, only the part of each line between the margins moves and the text to the left and right stays put. |
| ✅ pass | [Copying a block of text to another place](#dec-vt420-rectangles-deccra-copies-rectangle) | A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. |
| ✅ pass | [Filling a block of the screen with one character](#dec-vt420-rectangles-decfra-fills-rectangle) | A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character. |
| ✅ pass | [Erasing a block of the screen](#dec-vt420-rectangles-decera-erases-rectangle) | A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. |
| ❔ unobservable | [Erasing a block but keeping protected text](#dec-vt420-rectangles-decsera-skips-protected-cells) | Text can be marked as protected when it is written. |
| ❔ unobservable | [Highlighting a block of text that is already on the screen](#dec-vt420-rectangles-deccara-changes-attributes) | A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. |
| ✅ pass (animation not verified) | [Flipping highlighting on and off over a block of text](#dec-vt420-rectangles-decrara-reverses-attributes) | A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. |
| ✅ pass | [Highlighting a rectangle or a run of text](#dec-vt420-rectangles-decsace-selects-rectangle-or-stream) | When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/14/captures/ecma-48-cursor-cup--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ✅ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/17/captures/ecma-48-edit-ich-inserts-blank-characters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/ich-inserts-blank-characters#by-count` ✅, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ✅, `ecma-48/edit/ich-inserts-blank-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ✅ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Deleting characters from a row on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/20/captures/ecma-48-edit-dch-deletes-characters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dch-deletes-characters#by-count` ✅, `ecma-48/edit/dch-deletes-characters#no-parameter` ✅, `ecma-48/edit/dch-deletes-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `ecma-48/edit/dch-deletes-characters#by-count`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/dch-deletes-characters#no-parameter`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/dch-deletes-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ✅ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Typing in insert mode on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/75/captures/ecma-48-edit-irm-inserts-written-characters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/irm-inserts-written-characters#insert` ✅, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ✅, `ecma-48/edit/irm-inserts-written-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `ecma-48/edit/irm-inserts-written-characters#insert`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/irm-inserts-written-characters#reset-replaces`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/irm-inserts-written-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ech-erases-characters-at-cursor"></a>

## ✅ Blanking out a few characters

A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it.

**What you should see:** Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left.

![Blanking out a few characters on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/70/captures/ecma-48-erase-ech-erases-characters-at-cursor--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ech-erases-characters-at-cursor/README.md)

<sub>`ecma-48/erase/ech-erases-characters-at-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ech-erases-characters-at-cursor#by-count` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#by-count`: Readback: printed screen contents
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/4/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-moves-content-up"></a>

## ✅ Scrolling the screen content up

A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. Programs that show a scrolling log or chat in part of the screen use it to make room for new lines without moving the cursor.

**What you should see:** Four lines, each saying which row it was written on (rows 10, 12, 14 and 24), were written and the screen content was then moved up 3 rows. Each line now sits 3 rows higher, next to a marker on its right that names the row it is on: row 7, 9, 11 and 21. Rows 22 to 24 are new and empty. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll in the wrong direction or by the wrong amount leaves them next to blank space.

![Scrolling the screen content up on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/108/captures/ecma-48-scroll-su-moves-content-up--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/su-moves-content-up/README.md)

<sub>`ecma-48/scroll/su-moves-content-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-moves-content-up#by-count` ✅, `ecma-48/scroll/su-moves-content-up#no-parameter` ✅, `ecma-48/scroll/su-moves-content-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `ecma-48/scroll/su-moves-content-up#by-count`: Readback: printed screen contents
- Note from test `ecma-48/scroll/su-moves-content-up#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/scroll/su-moves-content-up#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-sd-moves-content-down"></a>

## ✅ Scrolling the screen content down

A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. Pagers and editors use it when you scroll back towards the start of a file, so that only the new top rows have to be drawn.

**What you should see:** Four lines, each saying which row it was written on (rows 5, 7, 9 and 23), were written and the screen content was then moved down 3 rows. The first three lines now sit 3 rows lower, next to markers on their right naming rows 8, 10 and 12; the line written on row 23 was pushed off the bottom and is gone. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll the wrong way or by the wrong amount leaves them next to blank space.

![Scrolling the screen content down on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/111/captures/ecma-48-scroll-sd-moves-content-down--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/sd-moves-content-down/README.md)

<sub>`ecma-48/scroll/sd-moves-content-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/sd-moves-content-down#by-count` ✅, `ecma-48/scroll/sd-moves-content-down#no-parameter` ✅, `ecma-48/scroll/sd-moves-content-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `ecma-48/scroll/sd-moves-content-down#by-count`: Readback: printed screen contents
- Note from test `ecma-48/scroll/sd-moves-content-down#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/scroll/sd-moves-content-down#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-sd-leave-cursor-in-place"></a>

## ✅ Scrolling the content leaves the cursor where it was

When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. Programs rely on this to keep writing at the place they expect after scrolling part of the display.

**What you should see:** The cursor was put on row 12, column 40, the content was moved up 5 rows, and the terminal was asked where the cursor is: the line "Terminal answered:" matches "Correct answer: row 12, column 40". Then the content was moved up 3 and down 3 rows and an X was written at the cursor; the X sits between the brackets, which were drawn afterwards around row 12, column 40. When the scroll drags the cursor along, the answer names another row and the X lands above or below the brackets.

![Scrolling the content leaves the cursor where it was on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/114/captures/ecma-48-scroll-su-sd-leave-cursor-in-place--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/su-sd-leave-cursor-in-place/README.md)

<sub>`ecma-48/scroll/su-sd-leave-cursor-in-place` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-up` ✅, `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-down` ✅, `ecma-48/scroll/su-sd-leave-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/94/captures/dec-vt100-reports-cpr-honours-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#home-of-region`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#demo`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/26/captures/dec-vt100-scroll-decstbm-homes-cursor--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ✅ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Setting a scrolling region with origin mode on sends the cursor to the top of the region on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/96/captures/dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ✅, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-scrolls-only-the-region"></a>

## ✅ Scrolling up moves only the rows of the scrolling region

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

![Scrolling up moves only the rows of the scrolling region on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/9/captures/dec-vt100-scroll-ind-scrolls-only-the-region--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ind-scrolls-only-the-region` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/scroll/ind-scrolls-only-the-region#ind` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#nel` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#lf` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#ind`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#nel`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#lf`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ✅ (animation not verified) Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

![Text styles add up on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/99/captures/dec-vt100-sgr-sgr-attributes-combine--demo.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ✅, `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ✅, `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#one-sgr`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-attributes-combine#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ✅ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![A text style stays on when the cursor moves on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/102/captures/dec-vt100-sgr-sgr-persists-across-cursor-moves--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ❔ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/105/captures/dec-vt100-sgr-erase-leaves-cells-unattributed--demo.png)

**Why this could not be scored**

- Test *el*: the test could not read the screen attributes this check needs
- Test *ed*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: Readback: screen grid attributes read through the screen print route; screen print cannot show the attributes of the blank cell at row 3, column 3; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: Readback: screen grid attributes read through the screen print route; screen print cannot show the attributes of the blank cell at row 3, column 3; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-stays-inside-scrolling-region"></a>

## ✅ Inserting lines inside a scrolling region

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**What you should see:** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

![Inserting lines inside a scrolling region on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/29/captures/dec-vt102-edit-il-stays-inside-scrolling-region--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines`: Readback: printed screen contents
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin`: Readback: printed screen contents
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

## ✅ Deleting lines inside a scrolling region

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**What you should see:** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

![Deleting lines inside a scrolling region on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/32/captures/dec-vt102-edit-dl-stays-inside-scrolling-region--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/dl-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines`: Readback: printed screen contents
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin`: Readback: printed screen contents
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-zero-prints-screen"></a>

## ✅ Printing the displayed page

The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings.

**What you should see:** SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows what the xterm sink received: a single-width line marker and an attribute reset, SCREEN, another attribute reset and a carriage return with line feed, then a bare carriage return and line feed for each of the 23 empty rows. On a terminal whose print carries plain text only, the expected bytes are SCREEN, a carriage return and a line feed, then a carriage return and line feed for each empty row; a terminal that ends its lines with a line feed alone shows only line feeds there.

![Printing the displayed page on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/82/captures/dec-vt102-printer-mc-zero-prints-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/printer/mc-zero-prints-screen/README.md)

<sub>`dec-vt102/printer/mc-zero-prints-screen` · status draft · tests `dec-vt102/printer/mc-zero-prints-screen#scored` ✅, `dec-vt102/printer/mc-zero-prints-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt102/printer/mc-zero-prints-screen#scored`: printer byte form text is not this terminal's (attributed)
- Note from test `dec-vt102/printer/mc-zero-prints-screen#demo`: printer byte form text is not this terminal's (attributed)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-five-routes-to-printer"></a>

## ✅ Sending raw text to the printer

Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.

**What you should see:** The printer sink line shows RAW then 0x0D 0x0A, not just a line feed. The explanatory text is drawn only after printer-controller mode is turned off.

![Sending raw text to the printer on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/84/captures/dec-vt102-printer-mc-five-routes-to-printer--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/printer/mc-five-routes-to-printer/README.md)

<sub>`dec-vt102/printer/mc-five-routes-to-printer` · status draft · tests `dec-vt102/printer/mc-five-routes-to-printer#scored` ✅, `dec-vt102/printer/mc-five-routes-to-printer#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-four-resumes-display"></a>

## ❔ Returning from the printer to the screen

The screen starts with EARLIER. Printer-controller mode sends RAW to the printer without changing that line. After printer-controller mode is turned off, DISPLAY replaces EARLIER on screen and does not go to the printer.

**What you should see:** DISPLAY replaces EARLIER at the top left. The observed printer bytes contain RAW and its carriage-return/line-feed pair, with no DISPLAY text.

![Returning from the printer to the screen on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/86/captures/dec-vt102-printer-mc-four-resumes-display--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-four-resumes-display/README.md)

<sub>`dec-vt102/printer/mc-four-resumes-display` · status draft · tests `dec-vt102/printer/mc-four-resumes-display#scored` ❔, `dec-vt102/printer/mc-four-resumes-display#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt102/printer/mc-four-resumes-display#scored`: Readback: screen grid read through the screen print route; screen print refused: this case uses Media Copy, so the printer is not an independent observer; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt102/printer/mc-four-resumes-display#demo`: Readback: screen grid read through the screen print route; screen print refused: this case uses Media Copy, so the printer is not an independent observer; Readback: screen grid read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpex-selects-print-extent"></a>

## ✅ Printing the margin region or the whole page

OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page.

**What you should see:** OUT and IN remain on rows 1 and 2. The final sink observation contains both words for the full-page print; the separately scored first print contains only IN.

![Printing the margin region or the whole page on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/88/captures/dec-vt102-printer-decpex-selects-print-extent--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/printer/decpex-selects-print-extent/README.md)

<sub>`dec-vt102/printer/decpex-selects-print-extent` · status draft · tests `dec-vt102/printer/decpex-selects-print-extent#scored` ✅, `dec-vt102/printer/decpex-selects-print-extent#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt102/printer/decpex-selects-print-extent#scored`: printer byte form text is not this terminal's (attributed)
- Note from test `dec-vt102/printer/decpex-selects-print-extent#demo`: printer byte form text is not this terminal's (attributed)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpff-controls-form-feed"></a>

## ✅ Ending a printed page with form feed

The same page is printed twice. Form-feed mode is off for the first print and on for the second. Only the second print should end with byte 12.

**What you should see:** FORM remains at the top of the screen. The final printer observation ends in 0x0C after the carriage-return and line-feed pairs; the earlier scored print has no 0x0C.

![Ending a printed page with form feed on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/90/captures/dec-vt102-printer-decpff-controls-form-feed--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/printer/decpff-controls-form-feed/README.md)

<sub>`dec-vt102/printer/decpff-controls-form-feed` · status draft · tests `dec-vt102/printer/decpff-controls-form-feed#scored` ✅, `dec-vt102/printer/decpff-controls-form-feed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt102/printer/decpff-controls-form-feed#scored`: printer byte form text is not this terminal's (attributed)
- Note from test `dec-vt102/printer/decpff-controls-form-feed#demo`: printer byte form text is not this terminal's (attributed)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-edit-ich-zero-parameter-inserts-one"></a>

## ✅ Making room for "zero" characters makes room for one

When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. Programs that compute the size of the gap rely on this being consistent.

**What you should see:** Row 6 held 0123456789. With the cursor on the 4, a gap of "0" characters was opened. Row 6 must read 0123 456789: one blank before the 4, and the line one character longer. A terminal that takes zero literally leaves 0123456789 unchanged.

![Making room for "zero" characters makes room for one on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/60/captures/dec-vt220-edit-ich-zero-parameter-inserts-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/edit/ich-zero-parameter-inserts-one/README.md)

<sub>`dec-vt220/edit/ich-zero-parameter-inserts-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/edit/ich-zero-parameter-inserts-one#zero` ✅, `dec-vt220/edit/ich-zero-parameter-inserts-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt220/edit/ich-zero-parameter-inserts-one#zero`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt220/edit/ich-zero-parameter-inserts-one#demo`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsed-skips-protected-cells"></a>

## 🔒 Selective erase of the screen spares protected text

A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen.

**What you should see:** The title, the explanation and the form labels "Name:" and "City:" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers "Ada Lovelace" and "London" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too.

![Selective erase of the screen spares protected text on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/46/captures/dec-vt220-erase-decsed-skips-protected-cells--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *below*: the terminal refused this by policy
- Test *above*: the terminal refused this by policy
- Test *all*: the terminal refused this by policy
- Test *demo*: the terminal refused this by policy

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/erase/decsed-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsed-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsed-skips-protected-cells#below` 🔒, `dec-vt220/erase/decsed-skips-protected-cells#above` 🔒, `dec-vt220/erase/decsed-skips-protected-cells#all` 🔒, `dec-vt220/erase/decsed-skips-protected-cells#demo` 🔒</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#below`: grid assertions skipped: the terminal's policy refuses DECRQCRA
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#above`: grid assertions skipped: the terminal's policy refuses DECRQCRA
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#all`: grid assertions skipped: the terminal's policy refuses DECRQCRA
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#demo`: grid assertions skipped: the terminal's policy refuses DECRQCRA
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsel-skips-protected-cells"></a>

## 🔒 Selective erase of a line spares protected text

Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. A form-filling program uses it to clear one answer field without redrawing its label.

**What you should see:** Rows 6 and 7 each hold a protected label and an unprotected answer. Only row 6 was selectively erased. Row 6 must show just "Name:" and the protected "(required)" after the gap where the answer was; row 7 must still read "City: London", because erasing a line must not touch other lines. If "Ada Lovelace" is still on row 6, the erase did nothing; if "Name:" or "(required)" is gone, it erased protected text; if "London" is gone, it erased more than one line.

![Selective erase of a line spares protected text on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/64/captures/dec-vt220-erase-decsel-skips-protected-cells--demo.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *to-end*: the terminal refused this by policy
- Test *from-start*: the terminal refused this by policy
- Test *whole-line*: the terminal refused this by policy
- Test *demo*: the terminal refused this by policy

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/erase/decsel-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsel-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsel-skips-protected-cells#to-end` 🔒, `dec-vt220/erase/decsel-skips-protected-cells#from-start` 🔒, `dec-vt220/erase/decsel-skips-protected-cells#whole-line` 🔒, `dec-vt220/erase/decsel-skips-protected-cells#demo` 🔒</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#to-end`: grid assertions skipped: the terminal's policy refuses DECRQCRA
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#from-start`: grid assertions skipped: the terminal's policy refuses DECRQCRA
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#whole-line`: grid assertions skipped: the terminal's policy refuses DECRQCRA
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#demo`: grid assertions skipped: the terminal's policy refuses DECRQCRA
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsc-saves-protection-state"></a>

## ❔ Saving the cursor also saves whether new text is protected

When a program saves the cursor, the terminal also remembers whether text written next should be protected from selective erasing. Restoring the cursor brings that setting back, so a routine that saves the cursor, writes something elsewhere and restores it does not change how the main program's text is protected.

**What you should see:** Two words were written after restoring a saved cursor: KEPT on row 6, where protection was on when the cursor was saved, and "gone" on row 8, where it was off. After a selective erase of both rows, row 6 must still read KEPT and row 8 must be empty. If KEPT vanished, restoring the cursor did not bring protection back; if "gone" is still there, restoring the cursor left protection switched on.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Selective erase of a line spares protected text”](#dec-vt220-erase-decsel-skips-protected-cells), which came out refused-by-policy on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/erase/decsc-saves-protection-state/README.md)

<sub>`dec-vt220/erase/decsc-saves-protection-state` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsc-saves-protection-state#protection-restored` ❔, `dec-vt220/erase/decsc-saves-protection-state#erasable-restored` ❔, `dec-vt220/erase/decsc-saves-protection-state#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.

</details>

<a id="dec-vt220-erase-ech-zero-parameter-erases-one"></a>

## ✅ Erasing "zero" characters erases one

When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. Programs that compute the count and sometimes produce a zero rely on this being consistent.

**What you should see:** Row 6 held 0123456789. The cursor was put on the 4 and an erase of "0" characters was sent. Row 6 must read 0123 56789: exactly one blank where the 4 was. A terminal that takes zero literally leaves 0123456789 unchanged; one that misreads it may erase more.

![Erasing "zero" characters erases one on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/72/captures/dec-vt220-erase-ech-zero-parameter-erases-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/ech-zero-parameter-erases-one/README.md)

<sub>`dec-vt220/erase/ech-zero-parameter-erases-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ech-zero-parameter-erases-one#zero` ✅, `dec-vt220/erase/ech-zero-parameter-erases-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt220/erase/ech-zero-parameter-erases-one#zero`: Readback: printed screen contents
- Note from test `dec-vt220/erase/ech-zero-parameter-erases-one#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-insert-mode"></a>

## ✅ A soft reset switches typing over back on

In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. A soft reset must put the terminal back into replace mode, or every later program would scramble its lines by pushing old text along.

**What you should see:** Row 7 first held 0123456789. Insert mode was turned on, the terminal got a soft reset, and ABC was written at the start of row 7. Row 7 must read ABC3456789: the letters replaced 0, 1 and 2. If insert mode survived the reset, the row reads ABC0123456789 instead.

![A soft reset switches typing over back on on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/77/captures/dec-vt220-reset-decstr-resets-insert-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-insert-mode/README.md)

<sub>`dec-vt220/reset/decstr-resets-insert-mode` · status draft · tests `dec-vt220/reset/decstr-resets-insert-mode#overwrites` ✅, `dec-vt220/reset/decstr-resets-insert-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt220/reset/decstr-resets-insert-mode#overwrites`: Readback: printed screen contents
- Note from test `dec-vt220/reset/decstr-resets-insert-mode#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-character-attributes"></a>

## ❔ A soft reset makes new text plain and erasable again

Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. A soft reset must switch both off, so text written after it looks plain and can be erased.

**What you should see:** The word BLINKING on row 14 was written before the soft reset and flashes on and off. Row 6, written after the reset, reads "This line must be plain, not in reverse video." in ordinary, steady characters. Row 8 has been selectively erased and is empty. The reset must clear styles for new text, not change the blinking text already drawn.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Selective erase of a line spares protected text”](#dec-vt220-erase-decsel-skips-protected-cells), which came out refused-by-policy on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-attributes/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-attributes` · status draft · tests `dec-vt220/reset/decstr-resets-character-attributes#protection` ❔, `dec-vt220/reset/decstr-resets-character-attributes#rendition` ❔, `dec-vt220/reset/decstr-resets-character-attributes#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.

</details>

<a id="dec-vt420-margins-ind-scrolls-only-margin-box"></a>

## ✅ Scrolling stays inside the margin box

When the cursor moves down past the bottom margin, the terminal scrolls up only the text inside the box formed by the four margins; text to the left and right of the box stays where it is. This is what lets a program scroll one pane of a split screen while the panes beside it stand still.

**What you should see:** Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. Inside the frame the letters moved up one row, so the rows there read b, c, d, e and then a blank row at the bottom; outside the frame, on both sides, the rows still read a to e. If the whole lines scrolled, the side parts moved up too and the bottom row is blank all the way across.

![Scrolling stays inside the margin box on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/12/captures/dec-vt420-margins-ind-scrolls-only-margin-box--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/margins/ind-scrolls-only-margin-box/README.md)

<sub>`dec-vt420/margins/ind-scrolls-only-margin-box` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/ind-scrolls-only-margin-box#index` ✅, `dec-vt420/margins/ind-scrolls-only-margin-box#line-feed` ✅, `dec-vt420/margins/ind-scrolls-only-margin-box#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt420/margins/ind-scrolls-only-margin-box#index`: Readback: printed screen contents
- Note from test `dec-vt420/margins/ind-scrolls-only-margin-box#line-feed`: Readback: printed screen contents
- Note from test `dec-vt420/margins/ind-scrolls-only-margin-box#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-ich-dch-stay-inside-margins"></a>

## ✅ Inserting and deleting characters stays inside the side margins

When a program inserts or deletes characters in a line, the rest of the line shifts right or left, but only as far as the right margin: characters pushed past it are lost, gaps open at it, and text beyond it does not move. With the cursor outside the margins nothing happens. This lets an editor change one pane of a split screen without disturbing the pane next to it.

**What you should see:** Rows 8 and 10 each hold a line of letters between two bars, with arrows outside the bars on both sides. On row 8 three blanks were inserted after "abcde": the letters after them moved right and the last three letters (2, 3, 4) were pushed out at the right bar. On row 10 three letters (f, g, h) were deleted: the rest moved left and a three-column gap opened just before the right bar. The bars and the arrows did not move. If the margins are ignored, the right bar and its arrows shift right on row 8 and left on row 10.

![Inserting and deleting characters stays inside the side margins on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/24/captures/dec-vt420-margins-ich-dch-stay-inside-margins--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/margins/ich-dch-stay-inside-margins/README.md)

<sub>`dec-vt420/margins/ich-dch-stay-inside-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/ich-dch-stay-inside-margins#insert` ✅, `dec-vt420/margins/ich-dch-stay-inside-margins#delete` ✅, `dec-vt420/margins/ich-dch-stay-inside-margins#outside-ignored` ✅, `dec-vt420/margins/ich-dch-stay-inside-margins#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt420/margins/ich-dch-stay-inside-margins#insert`: Readback: printed screen contents
- Note from test `dec-vt420/margins/ich-dch-stay-inside-margins#delete`: Readback: printed screen contents
- Note from test `dec-vt420/margins/ich-dch-stay-inside-margins#outside-ignored`: Readback: printed screen contents
- Note from test `dec-vt420/margins/ich-dch-stay-inside-margins#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-il-dl-stay-inside-margins"></a>

## ✅ Inserting and deleting lines stays inside the side margins

When a program inserts or deletes a line, the lines below move down or up; with side margins set, only the part of each line between the margins moves and the text to the left and right stays put. This lets a program add or remove a line in one pane of a split screen without disturbing the pane next to it.

**What you should see:** Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. A line was inserted at the second row inside the frame: inside the frame the rows now read a, a blank row, b, c, d (e was pushed out at the bottom), while outside the frame they still read a to e. If whole lines moved, the side parts moved down as well.

![Inserting and deleting lines stays inside the side margins on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/36/captures/dec-vt420-margins-il-dl-stay-inside-margins--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/margins/il-dl-stay-inside-margins/README.md)

<sub>`dec-vt420/margins/il-dl-stay-inside-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/il-dl-stay-inside-margins#insert` ✅, `dec-vt420/margins/il-dl-stay-inside-margins#delete` ✅, `dec-vt420/margins/il-dl-stay-inside-margins#outside-ignored` ✅, `dec-vt420/margins/il-dl-stay-inside-margins#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt420/margins/il-dl-stay-inside-margins#insert`: Readback: printed screen contents
- Note from test `dec-vt420/margins/il-dl-stay-inside-margins#delete`: Readback: printed screen contents
- Note from test `dec-vt420/margins/il-dl-stay-inside-margins#outside-ignored`: Readback: printed screen contents
- Note from test `dec-vt420/margins/il-dl-stay-inside-margins#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-deccra-copies-rectangle"></a>

## ✅ Copying a block of text to another place

A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. Full-screen programs use it to move or duplicate panels and boxes quickly, especially over slow connections.

**What you should see:** Two identical small boxes, each a frame of + - and | around the letters ABCDE: the one on the left was drawn, the one on the right was copied from it onto a patch of dots. No dots may remain on the right. If the copy did not happen, the right side still shows three rows of dots; if it landed in the wrong place, the dots show around a misplaced box.

![Copying a block of text to another place on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/38/captures/dec-vt420-rectangles-deccra-copies-rectangle--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/deccra-copies-rectangle/README.md)

<sub>`dec-vt420/rectangles/deccra-copies-rectangle` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/deccra-copies-rectangle#copy` ✅, `dec-vt420/rectangles/deccra-copies-rectangle#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt420/rectangles/deccra-copies-rectangle#copy`: Readback: printed screen contents
- Note from test `dec-vt420/rectangles/deccra-copies-rectangle#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decfra-fills-rectangle"></a>

## ✅ Filling a block of the screen with one character

A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character.

**What you should see:** A frame of + - and | characters is filled solid with # signs, from edge to edge and top to bottom. Before the fill, the inside of the frame held rows of dots; any dot still visible, or # signs outside the frame, means the fill missed its rectangle.

![Filling a block of the screen with one character on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/40/captures/dec-vt420-rectangles-decfra-fills-rectangle--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decfra-fills-rectangle/README.md)

<sub>`dec-vt420/rectangles/decfra-fills-rectangle` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decfra-fills-rectangle#fill` ✅, `dec-vt420/rectangles/decfra-fills-rectangle#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt420/rectangles/decfra-fills-rectangle#fill`: Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decfra-fills-rectangle#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decera-erases-rectangle"></a>

## ✅ Erasing a block of the screen

A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. Ordinary erase requests can only clear whole lines or parts of lines.

**What you should see:** A hollow frame of # signs: a solid block of # signs, 41 columns wide and 5 rows high, was drawn and its middle then erased, so a border of # signs ten columns thick at the sides and one row deep at the top and bottom surrounds a blank middle. If the erase did not happen, the block is still solid; if it hit the wrong place, the blank part is off centre or the border is broken.

![Erasing a block of the screen on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/42/captures/dec-vt420-rectangles-decera-erases-rectangle--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decera-erases-rectangle/README.md)

<sub>`dec-vt420/rectangles/decera-erases-rectangle` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decera-erases-rectangle#erase` ✅, `dec-vt420/rectangles/decera-erases-rectangle#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt420/rectangles/decera-erases-rectangle#erase`: Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decera-erases-rectangle#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decsera-skips-protected-cells"></a>

## ❔ Erasing a block but keeping protected text

Text can be marked as protected when it is written. A selective block erase then clears a rectangle of the screen but leaves protected text in place, which is how forms keep their labels while the answers typed into them are cleared.

**What you should see:** Row 8 shows only the words THESE WORDS WERE PROTECTED; the rows of x's on rows 8 and 10 have been erased. The words were written as protected text between unprotected x's, and the whole area was then selectively erased. If the protected words are gone too, protection was ignored; if x's remain, the erase did not happen.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Selective erase of the screen spares protected text”](#dec-vt220-erase-decsed-skips-protected-cells), which came out refused-by-policy on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt420/rectangles/decsera-skips-protected-cells/README.md)

<sub>`dec-vt420/rectangles/decsera-skips-protected-cells` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decsera-skips-protected-cells#selective` ❔, `dec-vt420/rectangles/decsera-skips-protected-cells#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.

</details>

<a id="dec-vt420-rectangles-deccara-changes-attributes"></a>

## ❔ Highlighting a block of text that is already on the screen

A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. Menus and forms use it to highlight the current choice.

**What you should see:** Row 8 has THESE ARE REVERSED in reversed colours, with the words around it plain; the sentence was written plain and only the middle words were then highlighted. Row 14 was written blinking, then blinking was cleared only from STEADY: BLINKING flashes on and off while STEADY stays visible. Neither change rewrote the words.

![Highlighting a block of text that is already on the screen on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/52/captures/dec-vt420-rectangles-deccara-changes-attributes--demo.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/rectangles/deccara-changes-attributes/README.md)

<sub>`dec-vt420/rectangles/deccara-changes-attributes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink` ✅, `dec-vt420/rectangles/deccara-changes-attributes#bold` ✅, `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse` ✅, `dec-vt420/rectangles/deccara-changes-attributes#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#bold`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/deccara-changes-attributes#demo`: Readback: screen grid attributes read through the screen print route; screen print cannot show the attributes of the blank cell at row 8, column 33; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decrara-reverses-attributes"></a>

## ✅ (animation not verified) Flipping highlighting on and off over a block of text

A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. It is a quick way to show a selection, and to undo the same flip later.

**What you should see:** Rows 8 and 10 contain the same sentence, but row 10 has the reverse effect flipped: the outer words are highlighted and REVERSED WORDS is plain. On row 15, STEADY stays visible and BLINKING flashes on and off: blinking was first selected only for STEADY, then flipped over both words, turning it off on the first and on on the second.

![Flipping highlighting on and off over a block of text on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/55/captures/dec-vt420-rectangles-decrara-reverses-attributes--demo.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decrara-reverses-attributes/README.md)

<sub>`dec-vt420/rectangles/decrara-reverses-attributes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink` ✅, `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold` ✅, `dec-vt420/rectangles/decrara-reverses-attributes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decrara-reverses-attributes#demo`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-rectangles-decsace-selects-rectangle-or-stream"></a>

## ✅ Highlighting a rectangle or a run of text

When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose.

**What you should see:** Two blocks of three rows of letters, the left one higher up than the right one. In the left block a rectangle in the middle, the same width on all three rows, is in reverse video. In the right block the reverse video starts in the middle of the first row, covers the whole second row, and stops in the middle of the third row, like a selected passage. If both blocks show a rectangle, or both a passage, the choice was ignored.

![Highlighting a rectangle or a run of text on xterm acting as a colour VT525 (test demo)](run.lisp.evidence/2026-12-03T001715Z-4c26/1/58/captures/dec-vt420-rectangles-decsace-selects-rectangle-or-stream--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/rectangles/decsace-selects-rectangle-or-stream/README.md)

<sub>`dec-vt420/rectangles/decsace-selects-rectangle-or-stream` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle` ✅, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream` ✅, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 5; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt520 | 100% (32/32) | 80% (32/40) | 40 | 32 | 0 | 0 | 0 | 6 | 0 | 0 |
| dec-vt520 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt420 (own) | — (8/8, n<10) | 80% (8/10) | 10 | 8 | 0 | 0 | 0 | 2 | 0 | 0 |
| dec-vt220 (own) | — (3/3, n<10) | 42.9% (3/7) | 7 | 3 | 0 | 0 | 0 | 2 | 0 | 0 |
| dec-vt102 (own) | — (6/6, n<10) | 85.7% (6/7) | 7 | 6 | 0 | 0 | 0 | 1 | 0 | 0 |
| dec-vt100 (own) | — (6/6, n<10) | 85.7% (6/7) | 7 | 6 | 0 | 0 | 0 | 1 | 0 | 0 |
| ecma-48 (own) | — (9/9, n<10) | 100% (9/9) | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 100% (16/16) | 88.9% (16/18) | 18 | 16 | 0 | 0 | 0 | 2 | 0 | 0 |
| L2 dec-vt220 | — (5/5, n<10) | 55.6% (5/9) | 9 | 5 | 0 | 0 | 0 | 2 | 0 | 0 |
| L3 dec-vt320 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 | 100% (11/11) | 84.6% (11/13) | 13 | 11 | 0 | 0 | 0 | 2 | 0 | 0 |
| L5 dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L5 | 100% (32/32) | 80% (32/40) | 40 | 32 | 0 | 0 | 0 | 6 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt520 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L5 dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L5 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?65;1;2;6;9;15;16;17;18;21;22;28;29c` |
| secondary device attributes (DA2) | `>65;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 5 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:answered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `:refused` |
| screen print (Media Copy) | `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))` |
| level limit (--max-level) | `5` |

<details><summary>About this capture</summary>

- Run `2026-12-03T001715Z-4c26`, whole run, recorded 2026-12-03T00:17:15Z, level limit 5.
- Terminal `xterm-525 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f361dc03ec64f66358d56dcd8ef7e69ac1274dd1`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 143149b90e76ca134c07a3b0d7f9e0c3b4ed780d9e4791e281a3849b08bb156d.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal refuses DECRQCRA checksums by its own policy, so checks that needed the screen contents count as refused by policy.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- This run was limited to what a genuine DEC Level 5 terminal can answer (--max-level 5), whatever this terminal answers beyond that.
