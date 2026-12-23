# How Genuine VT100 firmware (emulated) did against DEC VT100 (strict; AVO optional)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 107 behaviours: 86 pass, 4 fail, 17 unobservable. Of the unobservable ones: 17 not checked yet.

<sub>Verification of the rules themselves: 25 verified; 8 verified-provisional; 62 awaiting re-verification; 12 draft.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `dec-vt100`</sub>

Scope: declared claim.

This card covers 107 of the 111 behaviours in [DEC VT100 (strict; AVO optional)](../../library/README.md#dec-vt100). The other 4 have not been run on Genuine VT100 firmware (emulated) for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Moving back one character](#ecma-48-controls-bs-moves-back-one-position) | In this left-to-right example, a backspace moves the cursor left without printing a character. |
| ✅ pass | [Returning to the start of a line](#ecma-48-controls-cr-moves-to-line-home) | With the line starting at the left edge, a carriage return sends the cursor back there without moving down. |
| ✅ pass | [Moving down without returning left](#ecma-48-controls-lf-moves-to-following-line) | A line feed moves the cursor down a line while keeping its column. |
| ✅ pass | [Keeping the column during a vertical tab](#ecma-48-controls-vt-preserves-character-position) | This old printer control asks for the next line tabulation stop. |
| ✅ pass | [Keeping the column during a form feed](#ecma-48-controls-ff-preserves-character-position) | This old printer control asks for the page home line of the next form or page. |
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Leaving out the row or column of a cursor jump](#ecma-48-cursor-cup-default-parameters) | When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. |
| ✅ pass | [Moving the cursor up](#ecma-48-cursor-cuu-moves-cursor-up) | A program can move the cursor up a given number of rows while it stays in the same column. |
| ✅ pass | [Moving the cursor down](#ecma-48-cursor-cud-moves-cursor-down) | A program can move the cursor down a given number of rows while it stays in the same column. |
| ✅ pass | [Moving the cursor right](#ecma-48-cursor-cuf-moves-cursor-right) | A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. |
| ✅ pass | [Moving the cursor left](#ecma-48-cursor-cub-moves-cursor-left) | A program can move the cursor a given number of columns to the left on the same row. |
| ✅ pass | [Jumping the cursor to a row and column (second form)](#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. |
| ❔ not checked yet | [Erasing from the cursor to the end of the screen](#ecma-48-erase-ed-zero-erases-to-end-of-screen) | A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Erasing from the top of the screen to the cursor](#ecma-48-erase-ed-one-erases-from-start-of-screen) | A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Clearing the whole screen](#ecma-48-erase-ed-two-erases-whole-screen) | A program can wipe the entire screen in one step.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Erasing from the cursor to the end of the row](#ecma-48-erase-el-zero-erases-to-end-of-line) | A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Erasing from the start of the row to the cursor](#ecma-48-erase-el-one-erases-from-start-of-line) | A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Erasing the whole row](#ecma-48-erase-el-two-erases-whole-line) | A program can wipe the entire row the cursor is on without touching any other row.<br>*The test could not read the screen to check this.* |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Asking the terminal what kind of device it is](#ecma-48-reports-da-request-answered) | A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. |
| ✅ pass | [Asking the terminal whether it is working](#ecma-48-reports-dsr-five-answered-with-status) | A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". |
| ✅ pass | [Going to the start of the next row in one step](#ecma-48-scroll-nel-moves-to-start-of-next-line) | A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. |
| ✅ pass | [Stepping the cursor up one row](#ecma-48-scroll-ri-moves-cursor-up-one-line) | A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. |
| ❔ not checked yet | [Bold text](#ecma-48-sgr-sgr-one-selects-bold) | A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again.<br>*The test could not read the text style through a settings report (DECRQSS) or a screen checksum.* |
| ❔ not checked yet | [Underlined text](#ecma-48-sgr-sgr-four-selects-underline) | A program can switch on underlining for whatever it writes next, until it switches it off again.<br>*The test could not read the text style through a settings report (DECRQSS) or a screen checksum.* |
| ❔ not checked yet | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again.<br>*The test could not read the text style through a settings report (DECRQSS) or a screen checksum.* |
| ❔ not checked yet | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back.<br>*The test could not read the text style through a settings report (DECRQSS) or a screen checksum.* |
| ❔ not checked yet | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text.<br>*The test could not read the text style through a settings report (DECRQSS) or a screen checksum.* |
| ✅ pass | [Setting a tab stop](#ecma-48-tabs-hts-sets-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. |
| ✅ pass | [Removing one tab stop](#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. |
| ✅ pass | [Removing one tab stop with the short form](#ecma-48-tabs-tbc-no-parameter-means-zero) | When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. |
| ✅ pass | [Removing all tab stops](#ecma-48-tabs-tbc-three-clears-all-stops) | A program can remove every tab stop at once, so it can then set exactly the stops it wants. |
| ❔ not checked yet | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else.<br>*The test could not determine which glyph the terminal drew.* |
| ✅ pass | [VT52 arrow commands move one step and stop at the edge](#dec-vt52-cursor-cursor-moves-stop-at-edges) | The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. |
| ✅ pass | [The VT52 home command](#dec-vt52-cursor-esc-h-homes-cursor) | The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. |
| ✅ pass | [The VT52 jump to a row and column](#dec-vt52-cursor-esc-y-addresses-line-and-column) | The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. |
| ✅ pass | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. |
| ✅ pass | [The VT52 reverse line feed moves up a row](#dec-vt52-cursor-esc-i-moves-cursor-up) | The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping. |
| ✅ pass | [The VT52 erase to the end of the screen](#dec-vt52-erase-esc-j-erases-to-end-of-screen) | The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. |
| ✅ pass | [The VT52 erase to the end of the line](#dec-vt52-erase-esc-k-erases-to-end-of-line) | The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. |
| ✅ pass | [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. |
| ✅ pass | [Identifying VT52 compatibility mode](#dec-vt52-reports-esc-z-identifies-as-vt52) | A program can ask whether a terminal is using the older VT52 commands. |
| ✅ pass | [The VT52 reverse line feed scrolls back at the top](#dec-vt52-scroll-esc-i-at-top-scrolls-down) | On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. |
| ✅ pass | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set. |
| ✅ pass | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [A zero row or column in a cursor jump means 1](#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ✅ pass | [Moving the cursor up stops at the top of the scrolling region](#dec-vt100-cursor-cuu-stops-at-top-margin) | When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. |
| ✅ pass | [Moving the cursor down stops at the bottom of the scrolling region](#dec-vt100-cursor-cud-stops-at-bottom-margin) | When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. |
| ❌ fail | [Moving the cursor right stops at the right edge](#dec-vt100-cursor-cuf-stops-at-right-margin) | When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. |
| ✅ pass | [Moving the cursor left stops at the left edge](#dec-vt100-cursor-cub-stops-at-left-margin) | When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. |
| ✅ pass | [A cursor move of zero steps moves one step](#dec-vt100-cursor-cursor-moves-treat-zero-as-one) | DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. |
| ✅ pass | [Moving the cursor never scrolls the screen](#dec-vt100-cursor-cursor-moves-never-scroll) | Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. |
| ✅ pass | [Backspace in the first column stays put](#dec-vt100-cursor-bs-stops-at-left-margin) | Backspace moves the cursor one place to the left. |
| ✅ pass | [Vertical tab and form feed act as a line feed](#dec-vt100-cursor-vt-and-ff-act-as-line-feed) | Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. |
| ✅ pass | [Saving and restoring the cursor position](#dec-vt100-cursor-decsc-saves-cursor-position) | A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. |
| ❌ fail | [Saving and restoring the text style](#dec-vt100-cursor-decsc-saves-graphic-rendition) | Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. |
| ✅ pass | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |
| ✅ pass | [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode) | When origin mode is on, cursor jumps count from the top of the scrolling region. |
| ✅ pass | [Erasing part of the screen leaves the cursor where it is](#dec-vt100-erase-ed-leaves-cursor-in-place) | A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. |
| ✅ pass | [Clearing the whole screen does not move the cursor](#dec-vt100-erase-ed-two-leaves-cursor-in-place) | Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. |
| ✅ pass | [Erasing part of a line leaves the cursor where it is](#dec-vt100-erase-el-leaves-cursor-in-place) | A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. |
| ✅ pass | [Arrow keys switch their reports](#dec-vt100-keyboard-decckm-selects-cursor-encoding) | The four arrow keys send cursor movements in normal mode and application reports in application mode. |
| ✅ pass | [The keypad can send application reports](#dec-vt100-keyboard-deckpam-selects-application-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. |
| ✅ pass | [The keypad returns to numbers](#dec-vt100-keyboard-deckpnm-restores-numeric-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. |
| ✅ pass | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ✅ pass | [Double-height lines hold half as many characters](#dec-vt100-lines-decdhl-halves-line-width) | A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. |
| ✅ pass | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. |
| ✅ pass | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ✅ pass | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. |
| ✅ pass | [New-line mode also applies to vertical tab and form feed](#dec-vt100-modes-lnm-applies-to-vt-and-ff) | On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. |
| ❔ not checked yet | [Switching the whole screen to dark-on-light](#dec-vt100-modes-decscnm-is-a-mode) | A DEC terminal can turn its whole screen to dark letters on a light background and back.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ✅ pass | [Switching to the older VT52 command set](#dec-vt100-modes-decanm-reset-enters-vt52-mode) | A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. |
| ✅ pass | [Reversing the screen colours](#dec-vt100-rendering-decscnm-reverses-screen) | Screen reversal exchanges the foreground and background for the whole page. |
| ✅ pass | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows. |
| ✅ pass | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows. |
| ✅ pass | [A wide line drawn at normal width again](#dec-vt100-rendering-decswl-draws-single-width-again) | Row 5 is first made double width and BIG is written on it. |
| ✅ pass | [An erased wide line drawn at normal width again](#dec-vt100-rendering-erase-draws-single-width-again) | Row 5 is first made double width and WIDE is written on it. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ✅ pass | [Identifying as a VT100](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. |
| ✅ pass | [Asking the terminal for its line settings](#dec-vt100-reports-decreqtparm-reply-shape) | A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. |
| ❔ not checked yet | [How long a full reset keeps the terminal from answering](#dec-vt100-reset-ris-reply-timing) | A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away.<br>*After reset, 11 of 12 cursor position requests received replies within 12500 ms. The timing check needs all 12 replies.* |
| ✅ pass | [A full reset removes the scrolling region](#dec-vt100-reset-ris-resets-margins-and-origin-mode) | The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. |
| ✅ pass | [The screen-alignment test pattern](#dec-vt100-reset-decaln-fills-screen-with-e) | DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. |
| ✅ pass | [The test pattern also removes the scrolling region](#dec-vt100-reset-decaln-resets-margins-and-origin-mode) | Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Setting a scrolling region with origin mode on sends the cursor to the top of the region](#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | Origin mode makes the screen act as if it started at the top of the scrolling region. |
| ✅ pass | [A scrolling region must be at least two rows](#dec-vt100-scroll-decstbm-rejects-single-line-region) | The smallest scrolling region a DEC terminal accepts is two rows. |
| ✅ pass | [Leaving out the region's limits means the whole screen](#dec-vt100-scroll-decstbm-defaults-to-full-screen) | When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. |
| ✅ pass | [Index: moving down one row](#dec-vt100-scroll-ind-moves-down-one-line) | With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. |
| ✅ pass | [Moving down at the bottom of the region keeps the cursor there](#dec-vt100-scroll-ind-stays-on-bottom-margin) | When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. |
| ✅ pass | [Scrolling up moves only the rows of the scrolling region](#dec-vt100-scroll-ind-scrolls-only-the-region) | When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. |
| ✅ pass | [Moving up at the top of the region keeps the cursor there](#dec-vt100-scroll-ri-stays-on-top-margin) | Reverse index moves the cursor up one row. |
| ✅ pass | [Scrolling down moves only the rows of the scrolling region](#dec-vt100-scroll-ri-scrolls-only-the-region) | Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. |
| ✅ pass | [Outside the scrolling region nothing scrolls](#dec-vt100-scroll-index-outside-region-never-scrolls) | Once a scrolling region is set, only the region scrolls. |
| ❌ fail | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. |
| ✅ pass | [A text style stays on when the cursor moves](#dec-vt100-sgr-sgr-persists-across-cursor-moves) | Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. |
| ✅ pass | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. |
| ❌ fail | [A tab past the last tab stop stops at the right edge](#dec-vt100-tabs-ht-stops-at-last-column) | A tab moves the cursor to the next tab stop. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Moving the cursor away cancels a waiting wrap](#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | After a character lands in the last column, the terminal waits to wrap until the next character arrives. |
| ✅ pass | [Changing the text style keeps a waiting wrap](#dec-vt100-wrap-pending-wrap-survives-sgr) | Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. |
| ✅ pass | [With wrapping off, the last column is overwritten](#dec-vt100-wrap-decawm-reset-overwrites-last-column) | With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. |

<a id="ecma-48-controls-bs-moves-back-one-position"></a>

## ✅ Moving back one character

In this left-to-right example, a backspace moves the cursor left without printing a character. A program can then replace the character it has just written.

**What you should see:** A covers the dot at row 8, column 19. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 19. If the move fails, the dot remains and A lands elsewhere.

![Moving back one character on Genuine VT100 firmware (emulated) (test demo)](../media/46/46a7f5f1fe1f2d1f3cb839214c57131171d9b3d22e83a8fd49fa34c33a9cf6d6.png)

[Compare with the original](../../library/ecma-48/controls/bs-moves-back-one-position/README.md)

<sub>`ecma-48/controls/bs-moves-back-one-position` · status verified · tests `ecma-48/controls/bs-moves-back-one-position#interior` ✅, `ecma-48/controls/bs-moves-back-one-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-controls-cr-moves-to-line-home"></a>

## ✅ Returning to the start of a line

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**What you should see:** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

![Returning to the start of a line on Genuine VT100 firmware (emulated) (test demo)](../media/39/39f270e464ff40856293bf9ad472592e22b1ebf0d082ba207f273e28657e5ddc.png)

[Compare with the original](../../library/ecma-48/controls/cr-moves-to-line-home/README.md)

<sub>`ecma-48/controls/cr-moves-to-line-home` · status verified · tests `ecma-48/controls/cr-moves-to-line-home#interior` ✅, `ecma-48/controls/cr-moves-to-line-home#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-controls-lf-moves-to-following-line"></a>

## ✅ Moving down without returning left

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**What you should see:** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

![Moving down without returning left on Genuine VT100 firmware (emulated) (test demo)](../media/c3/c36db1e987c66b0cd0f9503a11563ff915454956760ddedc7d9c1b7338fc1104.png)

[Compare with the original](../../library/ecma-48/controls/lf-moves-to-following-line/README.md)

<sub>`ecma-48/controls/lf-moves-to-following-line` · status verified · tests `ecma-48/controls/lf-moves-to-following-line#interior` ✅, `ecma-48/controls/lf-moves-to-following-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-controls-vt-preserves-character-position"></a>

## ✅ Keeping the column during a vertical tab

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a vertical tab on Genuine VT100 firmware (emulated) (test demo)](../media/0c/0c0a73ebc7a9710708cdd411ecbec3f42521c112ae815c4594bda44d48a5dd98.png)

[Compare with the original](../../library/ecma-48/controls/vt-preserves-character-position/README.md)

<sub>`ecma-48/controls/vt-preserves-character-position` · status verified · tests `ecma-48/controls/vt-preserves-character-position#column` ✅, `ecma-48/controls/vt-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-controls-ff-preserves-character-position"></a>

## ✅ Keeping the column during a form feed

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a form feed on Genuine VT100 firmware (emulated) (test demo)](../media/15/153c6a7012254c81ad66db6bf479d70c0b725547611df561c1a72addb7d74102.png)

[Compare with the original](../../library/ecma-48/controls/ff-preserves-character-position/README.md)

<sub>`ecma-48/controls/ff-preserves-character-position` · status verified · tests `ecma-48/controls/ff-preserves-character-position#column` ✅, `ecma-48/controls/ff-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on Genuine VT100 firmware (emulated) (test demo)](../media/02/02948f5b24750d87287c2910794fd599fa788d6420b5caa4009cd2e2bc65e613.png)

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-cursor-cup-default-parameters"></a>

## ✅ Leaving out the row or column of a cursor jump

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**What you should see:** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Leaving out the row or column of a cursor jump on Genuine VT100 firmware (emulated) (test demo)](../media/41/41a9b577892b1c72fcbe409558e34bde70fb5fa1233b68ca3ee860d3c6b5b51b.png)

[Compare with the original](../../library/ecma-48/cursor/cup-default-parameters/README.md)

<sub>`ecma-48/cursor/cup-default-parameters` · status verified · tests `ecma-48/cursor/cup-default-parameters#no-parameters` ✅, `ecma-48/cursor/cup-default-parameters#empty-line` ✅, `ecma-48/cursor/cup-default-parameters#empty-column` ✅, `ecma-48/cursor/cup-default-parameters#trailing-column-omitted` ✅, `ecma-48/cursor/cup-default-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-cursor-cuu-moves-cursor-up"></a>

## ✅ Moving the cursor up

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**What you should see:** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor up on Genuine VT100 firmware (emulated) (test demo)](../media/89/89c6908bb5645bfb3cd0287bcd186dc96371670819b4712047a83557741d3e90.png)

[Compare with the original](../../library/ecma-48/cursor/cuu-moves-cursor-up/README.md)

<sub>`ecma-48/cursor/cuu-moves-cursor-up` · status verified · tests `ecma-48/cursor/cuu-moves-cursor-up#by-count` ✅, `ecma-48/cursor/cuu-moves-cursor-up#no-parameter` ✅, `ecma-48/cursor/cuu-moves-cursor-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-cursor-cud-moves-cursor-down"></a>

## ✅ Moving the cursor down

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**What you should see:** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor down on Genuine VT100 firmware (emulated) (test demo)](../media/e7/e7590b53168eb6c2bff5d272de5c1cf6997ef93c7fb04384748e1398d68c5233.png)

[Compare with the original](../../library/ecma-48/cursor/cud-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/cud-moves-cursor-down` · status verified · tests `ecma-48/cursor/cud-moves-cursor-down#by-count` ✅, `ecma-48/cursor/cud-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/cud-moves-cursor-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-cursor-cuf-moves-cursor-right"></a>

## ✅ Moving the cursor right

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**What you should see:** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right on Genuine VT100 firmware (emulated) (test demo)](../media/ce/ce57debd5484a5520fd01d4be8dec960f75699873c0ced04237f7aaa22c4b76f.png)

[Compare with the original](../../library/ecma-48/cursor/cuf-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/cuf-moves-cursor-right` · status verified · tests `ecma-48/cursor/cuf-moves-cursor-right#by-count` ✅, `ecma-48/cursor/cuf-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/cuf-moves-cursor-right#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-cursor-cub-moves-cursor-left"></a>

## ✅ Moving the cursor left

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**What you should see:** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor left on Genuine VT100 firmware (emulated) (test demo)](../media/1a/1a5cec48bc05287aff992770ff0ebc97dee88f933f55bfa1b13c3634942af242.png)

[Compare with the original](../../library/ecma-48/cursor/cub-moves-cursor-left/README.md)

<sub>`ecma-48/cursor/cub-moves-cursor-left` · status verified · tests `ecma-48/cursor/cub-moves-cursor-left#by-count` ✅, `ecma-48/cursor/cub-moves-cursor-left#no-parameter` ✅, `ecma-48/cursor/cub-moves-cursor-left#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

## ✅ Jumping the cursor to a row and column (second form)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**What you should see:** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Jumping the cursor to a row and column (second form) on Genuine VT100 firmware (emulated) (test demo)](../media/ef/efff66231463d270bf39db096076f6021d5748b1c6bd18cf12cd54c839df735e.png)

[Compare with the original](../../library/ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

<sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column` · status verified · tests `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#positions` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#no-parameters` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#empty-line` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#column-omitted` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

## ❔ Erasing from the cursor to the end of the screen

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Erasing from the cursor to the end of the screen on Genuine VT100 firmware (emulated) (test demo)](../media/8b/8b91c33532c9d3caaf5da3c65314e6950e6198fb35614452e4738fe042d019d4.png)

**Why this could not be scored**

- Test *no-parameter*: the test could not read the screen to check this
- Test *zero-parameter*: the test could not read the screen to check this

[Compare with the original](../../library/ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

<sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter` ❔, `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter` ❔, `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)

</details>

<a id="ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

## ❔ Erasing from the top of the screen to the cursor

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Erasing from the top of the screen to the cursor on Genuine VT100 firmware (emulated) (test demo)](../media/e0/e07169bc002afdf187ac10295977585642442b41f2c48700d8b96084c4bfa7e1.png)

**Why this could not be scored**

- Test *erases-before*: the test could not read the screen to check this

[Compare with the original](../../library/ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

<sub>`ecma-48/erase/ed-one-erases-from-start-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before` ❔, `ecma-48/erase/ed-one-erases-from-start-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)

</details>

<a id="ecma-48-erase-ed-two-erases-whole-screen"></a>

## ❔ Clearing the whole screen

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Clearing the whole screen on Genuine VT100 firmware (emulated) (test demo)](../media/03/03a89b5775cd6ae7380ad31d39af35033a6dbb1d6110e4bc9db947b04563a673.png)

**Why this could not be scored**

- Test *erases-all*: the test could not read the screen to check this

[Compare with the original](../../library/ecma-48/erase/ed-two-erases-whole-screen/README.md)

<sub>`ecma-48/erase/ed-two-erases-whole-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-two-erases-whole-screen#erases-all` ❔, `ecma-48/erase/ed-two-erases-whole-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#erases-all`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)

</details>

<a id="ecma-48-erase-el-zero-erases-to-end-of-line"></a>

## ❔ Erasing from the cursor to the end of the row

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Erasing from the cursor to the end of the row on Genuine VT100 firmware (emulated) (test demo)](../media/db/db8e92656523f99d74ea94f72d004acfb22788064aa5dd77c49ee75dbab04d9a.png)

**Why this could not be scored**

- Test *no-parameter*: the test could not read the screen to check this
- Test *zero-parameter*: the test could not read the screen to check this

[Compare with the original](../../library/ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

<sub>`ecma-48/erase/el-zero-erases-to-end-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter` ❔, `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter` ❔, `ecma-48/erase/el-zero-erases-to-end-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)

</details>

<a id="ecma-48-erase-el-one-erases-from-start-of-line"></a>

## ❔ Erasing from the start of the row to the cursor

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Erasing from the start of the row to the cursor on Genuine VT100 firmware (emulated) (test demo)](../media/87/870ce23420307bddd6313555229df0e96a0897a14f35c5a0385fbfa73d65aad1.png)

**Why this could not be scored**

- Test *erases-before*: the test could not read the screen to check this

[Compare with the original](../../library/ecma-48/erase/el-one-erases-from-start-of-line/README.md)

<sub>`ecma-48/erase/el-one-erases-from-start-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-one-erases-from-start-of-line#erases-before` ❔, `ecma-48/erase/el-one-erases-from-start-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#erases-before`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)

</details>

<a id="ecma-48-erase-el-two-erases-whole-line"></a>

## ❔ Erasing the whole row

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Erasing the whole row on Genuine VT100 firmware (emulated) (test demo)](../media/b4/b47b253046ad3f32ac8fe4079bd04cd4f5a781bad1f1155d9129596e3975eec3.png)

**Why this could not be scored**

- Test *erases-line*: the test could not read the screen to check this

[Compare with the original](../../library/ecma-48/erase/el-two-erases-whole-line/README.md)

<sub>`ecma-48/erase/el-two-erases-whole-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-two-erases-whole-line#erases-line` ❔, `ecma-48/erase/el-two-erases-whole-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/erase/el-two-erases-whole-line#erases-line`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-two-erases-whole-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)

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

- Run `2026-12-22T174936Z-3556`, primary cold run of a paired acquisition, recorded 2026-12-22T17:49:36Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-da-request-answered"></a>

## ✅ Asking the terminal what kind of device it is

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**What you should see:** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Asking the terminal what kind of device it is on Genuine VT100 firmware (emulated) (test demo)](../media/19/199303a07c3b964e14efd961124f1ac9be512c2c93c9d745c476088ff984f014.png)

[Compare with the original](../../library/ecma-48/reports/da-request-answered/README.md)

<sub>`ecma-48/reports/da-request-answered` · status verified · tests `ecma-48/reports/da-request-answered#no-parameter` ✅, `ecma-48/reports/da-request-answered#zero-parameter` ✅, `ecma-48/reports/da-request-answered#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on Genuine VT100 firmware (emulated) (test demo)](../media/0c/0c47032d5cfe4d6ff08264eb5d85bafd25a163b152d0b8daa0a828ac5cc67dd2.png)

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

## ✅ Going to the start of the next row in one step

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**What you should see:** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Going to the start of the next row in one step on Genuine VT100 firmware (emulated) (test demo)](../media/e5/e52b4c58ea59c8875a361cda9d82c239ea9d56596ee404a08f2121c0ae066378.png)

[Compare with the original](../../library/ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

<sub>`ecma-48/scroll/nel-moves-to-start-of-next-line` · status verified · tests `ecma-48/scroll/nel-moves-to-start-of-next-line#one-step` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#two-steps` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

## ✅ Stepping the cursor up one row

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**What you should see:** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Stepping the cursor up one row on Genuine VT100 firmware (emulated) (test demo)](../media/36/369e8b4d1af6095bc79b3a8c533a02f89d388c679c2d8875612e4b779a2269e5.png)

[Compare with the original](../../library/ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

<sub>`ecma-48/scroll/ri-moves-cursor-up-one-line` · status verified · tests `ecma-48/scroll/ri-moves-cursor-up-one-line#one-step` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#three-steps` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ❔ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on Genuine VT100 firmware (emulated) (test demo)](../media/fd/fd39d35f881b1a7a07b5058b0de4d4fc8e000bac0201ff4046d4bedf1719fc02.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-bold*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.
- Test *demo*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ❔, `ecma-48/sgr/sgr-one-selects-bold#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: no route: needs one of :decrqss, :checksum

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ❔ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on Genuine VT100 firmware (emulated) (test demo)](../media/88/8859adc3d4ba3ace796fffe69275148332687f41ba73527dfd40de861ec50f02.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-underline*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.
- Test *demo*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ❔, `ecma-48/sgr/sgr-four-selects-underline#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: no route: needs one of :decrqss, :checksum

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ❔ Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

- Test *sets-blink*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.
- Test *demo*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ❔, `ecma-48/sgr/sgr-five-selects-blink#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: no route: needs one of :decrqss, :checksum; capture failed: the capture command exited 2: short animation capture: 3967 ms

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ❔ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on Genuine VT100 firmware (emulated) (test demo)](../media/2b/2ba975d9430b8097defa652471a6ab51226222f500584d2e3c97914b36a7f98d.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-negative-image*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.
- Test *demo*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ❔, `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: no route: needs one of :decrqss, :checksum

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ❔ Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

- Test *zero-parameter*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.
- Test *no-parameter*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.
- Test *demo*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ❔, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ❔, `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: no route: needs one of :decrqss, :checksum; capture failed: the capture command exited 2: short animation capture: 3967 ms

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on Genuine VT100 firmware (emulated) (test demo)](../media/ab/aba596d09ec4e4453431e5e43b284beac7e784609469f22ec8c6f9e9f3a28b79.png)

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status verified · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

## ✅ Removing one tab stop

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop on Genuine VT100 firmware (emulated) (test demo)](../media/90/904f20c82cbba55c2c2ac0a09e58ee958fa3a53c19852de3793c3c644ad93736.png)

[Compare with the original](../../library/ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

<sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor` · status verified · tests `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#zero-parameter` ✅, `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-tabs-tbc-no-parameter-means-zero"></a>

## ✅ Removing one tab stop with the short form

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop with the short form on Genuine VT100 firmware (emulated) (test demo)](../media/e7/e70e1fac8d6299fec84f46c370298c8232212b5445204f00dc1abcce5dce81c6.png)

[Compare with the original](../../library/ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

<sub>`ecma-48/tabs/tbc-no-parameter-means-zero` · status verified · tests `ecma-48/tabs/tbc-no-parameter-means-zero#no-parameter` ✅, `ecma-48/tabs/tbc-no-parameter-means-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on Genuine VT100 firmware (emulated) (test demo)](../media/0e/0e26bf4c9d21b8b23b9645bdee10fa84956a4a33f1539ae65fa13f1f3cbdb9a6.png)

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status verified · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ❔ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on Genuine VT100 firmware (emulated) (test demo)](../media/61/619d90c21049843072874f7c283856973c578f72035fb9ab50d6f54bd31391d9.png)

**Why this could not be scored**

- Test *designate-special-graphics*: the test could not determine which glyph the terminal drew
- Test *designate-ascii-again*: the test could not determine which glyph the terminal drew

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ❔, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ❔, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: no route: needs one of :grid
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: no route: needs one of :grid
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ❔ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on Genuine VT100 firmware (emulated) (test demo)](../media/dd/dd0e97c2236c17fe02b0b5c0fe5390846b06ef3d59b1318bfff9fea1f1753e83.png)

**Why this could not be scored**

- Test *no-effect-before-so*: the test could not determine which glyph the terminal drew
- Test *effect-after-so*: the test could not determine which glyph the terminal drew

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ❔, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ❔, `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: no route: needs one of :grid
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: no route: needs one of :grid
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ❔ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test demo)](../media/04/04d954d9f7b6e1185d8529357bcdbdb5e6895cc4f2696b6fd82f9fa122644a05.png)

**Why this could not be scored**

- Test *so-then-si*: the test could not determine which glyph the terminal drew
- Test *shift-lasts*: the test could not determine which glyph the terminal drew

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ❔, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ❔, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: no route: needs one of :grid
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: no route: needs one of :grid
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ❔ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on Genuine VT100 firmware (emulated) (test demo)](../media/75/753287d306b31a50ecbd0cf4b01278ee43da12b401544609028386102fdb5b25.png)

**Why this could not be scored**

- Test *after-several-shifts*: the test could not determine which glyph the terminal drew
- Test *until-redesignated*: the test could not determine which glyph the terminal drew

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ❔, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ❔, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-16T010755Z-aa1c`, whole run, recorded 2026-11-16T01:07:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: no route: needs one of :grid
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: no route: needs one of :grid
- Note from test `ecma-35/designation/designation-survives-locking-shifts#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)

</details>

<a id="dec-vt52-cursor-cursor-moves-stop-at-edges"></a>

## ✅ VT52 arrow commands move one step and stop at the edge

The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. At the edge of the screen the cursor simply stays put, so a program can push it against an edge without wrapping or scrolling.

**What you should see:** A plus sign marks the middle of a small cross; the letters U, D, R and L cover the dots directly above, below, right and left of it, each written after one VT52 move from the plus sign. The letter E covers the dot in the top-right corner of the screen: it was moved up and right three times each from row 2, column 78, more than there was room for. When the moves do nothing, the letters pile up on the plus sign; when they do not stop at the edge, E is missing from its corner.

![VT52 arrow commands move one step and stop at the edge on Genuine VT100 firmware (emulated) (test demo)](../media/18/186646a333b332f347e40a7a8f6c251c4191d89a3a0bcb743a0ea9d2ec6ce919.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/cursor/cursor-moves-stop-at-edges/README.md)

<sub>`dec-vt52/cursor/cursor-moves-stop-at-edges` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/cursor-moves-stop-at-edges#bottom-right-edge` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#demo` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#up` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#down` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#right` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#left` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#top-left-edge` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T024234Z-22d2`, single cold capture, recorded 2026-12-21T02:42:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment a9f24fe9b1608912cdad6d852bfafb91d303f4dc3a997feeed0c9a89e8e4dae1.
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#bottom-right-edge`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#demo`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#up`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#down`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#right`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#left`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#top-left-edge`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-h-homes-cursor"></a>

## ✅ The VT52 home command

The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. Programs written for it use it before redrawing the screen.

**What you should see:** The letter H covers the dot in the top-left corner: it was written after the VT52 home command, sent with the cursor near the bottom of the screen. When the command is ignored, H appears near the bottom instead and the dot stays visible.

![The VT52 home command on Genuine VT100 firmware (emulated) (test demo)](../media/84/84f8a04b2bab9aae612c5e30e7e5142f13ae6c366f84775bd10962b2609221e8.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/cursor/esc-h-homes-cursor/README.md)

<sub>`dec-vt52/cursor/esc-h-homes-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-h-homes-cursor#demo` ✅, `dec-vt52/cursor/esc-h-homes-cursor#from-middle` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T024234Z-22d2`, single cold capture, recorded 2026-12-21T02:42:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment a9f24fe9b1608912cdad6d852bfafb91d303f4dc3a997feeed0c9a89e8e4dae1.
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#demo`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#from-middle`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ✅ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on Genuine VT100 firmware (emulated) (test demo)](../media/da/da13ad1ec515d25b1f83e7530a7eee6fdf74405a27194d0ab0118b856acb63cf.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/cursor/esc-y-addresses-line-and-column/README.md)

<sub>`dec-vt52/cursor/esc-y-addresses-line-and-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-y-addresses-line-and-column#middle` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T024234Z-22d2`, single cold capture, recorded 2026-12-21T02:42:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment a9f24fe9b1608912cdad6d852bfafb91d303f4dc3a997feeed0c9a89e8e4dae1.
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#middle`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-ignores-out-of-range-values"></a>

## ✅ A VT52 jump past the edge keeps that coordinate

If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. This differs from the ANSI cursor jump, which stops at the edge.

**What you should see:** The letter A covers the dot on row 6, column 30: the cursor was on row 6 when a VT52 jump asked for row 25 (one past the bottom) and column 30, so only the column changed. The letter B covers the dot on row 9, column 31: a jump asked for row 9 and column 81 (one past the right edge), so only the row changed. When the terminal stops at the edge instead, A lands on the bottom row and B in the last column.

![A VT52 jump past the edge keeps that coordinate on Genuine VT100 firmware (emulated) (test demo)](../media/1b/1b10f7620d56c4f3f6a9ca3981695f0bbbc6b252a52c7954247f0472d2b5aab7.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md)

<sub>`dec-vt52/cursor/esc-y-ignores-out-of-range-values` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo` ✅, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#line-out-of-range` ✅, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#column-out-of-range` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T024234Z-22d2`, single cold capture, recorded 2026-12-21T02:42:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment a9f24fe9b1608912cdad6d852bfafb91d303f4dc3a997feeed0c9a89e8e4dae1.
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#line-out-of-range`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#column-out-of-range`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-i-moves-cursor-up"></a>

## ✅ The VT52 reverse line feed moves up a row

The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping.

**What you should see:** The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot.

![The VT52 reverse line feed moves up a row on Genuine VT100 firmware (emulated) (test demo)](../media/7c/7c5093e126b29ef5e3e9aa698d2de053ffd08728873214aafcc1c7d7b2e5411f.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/cursor/esc-i-moves-cursor-up/README.md)

<sub>`dec-vt52/cursor/esc-i-moves-cursor-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-i-moves-cursor-up#demo` ✅, `dec-vt52/cursor/esc-i-moves-cursor-up#one-line` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T024234Z-22d2`, single cold capture, recorded 2026-12-21T02:42:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment a9f24fe9b1608912cdad6d852bfafb91d303f4dc3a997feeed0c9a89e8e4dae1.
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#demo`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#one-line`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-j-erases-to-end-of-screen"></a>

## ✅ The VT52 erase to the end of the screen

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

**What you should see:** Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

![The VT52 erase to the end of the screen on Genuine VT100 firmware (emulated) (test demo)](../media/02/02f829dce1a34cee3d21996703d748a4f6e4ab0b66e8081ff32ec5c0715ac2b6.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md)

<sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen` · status draft · tests `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases` ✅, `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo` ✅, `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T080237Z-d207`, single cold capture, recorded 2026-12-20T08:02:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 9414a3154c5abea2a9437b8becdd78e9b9697e9d982a9e9c682a6b9983d99d9a.
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-k-erases-to-end-of-line"></a>

## ✅ The VT52 erase to the end of the line

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

**What you should see:** Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

![The VT52 erase to the end of the line on Genuine VT100 firmware (emulated) (test demo)](../media/92/92eac378b6da722f6bec6b00aed2f624f8d25e4113e02ba99b70dcb45c1500ed.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/erase/esc-k-erases-to-end-of-line/README.md)

<sub>`dec-vt52/erase/esc-k-erases-to-end-of-line` · status draft · tests `dec-vt52/erase/esc-k-erases-to-end-of-line#erases` ✅, `dec-vt52/erase/esc-k-erases-to-end-of-line#demo` ✅, `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T080237Z-d207`, single cold capture, recorded 2026-12-20T08:02:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 9414a3154c5abea2a9437b8becdd78e9b9697e9d982a9e9c682a6b9983d99d9a.
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#erases`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#demo`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-modes-esc-less-than-returns-to-ansi-mode"></a>

## ✅ Leaving VT52 mode

A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. Without it, a program that switched to VT52 commands could never get the normal commands back.

**What you should see:** The letter A covers the dot on row 6, column 11. The terminal was switched to VT52 commands, the cursor placed on row 6, column 10 with a VT52 jump, the terminal switched back with the VT52 "enter ANSI mode" command, and the cursor moved right one column with the normal command before A was written. When the switch back fails, the normal command shows up as stray characters and A is elsewhere.

![Leaving VT52 mode on Genuine VT100 firmware (emulated) (test demo)](../media/ca/ca7c0c01acfbca1b56fc74284d9d55f6ad448f36343d619965d8f59c19c768b1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md)

<sub>`dec-vt52/modes/esc-less-than-returns-to-ansi-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#ansi-cuf-works` ✅, `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T024234Z-22d2`, single cold capture, recorded 2026-12-21T02:42:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment a9f24fe9b1608912cdad6d852bfafb91d303f4dc3a997feeed0c9a89e8e4dae1.
- Note from test `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#ansi-cuf-works`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-reports-esc-z-identifies-as-vt52"></a>

## ✅ Identifying VT52 compatibility mode

A program can ask whether a terminal is using the older VT52 commands. A VT100 in that compatibility mode answers with a fixed three-character code. A physical VT52 has a different identifier.

**What you should see:** The terminal was switched to VT52 commands and asked to identify itself. The line "Terminal answered:" shows ESC / Z, matching the correct compatibility-mode answer printed above it. "(no answer)" or a different code does not match the VT100's VT52-mode reply.

![Identifying VT52 compatibility mode on Genuine VT100 firmware (emulated) (test demo)](../media/49/49e647ad584d36f0fbdfe9d6839e3227f1a3421e95222f789bf35587a58624fe.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/reports/esc-z-identifies-as-vt52/README.md)

<sub>`dec-vt52/reports/esc-z-identifies-as-vt52` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/reports/esc-z-identifies-as-vt52#answered` ✅, `dec-vt52/reports/esc-z-identifies-as-vt52#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T015107Z-1f53`, single cold capture, recorded 2026-12-20T01:51:07Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#answered`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-scroll-esc-i-at-top-scrolls-down"></a>

## ✅ The VT52 reverse line feed scrolls back at the top

On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. Programs use it to scroll back through text.

**What you should see:** The top row is empty except for an S written there after the scroll, and the line "was on row 1" now sits on row 2, "was on row 2" on row 3. When the command does not scroll, the title and those lines stay where they were and S overwrites the title's first letter.

![The VT52 reverse line feed scrolls back at the top on Genuine VT100 firmware (emulated) (test demo)](../media/0a/0a1c6ed67e813ee943307b1fd15b5194bb9c8e1a0bf443176395fd941994f2ac.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md)

<sub>`dec-vt52/scroll/esc-i-at-top-scrolls-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls` ✅, `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T080237Z-d207`, single cold capture, recorded 2026-12-20T08:02:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 9414a3154c5abea2a9437b8becdd78e9b9697e9d982a9e9c682a6b9983d99d9a.
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls`: reprobed after DECSCL: level 1
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ✅ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test demo)](../media/70/70117fedde61c583b698e746970ad673f0e16501835d2b6d7d21ec42ce3bbdf5.png)

Screen measurements for test demo <img src="../media/11/11dd7d6430b5fc7caa2397499e0dc465c1624c0730f2db5eeefe93396f4497d6.png" alt="VT100 character reference" width="240"> <img src="../media/11/11dd7d6430b5fc7caa2397499e0dc465c1624c0730f2db5eeefe93396f4497d6.png" alt="VT100 character reference" width="240"> <img src="../media/ad/ad0b5ce5742b778a7a4e3237362a9452bd513f745f3856434a2017d5d3d6bc79.png" alt="VT100 character reference" width="240"> <img src="../media/11/11dd7d6430b5fc7caa2397499e0dc465c1624c0730f2db5eeefe93396f4497d6.png" alt="VT100 character reference" width="240"> <img src="../media/11/11dd7d6430b5fc7caa2397499e0dc465c1624c0730f2db5eeefe93396f4497d6.png" alt="VT100 character reference" width="240"> <img src="../media/ad/ad0b5ce5742b778a7a4e3237362a9452bd513f745f3856434a2017d5d3d6bc79.png" alt="VT100 character reference" width="240"> <img src="../media/70/70117fedde61c583b698e746970ad673f0e16501835d2b6d7d21ec42ce3bbdf5.png" alt="VT100 cursor blink" width="240"> <img src="../media/70/70117fedde61c583b698e746970ad673f0e16501835d2b6d7d21ec42ce3bbdf5.png" alt="VT100 cursor blink" width="240"> <img src="../media/19/1909ba1932608fb85bc40b0da03bbb324336a4f1f201d1f2ef399ca93cfd875e.png" alt="VT100 cursor blink" width="240"> <img src="../media/70/70117fedde61c583b698e746970ad673f0e16501835d2b6d7d21ec42ce3bbdf5.png" alt="VT100 cursor blink" width="240"> <img src="../media/70/70117fedde61c583b698e746970ad673f0e16501835d2b6d7d21ec42ce3bbdf5.png" alt="VT100 cursor blink" width="240"> <img src="../media/19/1909ba1932608fb85bc40b0da03bbb324336a4f1f201d1f2ef399ca93cfd875e.png" alt="VT100 cursor blink" width="240">

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](../media/e2/e24f0009459acf7962084f7f66fd0213664a2c1c3c8185eed72b4122e160c3cb.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](../media/dc/dc69fa6d7394fe870238ff99ce13a034cce16948acb839acb5750de968cca148.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](../media/a6/a6f637b1b526db216c46cd000417ce1a7217e39dd6373e3753fe83ed7538120c.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](../media/fc/fc6575ca52b48ba7f3c352f60176ed02f2d872c206e295167f0e4a45e9129f18.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated), enlarged (test line-pieces)](../media/e9/e90518d13079eff33534de8d3ca9dc8e3220f24a5e6005c551e8b2a83c2013cf.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](../media/78/7829c3b31b243fd24028efb46c8f6edc98d47f10f7e0f32da97f6179f4cb1356.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](../media/59/595eafe047ff00460c6db584ea2df002c555943cb1a4ae5a8ae8792e49cb97ab.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](../media/44/4461fe50ebac822c93f570724270b14b106476506d1656b9618fa7036cf58d81.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](../media/18/184e649fb47e0e458913ce58f3a7602911e03e51420b4224d87152f6aeb6e3d4.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated), enlarged (test ascii-unaffected)](../media/50/506616e3627690b01846b5625910be827652d52ddcbdf0ea046fa39419c9f73c.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test line-pieces: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/e2/e24f0009459acf7962084f7f66fd0213664a2c1c3c8185eed72b4122e160c3cb.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/a6/a6f637b1b526db216c46cd000417ce1a7217e39dd6373e3753fe83ed7538120c.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test ascii-unaffected: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/78/7829c3b31b243fd24028efb46c8f6edc98d47f10f7e0f32da97f6179f4cb1356.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/44/4461fe50ebac822c93f570724270b14b106476506d1656b9618fa7036cf58d81.png" alt="Whole screen with the reference characters added" width="240">.

- Test *line-pieces*: The cells the test wrote look exactly like this terminal's own ┘┐┌└┼─├┤┴┬│, pixel for pixel, and not like its jklmnqtuvwx. The ┘┐┌└┼─├┤┴┬│ was also checked against the pinned font.
- Test *ascii-unaffected*: The cells the test wrote look exactly like this terminal's own ABC, pixel for pixel. The ABC was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#demo` ✅, `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ✅, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T110034Z-3685`, primary cold run of a paired acquisition, recorded 2026-12-20T11:00:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 7a2ec35949e23e62e5e6640eac46caef89e15119282535374149415f9fad8d49.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: Readback: glyph comparison
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: Readback: glyph comparison
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ✅ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](../media/30/3007eb25a2d4a8020869a76b33970354752c20991e9e04b0269564c99d94e724.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](../media/2e/2e8cd5cb28c6513cc273a0ca41eb8a10d028cbe89a6ff72a13da1ee5b4a161c0.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](../media/63/6355ef7c0817013136c2b179c0de4f4d0243bf1e1cd6a85157d7cf9a72b27f6f.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](../media/4b/4b919c8c61f0be0aedfd148d90657f132b6b499da91913124167b562ef0d1cef.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated), enlarged (test pound)](../media/54/54464bed48fdd37cb5ebe992eae41dcb2883119c018d3a75fd37ae20d39617f2.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](../media/f3/f327fdbbe2077614da6d89e3b080dd8f9dff46045a231e20c0980e2eaff12176.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](../media/f3/f327fdbbe2077614da6d89e3b080dd8f9dff46045a231e20c0980e2eaff12176.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](../media/40/40b1c847e16a82d0abc79154588f8bc251791d546ae13efc26dcaad22986037d.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](../media/70/70604994b95986253ffc9bc5a7f7651b6300275b6afb1844420c078f389b3249.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](../media/04/04f74d76e2a7362ddbcedf8506d4c5f548a881f0f00f94d41f82d0d2ce87d3dd.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated), enlarged (test demo)](../media/e3/e3fac40c5284360213da7cd984c664b8d871325f7ba907766ea170747594c6bf.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test pound: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/30/3007eb25a2d4a8020869a76b33970354752c20991e9e04b0269564c99d94e724.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/63/6355ef7c0817013136c2b179c0de4f4d0243bf1e1cd6a85157d7cf9a72b27f6f.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/f3/f327fdbbe2077614da6d89e3b080dd8f9dff46045a231e20c0980e2eaff12176.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/70/70604994b95986253ffc9bc5a7f7651b6300275b6afb1844420c078f389b3249.png" alt="Whole screen with the reference characters added" width="240">.

- Test *pound*: The cells the test wrote look exactly like this terminal's own £1£, pixel for pixel, and not like its #1#. The £1£ was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own £1ABC, pixel for pixel, and not like its #1ABC. The £1ABC was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status verified-provisional · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ✅, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, primary cold run of a paired acquisition, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: Readback: glyph comparison
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: Readback: glyph comparison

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

- Run `2026-12-21T073953Z-41f1`, primary cold run of a paired acquisition, recorded 2026-12-21T07:39:53Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 155ac2c85ab201e5837bfe26c3e16bae9e880cd66617f5939a5922195ac7eeeb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-zero-parameter-means-one"></a>

## ✅ A zero row or column in a cursor jump means 1

DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this.

**What you should see:** On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![A zero row or column in a cursor jump means 1 on Genuine VT100 firmware (emulated) (test demo)](../media/69/69df10aee18f592f7886d9e5fe55b27e037f1230cab604ea5e1e78caaa2bb657.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-zero-parameter-means-one/README.md)

<sub>`dec-vt100/cursor/cup-zero-parameter-means-one` · status verified · tests `dec-vt100/cursor/cup-zero-parameter-means-one#both-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#line-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#column-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, primary cold run of a paired acquisition, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Genuine VT100 firmware (emulated) (test demo)](../media/1f/1f91322ec9a73858d6c16ec43db23ec0ac3aab43529e89871e60a0d4a0a0ae6e.png)

Screen measurements for test relative-line <img src="../media/2a/2ab7bf1b88b285765406262d0308f5317e15a240bdde863ab6d6d67674a5099e.png" alt="cursor on a space" width="240"> <img src="../media/2a/2ab7bf1b88b285765406262d0308f5317e15a240bdde863ab6d6d67674a5099e.png" alt="cursor on a space" width="240"> <img src="../media/8f/8f6579689581f126d7c83267f8c98880e5449029da73c7c5b44c6d2f395f0f7c.png" alt="cursor on a space" width="240"> <img src="../media/2a/2ab7bf1b88b285765406262d0308f5317e15a240bdde863ab6d6d67674a5099e.png" alt="cursor on a space" width="240"> <img src="../media/2a/2ab7bf1b88b285765406262d0308f5317e15a240bdde863ab6d6d67674a5099e.png" alt="cursor on a space" width="240"> <img src="../media/8f/8f6579689581f126d7c83267f8c98880e5449029da73c7c5b44c6d2f395f0f7c.png" alt="cursor on a space" width="240"> <img src="../media/4e/4e8c53d4eaeb5a8ab5d06d267aa8cc3141bb628d03a2fa28e010554ca3815cee.png" alt="cursor on A" width="240"> <img src="../media/4e/4e8c53d4eaeb5a8ab5d06d267aa8cc3141bb628d03a2fa28e010554ca3815cee.png" alt="cursor on A" width="240"> <img src="../media/8f/8f6579689581f126d7c83267f8c98880e5449029da73c7c5b44c6d2f395f0f7c.png" alt="cursor on A" width="240"> <img src="../media/4e/4e8c53d4eaeb5a8ab5d06d267aa8cc3141bb628d03a2fa28e010554ca3815cee.png" alt="cursor on A" width="240"> <img src="../media/4e/4e8c53d4eaeb5a8ab5d06d267aa8cc3141bb628d03a2fa28e010554ca3815cee.png" alt="cursor on A" width="240"> <img src="../media/8f/8f6579689581f126d7c83267f8c98880e5449029da73c7c5b44c6d2f395f0f7c.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/40/40a1b862814f32db7fbdc3d67f730f14903deae34d9afbba0a4ebde158c9e540.png" alt="cursor on a space" width="240"> <img src="../media/40/40a1b862814f32db7fbdc3d67f730f14903deae34d9afbba0a4ebde158c9e540.png" alt="cursor on a space" width="240"> <img src="../media/f5/f5c7958b7d8e7e815b067654adebebd8726beaf7390f9299fd3043f2ad3b6ff9.png" alt="cursor on a space" width="240"> <img src="../media/40/40a1b862814f32db7fbdc3d67f730f14903deae34d9afbba0a4ebde158c9e540.png" alt="cursor on a space" width="240"> <img src="../media/40/40a1b862814f32db7fbdc3d67f730f14903deae34d9afbba0a4ebde158c9e540.png" alt="cursor on a space" width="240"> <img src="../media/f5/f5c7958b7d8e7e815b067654adebebd8726beaf7390f9299fd3043f2ad3b6ff9.png" alt="cursor on a space" width="240"> <img src="../media/d8/d8646494aa8fc862ed354ad5eab7796d67b5f12c27478eb56ac787414a1b07ea.png" alt="cursor on A" width="240"> <img src="../media/d8/d8646494aa8fc862ed354ad5eab7796d67b5f12c27478eb56ac787414a1b07ea.png" alt="cursor on A" width="240"> <img src="../media/f5/f5c7958b7d8e7e815b067654adebebd8726beaf7390f9299fd3043f2ad3b6ff9.png" alt="cursor on A" width="240"> <img src="../media/d8/d8646494aa8fc862ed354ad5eab7796d67b5f12c27478eb56ac787414a1b07ea.png" alt="cursor on A" width="240"> <img src="../media/d8/d8646494aa8fc862ed354ad5eab7796d67b5f12c27478eb56ac787414a1b07ea.png" alt="cursor on A" width="240"> <img src="../media/f5/f5c7958b7d8e7e815b067654adebebd8726beaf7390f9299fd3043f2ad3b6ff9.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/61/61030b9c5bbfc37041935643a53ed2b90c98892895164c9566925415a1a0cd87.png" alt="cursor on a space" width="240"> <img src="../media/61/61030b9c5bbfc37041935643a53ed2b90c98892895164c9566925415a1a0cd87.png" alt="cursor on a space" width="240"> <img src="../media/b4/b47cb49a297e06966bdd3bb679db89cc145e7e7a6cec57b0c4cb120104773502.png" alt="cursor on a space" width="240"> <img src="../media/61/61030b9c5bbfc37041935643a53ed2b90c98892895164c9566925415a1a0cd87.png" alt="cursor on a space" width="240"> <img src="../media/61/61030b9c5bbfc37041935643a53ed2b90c98892895164c9566925415a1a0cd87.png" alt="cursor on a space" width="240"> <img src="../media/b4/b47cb49a297e06966bdd3bb679db89cc145e7e7a6cec57b0c4cb120104773502.png" alt="cursor on a space" width="240"> <img src="../media/ec/ecacbc0f57f96414cf81bb8f2d0c92c1b13ec66db5e90afdaf1d5571b3bbf79c.png" alt="cursor on A" width="240"> <img src="../media/ec/ecacbc0f57f96414cf81bb8f2d0c92c1b13ec66db5e90afdaf1d5571b3bbf79c.png" alt="cursor on A" width="240"> <img src="../media/b4/b47cb49a297e06966bdd3bb679db89cc145e7e7a6cec57b0c4cb120104773502.png" alt="cursor on A" width="240"> <img src="../media/ec/ecacbc0f57f96414cf81bb8f2d0c92c1b13ec66db5e90afdaf1d5571b3bbf79c.png" alt="cursor on A" width="240"> <img src="../media/ec/ecacbc0f57f96414cf81bb8f2d0c92c1b13ec66db5e90afdaf1d5571b3bbf79c.png" alt="cursor on A" width="240"> <img src="../media/b4/b47cb49a297e06966bdd3bb679db89cc145e7e7a6cec57b0c4cb120104773502.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="after reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T014623Z-a962`, primary cold run of a paired acquisition, recorded 2026-12-21T01:46:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuu-stops-at-top-margin"></a>

## ✅ Moving the cursor up stops at the top of the scrolling region

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Moving the cursor up stops at the top of the scrolling region on Genuine VT100 firmware (emulated) (test demo)](../media/56/56c17724ee3eef0451a2756c4649c685621902eb1a08b20ddbf2d6e792174f97.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

<sub>`dec-vt100/cursor/cuu-stops-at-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuu-stops-at-top-margin#inside-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#screen-top` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#above-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T015107Z-1f53`, single cold capture, recorded 2026-12-20T01:51:07Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

## ✅ Moving the cursor down stops at the bottom of the scrolling region

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Moving the cursor down stops at the bottom of the scrolling region on Genuine VT100 firmware (emulated) (test demo)](../media/75/75f9c39cf2b7e6bdb9db925dd1cf677639510a7bcf76aa417c537a35722ae058.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

<sub>`dec-vt100/cursor/cud-stops-at-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cud-stops-at-bottom-margin#demo` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#inside-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#screen-bottom` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#below-region` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuf-stops-at-right-margin"></a>

## ❌ Moving the cursor right stops at the right edge

When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. Programs use this to reach the right edge without knowing how wide the screen is.

**What you should see:** The letters A and B sit in the last column of rows 5 and 7, at the far right, each at the end of the arrow that points to its place. A was moved right 200 columns from the start of its row, B 40 columns from column 60. When the cursor wraps instead of stopping, the letters land at the start of rows 6 and 8, under the arrows.

![Moving the cursor right stops at the right edge on Genuine VT100 firmware (emulated) (test demo)](../media/c9/c9602af8697bb914eef600c4b08c27ad66d3f8538674d74da9d0fa6008d8c87f.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected the cell at row 7, column 80 to hold “B”; the cell at row 7, column 80 held an empty cell; expected the cell at row 8, column 1 to hold an empty cell; the cell at row 8, column 1 held “B”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cuf-stops-at-right-margin/README.md)

<sub>`dec-vt100/cursor/cuf-stops-at-right-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuf-stops-at-right-margin#demo` ❌, `dec-vt100/cursor/cuf-stops-at-right-margin#from-start-of-line` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#near-the-edge` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cub-stops-at-left-margin"></a>

## ✅ Moving the cursor left stops at the left edge

When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. Programs rely on this to return to the start of a line without counting.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was moved left 99 columns from column 40, B 3 columns from column 2. When the cursor wraps back instead of stopping, a letter lands at the end of the row above and its dot stays visible.

![Moving the cursor left stops at the left edge on Genuine VT100 firmware (emulated) (test demo)](../media/56/56a054cdd0296aa28418950e7e32130b02ee84a2f4b5cf8aeebbc9afad067e23.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cub-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/cub-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cub-stops-at-left-margin#demo` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#far-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#just-past-the-edge` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-treat-zero-as-one"></a>

## ✅ A cursor move of zero steps moves one step

DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. Software written for DEC terminals sometimes sends 0, and on a terminal that reads it literally the cursor would not move at all.

**What you should see:** A plus sign marks the middle of a small cross on row 10. The letters U, D, R and L cover the dots directly above, below, right and left of it: each was written after moving the cursor 0 steps from the plus sign. When 0 means no movement, the letters all land on the plus sign itself (only the last, L, stays visible there) and the four dots remain.

![A cursor move of zero steps moves one step on Genuine VT100 firmware (emulated) (test demo)](../media/49/49a617a1e92353b392a98753909a804a74d752c42ce6138e407ac879c2700fc7.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md)

<sub>`dec-vt100/cursor/cursor-moves-treat-zero-as-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cursor-moves-treat-zero-as-one#demo` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuu-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cud-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuf-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cub-zero` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-never-scroll"></a>

## ✅ Moving the cursor never scrolls the screen

Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. Only line feeds and the index commands scroll; full-screen programs depend on this to move around without disturbing what is drawn.

**What you should see:** The title stays on the top row and the line "bottom row: this text must stay on row 24" stays on the bottom row, with the letters T and B covering the dots that mark where the cursor ended after moving 5 rows up from the top and 5 rows down from the bottom. When cursor movement scrolls, the title or the bottom line moves off its row and a blank row appears.

![Moving the cursor never scrolls the screen on Genuine VT100 firmware (emulated) (test demo)](../media/4c/4ccbcbd49e5ac10e171873b56d0cb39c991758c78a07069ec04cb177b63bc4ff.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-never-scroll/README.md)

<sub>`dec-vt100/cursor/cursor-moves-never-scroll` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-bs-stops-at-left-margin"></a>

## ✅ Backspace in the first column stays put

Backspace moves the cursor one place to the left. In the first column there is nowhere to go, so a DEC terminal leaves the cursor where it is instead of jumping to the end of the line above; programs that send extra backspaces to be sure they reached the start of a line depend on it.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was written after five backspaces from column 3, B after three backspaces from column 1. When backspace wraps to the line above, a letter turns up at the end of the row above its dot and the dot stays visible.

![Backspace in the first column stays put on Genuine VT100 firmware (emulated) (test demo)](../media/dd/dd84f8dd65020bbe13e6213359c04948c2c93fd933cb968015958b2f4709dff6.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/bs-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/bs-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/bs-stops-at-left-margin#demo` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#at-column-one` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#several-past-the-edge` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-vt-and-ff-act-as-line-feed"></a>

## ✅ Vertical tab and form feed act as a line feed

Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. A DEC terminal simply moves the cursor down one row for each of them, as for an ordinary line feed, so text meant for a printer still comes out readable on the screen.

**What you should see:** The letters V and F cover the dots on rows 6 and 9, column 20: each was written after one vertical tab or form feed sent from the row above, column 20. The legend stays on screen. When form feed clears the screen, everything above F disappears; when either control jumps elsewhere, its letter lands on another row and its dot stays visible.

![Vertical tab and form feed act as a line feed on Genuine VT100 firmware (emulated) (test demo)](../media/af/af751708b3a88fbb24b0eb5eba0831cc93ed2d9ac9d2a6de2386fcf9c067dd65.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md)

<sub>`dec-vt100/cursor/vt-and-ff-act-as-line-feed` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#vt` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-cursor-position"></a>

## ✅ Saving and restoring the cursor position

A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly.

**What you should see:** The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write "far away". When restoring fails, A appears right after "far away" in the bottom-right corner, or at the top-left corner, and the dot stays visible.

![Saving and restoring the cursor position on Genuine VT100 firmware (emulated) (test demo)](../media/e2/e276f9a67d47c5044ba504e0fa60deeed4babda4d149e8c351c888d8f29e5c25.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-cursor-position/README.md)

<sub>`dec-vt100/cursor/decsc-saves-cursor-position` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-cursor-position#demo` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#restores-position` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#after-writing` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ❌ Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

Screen measurements for test restores-blink <img src="../media/45/45b16624d1707475355b4a31cf94cc2c2f4fe8485971b3717eb56b126d785461.png" alt="VT100 character reference" width="240"> <img src="../media/45/45b16624d1707475355b4a31cf94cc2c2f4fe8485971b3717eb56b126d785461.png" alt="VT100 character reference" width="240"> <img src="../media/ce/ce3cc6757a14da8bee1477c0783891210e98922e9d115e3e44200c0c4df8bca0.png" alt="VT100 character reference" width="240"> <img src="../media/45/45b16624d1707475355b4a31cf94cc2c2f4fe8485971b3717eb56b126d785461.png" alt="VT100 character reference" width="240"> <img src="../media/45/45b16624d1707475355b4a31cf94cc2c2f4fe8485971b3717eb56b126d785461.png" alt="VT100 character reference" width="240"> <img src="../media/ce/ce3cc6757a14da8bee1477c0783891210e98922e9d115e3e44200c0c4df8bca0.png" alt="VT100 character reference" width="240"> <img src="../media/74/74a36dabd6d381b76080eda40f9ce182bdbd12dc4649909ede1392c3d3b39478.png" alt="VT100 cursor blink" width="240"> <img src="../media/74/74a36dabd6d381b76080eda40f9ce182bdbd12dc4649909ede1392c3d3b39478.png" alt="VT100 cursor blink" width="240"> <img src="../media/04/046360cbf51c39eea8ea6f81678e5708b3762a50c13fb876402469a55b1e2b9f.png" alt="VT100 cursor blink" width="240"> <img src="../media/74/74a36dabd6d381b76080eda40f9ce182bdbd12dc4649909ede1392c3d3b39478.png" alt="VT100 cursor blink" width="240"> <img src="../media/74/74a36dabd6d381b76080eda40f9ce182bdbd12dc4649909ede1392c3d3b39478.png" alt="VT100 cursor blink" width="240"> <img src="../media/04/046360cbf51c39eea8ea6f81678e5708b3762a50c13fb876402469a55b1e2b9f.png" alt="VT100 cursor blink" width="240"> <img src="../media/31/3126f626395d90a8fcd21d6db40567469e8ea5503430ccebf823d59bfe7fbdf7.png" alt="VT100 cursor blink" width="240"> <img src="../media/31/3126f626395d90a8fcd21d6db40567469e8ea5503430ccebf823d59bfe7fbdf7.png" alt="VT100 cursor blink" width="240"> <img src="../media/04/046360cbf51c39eea8ea6f81678e5708b3762a50c13fb876402469a55b1e2b9f.png" alt="VT100 cursor blink" width="240"> <img src="../media/31/3126f626395d90a8fcd21d6db40567469e8ea5503430ccebf823d59bfe7fbdf7.png" alt="VT100 cursor blink" width="240"> <img src="../media/31/3126f626395d90a8fcd21d6db40567469e8ea5503430ccebf823d59bfe7fbdf7.png" alt="VT100 cursor blink" width="240"> <img src="../media/04/046360cbf51c39eea8ea6f81678e5708b3762a50c13fb876402469a55b1e2b9f.png" alt="VT100 cursor blink" width="240">

Screen measurements for test restores-plain <img src="../media/27/272d0a20d869efc0309dca90be4ae41c32d8839930e440f4a37bdce116f794a1.png" alt="VT100 character reference" width="240"> <img src="../media/27/272d0a20d869efc0309dca90be4ae41c32d8839930e440f4a37bdce116f794a1.png" alt="VT100 character reference" width="240"> <img src="../media/59/596b83e57bd082864fbcdfe3f9b52d99857ae0f144b73c6a42228fd38d147a63.png" alt="VT100 character reference" width="240"> <img src="../media/27/272d0a20d869efc0309dca90be4ae41c32d8839930e440f4a37bdce116f794a1.png" alt="VT100 character reference" width="240"> <img src="../media/27/272d0a20d869efc0309dca90be4ae41c32d8839930e440f4a37bdce116f794a1.png" alt="VT100 character reference" width="240"> <img src="../media/59/596b83e57bd082864fbcdfe3f9b52d99857ae0f144b73c6a42228fd38d147a63.png" alt="VT100 character reference" width="240"> <img src="../media/73/7368bbbdc46ddfe7a202cbbe6df3f1e60f3627a4337fc9fc51750fbf77dbebbe.png" alt="VT100 cursor blink" width="240"> <img src="../media/73/7368bbbdc46ddfe7a202cbbe6df3f1e60f3627a4337fc9fc51750fbf77dbebbe.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2bbe5d9481b6795453026b54b69dc64cd3e1e392a820e36a31eb2a940bf639af.png" alt="VT100 cursor blink" width="240"> <img src="../media/73/7368bbbdc46ddfe7a202cbbe6df3f1e60f3627a4337fc9fc51750fbf77dbebbe.png" alt="VT100 cursor blink" width="240"> <img src="../media/73/7368bbbdc46ddfe7a202cbbe6df3f1e60f3627a4337fc9fc51750fbf77dbebbe.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2bbe5d9481b6795453026b54b69dc64cd3e1e392a820e36a31eb2a940bf639af.png" alt="VT100 cursor blink" width="240"> <img src="../media/2a/2aa76bb807239223c5a5604aeeea019e1ece777a6730bbdc9be9544e39d95d55.png" alt="VT100 cursor blink" width="240"> <img src="../media/2a/2aa76bb807239223c5a5604aeeea019e1ece777a6730bbdc9be9544e39d95d55.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2bbe5d9481b6795453026b54b69dc64cd3e1e392a820e36a31eb2a940bf639af.png" alt="VT100 cursor blink" width="240"> <img src="../media/2a/2aa76bb807239223c5a5604aeeea019e1ece777a6730bbdc9be9544e39d95d55.png" alt="VT100 cursor blink" width="240"> <img src="../media/2a/2aa76bb807239223c5a5604aeeea019e1ece777a6730bbdc9be9544e39d95d55.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2bbe5d9481b6795453026b54b69dc64cd3e1e392a820e36a31eb2a940bf639af.png" alt="VT100 cursor blink" width="240">

Screen measurements for test restores-reverse <img src="../media/2c/2cfd725844b90e16a7074af74ea6ce748c1e27a89f326c079ff99d4a239e7697.png" alt="VT100 character reference" width="240"> <img src="../media/2c/2cfd725844b90e16a7074af74ea6ce748c1e27a89f326c079ff99d4a239e7697.png" alt="VT100 character reference" width="240"> <img src="../media/68/687106d3f54b46d05eb93c37f5e91f57a634fd98b19f827092cd6a7e3413a796.png" alt="VT100 character reference" width="240"> <img src="../media/2c/2cfd725844b90e16a7074af74ea6ce748c1e27a89f326c079ff99d4a239e7697.png" alt="VT100 character reference" width="240"> <img src="../media/2c/2cfd725844b90e16a7074af74ea6ce748c1e27a89f326c079ff99d4a239e7697.png" alt="VT100 character reference" width="240"> <img src="../media/68/687106d3f54b46d05eb93c37f5e91f57a634fd98b19f827092cd6a7e3413a796.png" alt="VT100 character reference" width="240"> <img src="../media/c0/c09b5cc283bff4a09045542b72830ab575155e0abe35e6c1676da3ebe9430448.png" alt="VT100 cursor blink" width="240"> <img src="../media/c0/c09b5cc283bff4a09045542b72830ab575155e0abe35e6c1676da3ebe9430448.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e441ab75636c9d935fb7253ada92038258911b91f84ca70421a3ef3cc3ef1b7.png" alt="VT100 cursor blink" width="240"> <img src="../media/c0/c09b5cc283bff4a09045542b72830ab575155e0abe35e6c1676da3ebe9430448.png" alt="VT100 cursor blink" width="240"> <img src="../media/c0/c09b5cc283bff4a09045542b72830ab575155e0abe35e6c1676da3ebe9430448.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e441ab75636c9d935fb7253ada92038258911b91f84ca70421a3ef3cc3ef1b7.png" alt="VT100 cursor blink" width="240"> <img src="../media/7a/7a41312961da9519ce472b775964a932db8d71f3b401302194ea3e9de1711b1c.png" alt="VT100 cursor blink" width="240"> <img src="../media/7a/7a41312961da9519ce472b775964a932db8d71f3b401302194ea3e9de1711b1c.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e441ab75636c9d935fb7253ada92038258911b91f84ca70421a3ef3cc3ef1b7.png" alt="VT100 cursor blink" width="240"> <img src="../media/7a/7a41312961da9519ce472b775964a932db8d71f3b401302194ea3e9de1711b1c.png" alt="VT100 cursor blink" width="240"> <img src="../media/7a/7a41312961da9519ce472b775964a932db8d71f3b401302194ea3e9de1711b1c.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e441ab75636c9d935fb7253ada92038258911b91f84ca70421a3ef3cc3ef1b7.png" alt="VT100 cursor blink" width="240">

![Saving and restoring the text style on Genuine VT100 firmware (emulated) (test demo)](../media/2d/2db6ec414bdf1f9dc1e63295dc003d9949223783cbd578fd762b5dfc462b502b.gif)

*No change seen during 4.1 seconds (target region).*

**What went wrong**

- Test *restores-blink*: expected the cell at row 3, column 1 to hold “X”; the cell at row 3, column 1 held “X”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink` ❌, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174936Z-3556`, primary cold run of a paired acquisition, recorded 2026-12-22T17:49:36Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink`: Readback: screen grid attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain`: Readback: screen grid attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse`: Readback: screen grid attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ✅ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test demo)](../media/49/492fbe301f8f36342640b762b90643ecaa1736b93c348f24f52e36aabd9f4009.png)

Screen measurements for test demo <img src="../media/ef/ef4e46c1ee279528455924fbad1aeab30b29db230a9eb3f8d886292ffd37a6fc.png" alt="VT100 character reference" width="240"> <img src="../media/ef/ef4e46c1ee279528455924fbad1aeab30b29db230a9eb3f8d886292ffd37a6fc.png" alt="VT100 character reference" width="240"> <img src="../media/ad/adf9c386147c509c4cc3653095942df108b3f685be57150b2ea0128e43d71f34.png" alt="VT100 character reference" width="240"> <img src="../media/ef/ef4e46c1ee279528455924fbad1aeab30b29db230a9eb3f8d886292ffd37a6fc.png" alt="VT100 character reference" width="240"> <img src="../media/ef/ef4e46c1ee279528455924fbad1aeab30b29db230a9eb3f8d886292ffd37a6fc.png" alt="VT100 character reference" width="240"> <img src="../media/ad/adf9c386147c509c4cc3653095942df108b3f685be57150b2ea0128e43d71f34.png" alt="VT100 character reference" width="240"> <img src="../media/ed/ed7a8cb181673fd131dbb715c425fcc6dc13a8f23e84e1dc7b8dc35083decade.png" alt="VT100 cursor blink" width="240"> <img src="../media/ed/ed7a8cb181673fd131dbb715c425fcc6dc13a8f23e84e1dc7b8dc35083decade.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4759def97b1915e3cff3aa7d1a7477073c4e59823550ef6ec0f81e175f5c4a1.png" alt="VT100 cursor blink" width="240"> <img src="../media/ed/ed7a8cb181673fd131dbb715c425fcc6dc13a8f23e84e1dc7b8dc35083decade.png" alt="VT100 cursor blink" width="240"> <img src="../media/ed/ed7a8cb181673fd131dbb715c425fcc6dc13a8f23e84e1dc7b8dc35083decade.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4759def97b1915e3cff3aa7d1a7477073c4e59823550ef6ec0f81e175f5c4a1.png" alt="VT100 cursor blink" width="240">

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](../media/bc/bc3b7146e12a8f0b982fb93b7e79251fc51670bdd0f928856be520809d4d7225.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](../media/d0/d0bdbb8706e7a3bfaa204be92756ad21c3982fb1fcddc08dc3a1ea35b17d3f58.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](../media/79/79b7ec368b69de97d66519f5c8c7d2acdefe96522c379c1bcea9575b48ce3713.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](../media/02/0255145d0569761d417946dd37d6e34f61fcb8a0078ef272aef8bd05639520ac.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated), enlarged (test restores-line-drawing)](../media/5d/5df63233be5283c32bdf3e9592c26ddc61042b9f7d54dd03a2d63e2e29ae9fd1.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](../media/2e/2edf26bf4308f44b7be9f613c3a4942cd80942ada40d1c6dae4bdb0f0555ba1c.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](../media/bb/bbbcb90d2a6ba551a6e29821f8381cfeba25864f84396482e88c56e8ea537b1d.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](../media/6d/6df3b1d0129d2b290e083fc591959a726560fe51ebb124ea3cc559d105681992.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](../media/43/43115520468947c9145ef0166e43467ad6cd319c28920729dbe239a0cf0a6312.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated), enlarged (test restores-ascii)](../media/6c/6cf7c0a3853e9102634215bcf6aee47a45ab32df19fe5ba7d2513703560aaa57.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test restores-line-drawing: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/bc/bc3b7146e12a8f0b982fb93b7e79251fc51670bdd0f928856be520809d4d7225.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/79/79b7ec368b69de97d66519f5c8c7d2acdefe96522c379c1bcea9575b48ce3713.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test restores-ascii: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/2e/2edf26bf4308f44b7be9f613c3a4942cd80942ada40d1c6dae4bdb0f0555ba1c.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/6d/6df3b1d0129d2b290e083fc591959a726560fe51ebb124ea3cc559d105681992.png" alt="Whole screen with the reference characters added" width="240">.

- Test *restores-line-drawing*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.
- Test *restores-ascii*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#demo` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T110034Z-3685`, primary cold run of a paired acquisition, recorded 2026-12-20T11:00:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 7a2ec35949e23e62e5e6640eac46caef89e15119282535374149415f9fad8d49.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: Readback: glyph comparison
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: Readback: glyph comparison
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ✅ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

Screen measurements for test restores-origin-mode-set <img src="../media/33/335f879976c1cdead65ff0c190f56f2d0fa373321014489540f8e47dad73e94d.png" alt="cursor on a space" width="240"> <img src="../media/33/335f879976c1cdead65ff0c190f56f2d0fa373321014489540f8e47dad73e94d.png" alt="cursor on a space" width="240"> <img src="../media/37/377a7981a821f838913719d43005c311939ca37695e5dd8b2d38dc43b59b8fbe.png" alt="cursor on a space" width="240"> <img src="../media/33/335f879976c1cdead65ff0c190f56f2d0fa373321014489540f8e47dad73e94d.png" alt="cursor on a space" width="240"> <img src="../media/33/335f879976c1cdead65ff0c190f56f2d0fa373321014489540f8e47dad73e94d.png" alt="cursor on a space" width="240"> <img src="../media/37/377a7981a821f838913719d43005c311939ca37695e5dd8b2d38dc43b59b8fbe.png" alt="cursor on a space" width="240"> <img src="../media/07/072905ef7db9599be6dd0a7cc424fc9af0c99abbfcdf98568f8c04a74b7fdb98.png" alt="cursor on A" width="240"> <img src="../media/07/072905ef7db9599be6dd0a7cc424fc9af0c99abbfcdf98568f8c04a74b7fdb98.png" alt="cursor on A" width="240"> <img src="../media/37/377a7981a821f838913719d43005c311939ca37695e5dd8b2d38dc43b59b8fbe.png" alt="cursor on A" width="240"> <img src="../media/07/072905ef7db9599be6dd0a7cc424fc9af0c99abbfcdf98568f8c04a74b7fdb98.png" alt="cursor on A" width="240"> <img src="../media/07/072905ef7db9599be6dd0a7cc424fc9af0c99abbfcdf98568f8c04a74b7fdb98.png" alt="cursor on A" width="240"> <img src="../media/37/377a7981a821f838913719d43005c311939ca37695e5dd8b2d38dc43b59b8fbe.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

![Saving and restoring origin mode on Genuine VT100 firmware (emulated) (test demo)](../media/67/67d349b8ef30ac507289913f6489ef89fd39175b042376a77a42a615ac8d81c8.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#demo` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T014623Z-a962`, primary cold run of a paired acquisition, recorded 2026-12-21T01:46:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-leaves-cursor-in-place"></a>

## ✅ Erasing part of the screen leaves the cursor where it is

A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. The cursor does not move, so the program can carry on writing at the same place.

**What you should see:** The rows above row 8 and the start of row 8 were erased, then the letter B was written: it sits right after the arrow on row 8. Rows 9 to 15 still show their x's. Everything after row 16, column 40 was erased, then A was written: it sits right after the arrow on row 16. When an erase moves the cursor, B or A appears somewhere else, often in a corner.

![Erasing part of the screen leaves the cursor where it is on Genuine VT100 firmware (emulated) (test demo)](../media/7a/7acc035a897f6aca6b85c671b388372a495b7d388f31a8be95350ce299c25658.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-leaves-cursor-in-place#demo` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-default` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-zero` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-one` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-two-leaves-cursor-in-place"></a>

## ✅ Clearing the whole screen does not move the cursor

Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. Some other terminals (the IBM PC's ANSI.SYS, for one) do move it home, so a program that relies on either behaviour can draw in the wrong place.

**What you should see:** The screen was full of x's and was cleared while the cursor was on row 12, column 40; then the letter A was written. A sits right after the arrow on row 12. When clearing moves the cursor home, A appears in the top-left corner (overwriting the title's first letter) and nothing follows the arrow.

![Clearing the whole screen does not move the cursor on Genuine VT100 firmware (emulated) (test demo)](../media/aa/aa0e83569e9e840966ac658d2699cf6619e67f28c4703b1165adf9ffdb26ac5a.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-two-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#mid-screen` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#last-line` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-el-leaves-cursor-in-place"></a>

## ✅ Erasing part of a line leaves the cursor where it is

A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. The cursor stays where it was, so the program can write straight away.

**What you should see:** Rows 6, 8 and 10 were full of x's. On row 6 everything from column 40 on was erased, on row 8 everything up to column 40, and row 10 completely, each time with the cursor on column 40; then A, B and C were written. A follows the remaining x's on row 6; B and C sit right after their arrows on rows 8 and 10. When an erase moves the cursor, the letter appears at the start or end of its row instead.

![Erasing part of a line leaves the cursor where it is on Genuine VT100 firmware (emulated) (test demo)](../media/e1/e1b3dd0ab5d6d973ba11f1430c828092c7d92fcdeb33326fb85991968c379a0e.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/el-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/el-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/el-leaves-cursor-in-place#demo` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-zero` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-one` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-two` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

## ✅ Arrow keys switch their reports

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Arrow keys switch their reports on Genuine VT100 firmware (emulated) (test demo)](../media/a2/a2d0d370c48afe119272d8036a5895d65ec6456e2dd16729823864fd79e5dd00.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

<sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding` · status draft · tests `dec-vt100/keyboard/decckm-selects-cursor-encoding#scored` ✅, `dec-vt100/keyboard/decckm-selects-cursor-encoding#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144128Z-ad99`, single session with resets between cases, recorded 2026-12-19T14:41:28Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpam-selects-application-keypad"></a>

## ✅ The keypad can send application reports

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. They send short escape reports instead of a number and carriage return.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad can send application reports on Genuine VT100 firmware (emulated) (test demo)](../media/9f/9f98f824092dc5e1580eaf61df4f7d2967d2635a1cef2bf4eda6a1874c8d2bd0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/deckpam-selects-application-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpam-selects-application-keypad` · status draft · tests `dec-vt100/keyboard/deckpam-selects-application-keypad#scored` ✅, `dec-vt100/keyboard/deckpam-selects-application-keypad#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144128Z-ad99`, single session with resets between cases, recorded 2026-12-19T14:41:28Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpnm-restores-numeric-keypad"></a>

## ✅ The keypad returns to numbers

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad returns to numbers on Genuine VT100 firmware (emulated) (test demo)](../media/f7/f781e95e486f92eef6bfa82dee186f37879176f2d675d88705f2e52449c9b337.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpnm-restores-numeric-keypad` · status draft · tests `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored` ✅, `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144128Z-ad99`, single session with resets between cases, recorded 2026-12-19T14:41:28Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ✅ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on Genuine VT100 firmware (emulated) (test demo)](../media/44/4474d9d8edbd7c3b348bc1dcc020ac8ef9e781eab86040ee4a63d8c534ffb285.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ✅, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ✅, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144128Z-ad99`, single session with resets between cases, recorded 2026-12-19T14:41:28Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdhl-halves-line-width"></a>

## ✅ Double-height lines hold half as many characters

A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. Each of those rows holds only half as many characters as an ordinary line.

**What you should see:** Rows 5 and 6 together show "BIG" in double-height letters (the top halves on row 5, the bottom halves on row 6), each row ending in half of a big Z at the right edge of the screen. When double height is not supported, "BIG" appears twice in ordinary letters and each Z sits in column 40, the middle of the screen.

![Double-height lines hold half as many characters on Genuine VT100 firmware (emulated) (test demo)](../media/25/251d30c52fffcc6c50bbb0531d85cd394729898a5dcaeb3bdf27889f59d3272b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/lines/decdhl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdhl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdhl-halves-line-width#top-half` ✅, `dec-vt100/lines/decdhl-halves-line-width#bottom-half` ✅, `dec-vt100/lines/decdhl-halves-line-width#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144128Z-ad99`, single session with resets between cases, recorded 2026-12-19T14:41:28Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-erase-restores-single-width"></a>

## ✅ Clearing the screen makes wide lines normal again

When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. A program that clears the screen therefore starts with ordinary lines everywhere and does not inherit a heading's double width.

**What you should see:** Row 5 was a double-width line before the screen was cleared. After the clear, "ordinary again" on row 5 is in normal-width letters and a Z, written after a jump to column 999 on that row, is at the far right of the screen. When the line stays double-width, the text is wide and Z sits where column 40 ends.

![Clearing the screen makes wide lines normal again on Genuine VT100 firmware (emulated) (test demo)](../media/c3/c3103947022d23391cbc26ae0b0c2f17ff2181b4b6b82bc0c202a2a295bcb598.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/lines/erase-restores-single-width/README.md)

<sub>`dec-vt100/lines/erase-restores-single-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/erase-restores-single-width#ed-two` ✅, `dec-vt100/lines/erase-restores-single-width#ed-zero-from-above` ✅, `dec-vt100/lines/erase-restores-single-width#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144128Z-ad99`, single session with resets between cases, recorded 2026-12-19T14:41:28Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ✅ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on Genuine VT100 firmware (emulated) (test demo)](../media/50/508206443fdd153f3bf94804e2fb82c7b8af53b63f55a947b3ec8da3a3799fe9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

This capture changes from run to run, so it cannot be compared with an approved picture.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ✅, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T073953Z-41f1`, primary cold run of a paired acquisition, recorded 2026-12-21T07:39:53Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 155ac2c85ab201e5837bfe26c3e16bae9e880cd66617f5939a5922195ac7eeeb.
- Picture check for snapshot default: visual-unconfirmed (Independent cold-start captures differ).

</details>

<a id="dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

## ✅ Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**What you should see:** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

*No screenshot was captured for this behaviour in this run.*

![Switching the line width clears the screen on Genuine VT100 firmware (emulated) (test demo)](../media/8f/8f1bf9f326c47e21e75846591e9451b6927ffd5387f3331b83c6368ee8a71703.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T073953Z-41f1`, primary cold run of a paired acquisition, recorded 2026-12-21T07:39:53Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 155ac2c85ab201e5837bfe26c3e16bae9e880cd66617f5939a5922195ac7eeeb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-lnm-applies-to-vt-and-ff"></a>

## ✅ New-line mode also applies to vertical tab and form feed

On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. The terminal treats vertical tab and form feed as line feeds, so in this mode they too go to the start of the next line.

**What you should see:** The letters V and F cover the dots at the start of rows 6 and 9: each was written after one vertical tab or form feed sent from column 30 of the row above, with new-line mode on. When new-line mode does not apply to them, the letters land in column 30 of those rows and the dots stay visible.

![New-line mode also applies to vertical tab and form feed on Genuine VT100 firmware (emulated) (test demo)](../media/09/0955d8f80e52307bcfb961c9222cb9dbaf0f1fdbda1250f1e6fe68374a7e660d.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md)

<sub>`dec-vt100/modes/lnm-applies-to-vt-and-ff` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/lnm-applies-to-vt-and-ff#demo` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#vt` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#ff` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decscnm-is-a-mode"></a>

## ❔ Switching the whole screen to dark-on-light

A DEC terminal can turn its whole screen to dark letters on a light background and back. Programs use it as a visual bell, flashing the screen instead of beeping. This checks that the terminal keeps track of the setting; how the screen actually looks is checked from the pictures.

**What you should see:** The whole screen is light with dark letters, and the text says so. When the screen stays dark with light letters, the setting was ignored.

![Switching the whole screen to dark-on-light on Genuine VT100 firmware (emulated) (test demo)](../media/0f/0f07e712520e085006fbcc8b7c20b4d9fc4186be8def79a51e20088a37843097.png)

**Why this could not be scored**

- Test *set*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *reset*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/decscnm-is-a-mode/README.md)

<sub>`dec-vt100/modes/decscnm-is-a-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/decscnm-is-a-mode#set` ❔, `dec-vt100/modes/decscnm-is-a-mode#reset` ❔, `dec-vt100/modes/decscnm-is-a-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T152847Z-3636`, single session with resets between cases, recorded 2026-12-19T15:28:47Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt100/modes/decscnm-is-a-mode#set`: DECRQM not answered
- Note from test `dec-vt100/modes/decscnm-is-a-mode#reset`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decanm-reset-enters-vt52-mode"></a>

## ✅ Switching to the older VT52 command set

A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. After the switch, a VT52 command such as "cursor up" is obeyed; switching back restores the normal commands.

**What you should see:** The letter A covers the dot on row 8, column 20. It was written after the switch to VT52 commands, two VT52 "cursor up" commands from row 10, and the switch back. When the switch is ignored, the VT52 commands do nothing and A lands on row 10, under the dot; stray characters may also appear there.

![Switching to the older VT52 command set on Genuine VT100 firmware (emulated) (test demo)](../media/30/30138edc3818e5fc9e253e43f7b1b4da49143733cc5ad77ea9ef7ed33d3f1e2e.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/decanm-reset-enters-vt52-mode/README.md)

<sub>`dec-vt100/modes/decanm-reset-enters-vt52-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo` ✅, `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T014623Z-a962`, primary cold run of a paired acquisition, recorded 2026-12-21T01:46:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo`: reprobed after DECSCL: level 1
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decscnm-reverses-screen"></a>

## ✅ Reversing the screen colours

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**What you should see:** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Reversing the screen colours on Genuine VT100 firmware (emulated) (test demo)](../media/ad/ad5f1f92d26991eae9a1fedfd73b2f1f7bb65154be5948c2292d22902eaba73f.png)

![Reversing the screen colours on Genuine VT100 firmware (emulated) (test scored)](../media/ad/ad5f1f92d26991eae9a1fedfd73b2f1f7bb65154be5948c2292d22902eaba73f.png)

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. The entire background took the configured text colour. The title and NORMAL COLOURS are black. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.

[Compare with the original](../../library/dec-vt100/rendering/decscnm-reverses-screen/README.md)

<sub>`dec-vt100/rendering/decscnm-reverses-screen` · status draft · tests `dec-vt100/rendering/decscnm-reverses-screen#demo` ✅, `dec-vt100/rendering/decscnm-reverses-screen#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T095045Z-feaf`, primary cold run of a paired acquisition, recorded 2026-12-23T09:50:45Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Note from test `dec-vt100/rendering/decscnm-reverses-screen#demo`: The entire background took the configured text colour. The title and NORMAL COLOURS are black. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Note from test `dec-vt100/rendering/decscnm-reverses-screen#scored`: The entire background took the configured text colour. The title and NORMAL COLOURS are black. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ✅ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

Screen measurements for test glyph <img src="../media/38/384082dfb41ab97e892deee07d5e442811be847508d03b9acb1e71c1f40b2956.png" alt="letter size before the control" width="240"> <img src="../media/8b/8bad097c67c99af4f3d370d4ccb9d6bb67432ca8198a0fd17ac5e6b97cd17b3e.png" alt="the same rows with fresh normal letters below them" width="240">

![A line of wider letters on Genuine VT100 firmware (emulated) (test demo)](../media/38/384082dfb41ab97e892deee07d5e442811be847508d03b9acb1e71c1f40b2956.png)

![A line of wider letters on Genuine VT100 firmware (emulated) (test scored)](../media/38/384082dfb41ab97e892deee07d5e442811be847508d03b9acb1e71c1f40b2956.png)

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Row 8 repeats every pixel column of the letters on row 6 twice, with the same height. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ✅, `dec-vt100/rendering/decdwl-doubles-glyph-width#demo` ✅, `dec-vt100/rendering/decdwl-doubles-glyph-width#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T095045Z-feaf`, primary cold run of a paired acquisition, recorded 2026-12-23T09:50:45Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: Row 8 repeats every pixel column of the letters on row 6 twice, with the same height. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#demo`: Row 8 repeats every pixel column of the letters on row 6 twice, with the same height. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#scored`: Row 8 repeats every pixel column of the letters on row 6 twice, with the same height. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ✅ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

Screen measurements for test glyph <img src="../media/29/295435f401fbb4867b1b4e47b434092ba2a4bd4d5e9a31d8604f012ca65be9a8.png" alt="letter size before the control" width="240"> <img src="../media/e8/e873526e4e757110c1a78a4bb402f47fbe85270af46827c3ac7de23d9d43f40e.png" alt="the same rows with fresh normal letters below them" width="240">

![Two rows make one tall line on Genuine VT100 firmware (emulated) (test demo)](../media/29/295435f401fbb4867b1b4e47b434092ba2a4bd4d5e9a31d8604f012ca65be9a8.png)

![Two rows make one tall line on Genuine VT100 firmware (emulated) (test scored)](../media/29/295435f401fbb4867b1b4e47b434092ba2a4bd4d5e9a31d8604f012ca65be9a8.png)

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Together rows 8 and 9 repeat every pixel of the letters on row 6 twice across and twice down. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ✅, `dec-vt100/rendering/decdhl-draws-two-halves#demo` ✅, `dec-vt100/rendering/decdhl-draws-two-halves#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T095045Z-feaf`, primary cold run of a paired acquisition, recorded 2026-12-23T09:50:45Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: Together rows 8 and 9 repeat every pixel of the letters on row 6 twice across and twice down. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#demo`: Together rows 8 and 9 repeat every pixel of the letters on row 6 twice across and twice down. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#scored`: Together rows 8 and 9 repeat every pixel of the letters on row 6 twice across and twice down. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ✅ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

Screen measurements for test glyph <img src="../media/6e/6e3e1e7a7daa059a12b305b2ddbc01b999c0a253d810559156b9d74d55352088.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/e8/e8be4f4c2be3870f2f4e04b76fd979f41f2e2def2bf50a634b8ba99c22adafcf.png" alt="letter size before the control" width="240"> <img src="../media/f6/f6c10ac24948a432bd6ca59b523452ed1c8b420041ed3b71b74bbc962af5a4a8.png" alt="the same rows with fresh normal letters below them" width="240">

![A wide line drawn at normal width again on Genuine VT100 firmware (emulated) (test demo)](../media/d1/d122245f5d5aac13387e1cc0406856e5a7b3020ac65841b4b885ab81d5f73b81.png)

Screen measurements for test demo <img src="../media/87/87ff300e3a220908724b6417309b7b48d42e35b1cde2287f0a5466af12874cb7.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/89/89327a2db3c909fa906824980f02541895d5cd1d491d6ef0b1630beae8fa34ae.png" alt="the same rows with fresh normal letters below them" width="240">

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ✅, `dec-vt100/rendering/decswl-draws-single-width-again#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T095045Z-feaf`, primary cold run of a paired acquisition, recorded 2026-12-23T09:50:45Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#demo`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ✅ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

Screen measurements for test ed-two <img src="../media/d7/d787b547fd66b4341c37d56556af9af537615ebf8e7fb83d62c7a3029e5b4c7a.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/e8/e8be4f4c2be3870f2f4e04b76fd979f41f2e2def2bf50a634b8ba99c22adafcf.png" alt="letter size before the control" width="240"> <img src="../media/f6/f6c10ac24948a432bd6ca59b523452ed1c8b420041ed3b71b74bbc962af5a4a8.png" alt="the same rows with fresh normal letters below them" width="240">

Screen measurements for test ed-zero-from-above <img src="../media/d7/d787b547fd66b4341c37d56556af9af537615ebf8e7fb83d62c7a3029e5b4c7a.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/e8/e8be4f4c2be3870f2f4e04b76fd979f41f2e2def2bf50a634b8ba99c22adafcf.png" alt="letter size before the control" width="240"> <img src="../media/f6/f6c10ac24948a432bd6ca59b523452ed1c8b420041ed3b71b74bbc962af5a4a8.png" alt="the same rows with fresh normal letters below them" width="240">

![An erased wide line drawn at normal width again on Genuine VT100 firmware (emulated) (test demo)](../media/55/55d7ecd5de5a1c0f1c8885c265e3a6beb033a776fd787bcc381f673919dd3a20.png)

Screen measurements for test demo <img src="../media/d7/d787b547fd66b4341c37d56556af9af537615ebf8e7fb83d62c7a3029e5b4c7a.png" alt="double-width line before restoring normal width" width="240"> <img src="../media/40/40c2ddacfe582ea84cb8cb879991423f3632b7d55f0016314c018b882f88da52.png" alt="the same rows with fresh normal letters below them" width="240">

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ✅, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ✅, `dec-vt100/rendering/erase-draws-single-width-again#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T095045Z-feaf`, primary cold run of a paired acquisition, recorded 2026-12-23T09:50:45Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#demo`: Row 5 started with double-width letters. After the change, BIG and the Z at column 30 both match the normal font pixel for pixel. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Genuine VT100 firmware (emulated) (test demo)](../media/b1/b1f6ad233404e80b24a5d8fb864d00221752798b7bb65e2be94b0d5040d599d1.png)

Screen measurements for test home-of-region <img src="../media/69/691febcddd902256d50422e8666f7eecdb0e6f0b50c2f88560f57ff774ae3cd8.png" alt="cursor on a space" width="240"> <img src="../media/69/691febcddd902256d50422e8666f7eecdb0e6f0b50c2f88560f57ff774ae3cd8.png" alt="cursor on a space" width="240"> <img src="../media/39/39a22ef47a748591bbee8fc056d7ef04c64aa7d4b157235711c7c312acdded81.png" alt="cursor on a space" width="240"> <img src="../media/69/691febcddd902256d50422e8666f7eecdb0e6f0b50c2f88560f57ff774ae3cd8.png" alt="cursor on a space" width="240"> <img src="../media/69/691febcddd902256d50422e8666f7eecdb0e6f0b50c2f88560f57ff774ae3cd8.png" alt="cursor on a space" width="240"> <img src="../media/39/39a22ef47a748591bbee8fc056d7ef04c64aa7d4b157235711c7c312acdded81.png" alt="cursor on a space" width="240"> <img src="../media/c7/c798012c577ef2fa00de8e9e884ebf27475dae216c8e87c2cd83e0f8f256458f.png" alt="cursor on A" width="240"> <img src="../media/c7/c798012c577ef2fa00de8e9e884ebf27475dae216c8e87c2cd83e0f8f256458f.png" alt="cursor on A" width="240"> <img src="../media/39/39a22ef47a748591bbee8fc056d7ef04c64aa7d4b157235711c7c312acdded81.png" alt="cursor on A" width="240"> <img src="../media/c7/c798012c577ef2fa00de8e9e884ebf27475dae216c8e87c2cd83e0f8f256458f.png" alt="cursor on A" width="240"> <img src="../media/c7/c798012c577ef2fa00de8e9e884ebf27475dae216c8e87c2cd83e0f8f256458f.png" alt="cursor on A" width="240"> <img src="../media/39/39a22ef47a748591bbee8fc056d7ef04c64aa7d4b157235711c7c312acdded81.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/84/84bd2393e7e2f1cc8339da2bbf5d3f607c5268e6781e9c194d79d7c747be8260.png" alt="cursor on a space" width="240"> <img src="../media/84/84bd2393e7e2f1cc8339da2bbf5d3f607c5268e6781e9c194d79d7c747be8260.png" alt="cursor on a space" width="240"> <img src="../media/73/73e2685c38021ef898d1ed9318e5b67fc5cf07a170f9c4084aed7fa36916886a.png" alt="cursor on a space" width="240"> <img src="../media/84/84bd2393e7e2f1cc8339da2bbf5d3f607c5268e6781e9c194d79d7c747be8260.png" alt="cursor on a space" width="240"> <img src="../media/84/84bd2393e7e2f1cc8339da2bbf5d3f607c5268e6781e9c194d79d7c747be8260.png" alt="cursor on a space" width="240"> <img src="../media/73/73e2685c38021ef898d1ed9318e5b67fc5cf07a170f9c4084aed7fa36916886a.png" alt="cursor on a space" width="240"> <img src="../media/2c/2c27c5f7d1af1b87b1b4314577f4251c5e3af090442ac38f0127acffafc5a4f5.png" alt="cursor on A" width="240"> <img src="../media/2c/2c27c5f7d1af1b87b1b4314577f4251c5e3af090442ac38f0127acffafc5a4f5.png" alt="cursor on A" width="240"> <img src="../media/73/73e2685c38021ef898d1ed9318e5b67fc5cf07a170f9c4084aed7fa36916886a.png" alt="cursor on A" width="240"> <img src="../media/2c/2c27c5f7d1af1b87b1b4314577f4251c5e3af090442ac38f0127acffafc5a4f5.png" alt="cursor on A" width="240"> <img src="../media/2c/2c27c5f7d1af1b87b1b4314577f4251c5e3af090442ac38f0127acffafc5a4f5.png" alt="cursor on A" width="240"> <img src="../media/73/73e2685c38021ef898d1ed9318e5b67fc5cf07a170f9c4084aed7fa36916886a.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/5d/5df43fc56f8395ea26fc68ef81e66d62a67962e53fa09ab15c020ac31d8b1123.png" alt="cursor on a space" width="240"> <img src="../media/5d/5df43fc56f8395ea26fc68ef81e66d62a67962e53fa09ab15c020ac31d8b1123.png" alt="cursor on a space" width="240"> <img src="../media/2b/2befa9eea8b0bff8db20e81037fcd0bd2e25fdc0d9eea0aa5301c8b9103bae2c.png" alt="cursor on a space" width="240"> <img src="../media/5d/5df43fc56f8395ea26fc68ef81e66d62a67962e53fa09ab15c020ac31d8b1123.png" alt="cursor on a space" width="240"> <img src="../media/5d/5df43fc56f8395ea26fc68ef81e66d62a67962e53fa09ab15c020ac31d8b1123.png" alt="cursor on a space" width="240"> <img src="../media/2b/2befa9eea8b0bff8db20e81037fcd0bd2e25fdc0d9eea0aa5301c8b9103bae2c.png" alt="cursor on a space" width="240"> <img src="../media/a1/a1cdd17231c637d403aae32de057e873e07a933595e09ed91bd894c302d0a2cd.png" alt="cursor on A" width="240"> <img src="../media/a1/a1cdd17231c637d403aae32de057e873e07a933595e09ed91bd894c302d0a2cd.png" alt="cursor on A" width="240"> <img src="../media/2b/2befa9eea8b0bff8db20e81037fcd0bd2e25fdc0d9eea0aa5301c8b9103bae2c.png" alt="cursor on A" width="240"> <img src="../media/a1/a1cdd17231c637d403aae32de057e873e07a933595e09ed91bd894c302d0a2cd.png" alt="cursor on A" width="240"> <img src="../media/a1/a1cdd17231c637d403aae32de057e873e07a933595e09ed91bd894c302d0a2cd.png" alt="cursor on A" width="240"> <img src="../media/2b/2befa9eea8b0bff8db20e81037fcd0bd2e25fdc0d9eea0aa5301c8b9103bae2c.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/a8/a84f7d286a0aff0e1717684abea1ec18ec5a54725fd4055dc5263651ef0dd7d5.png" alt="cursor on a space" width="240"> <img src="../media/a8/a84f7d286a0aff0e1717684abea1ec18ec5a54725fd4055dc5263651ef0dd7d5.png" alt="cursor on a space" width="240"> <img src="../media/84/84113709bc527d8d61bcd4091597773fcb4ae0165d727ab29b80903795bf6235.png" alt="cursor on a space" width="240"> <img src="../media/a8/a84f7d286a0aff0e1717684abea1ec18ec5a54725fd4055dc5263651ef0dd7d5.png" alt="cursor on a space" width="240"> <img src="../media/a8/a84f7d286a0aff0e1717684abea1ec18ec5a54725fd4055dc5263651ef0dd7d5.png" alt="cursor on a space" width="240"> <img src="../media/84/84113709bc527d8d61bcd4091597773fcb4ae0165d727ab29b80903795bf6235.png" alt="cursor on a space" width="240"> <img src="../media/88/886345df25dc48edb8de5431b6f4ce3ffac753fed439f8a045aed5a1a96ae729.png" alt="cursor on A" width="240"> <img src="../media/88/886345df25dc48edb8de5431b6f4ce3ffac753fed439f8a045aed5a1a96ae729.png" alt="cursor on A" width="240"> <img src="../media/84/84113709bc527d8d61bcd4091597773fcb4ae0165d727ab29b80903795bf6235.png" alt="cursor on A" width="240"> <img src="../media/88/886345df25dc48edb8de5431b6f4ce3ffac753fed439f8a045aed5a1a96ae729.png" alt="cursor on A" width="240"> <img src="../media/88/886345df25dc48edb8de5431b6f4ce3ffac753fed439f8a045aed5a1a96ae729.png" alt="cursor on A" width="240"> <img src="../media/84/84113709bc527d8d61bcd4091597773fcb4ae0165d727ab29b80903795bf6235.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="after reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T094745Z-1115`, primary cold run of a paired acquisition, recorded 2026-12-21T09:47:45Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 845470c5bb2d44dd6a4cd315a0b0ac0fda59746085b27bae03230ea3666a4b62.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ✅ Identifying as a VT100

Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 1 ; 0 c (a VT100 without options) or ESC \[ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them).

![Identifying as a VT100 on Genuine VT100 firmware (emulated) (test demo)](../media/61/6145d966098b110afd46f2ecce2a64c9142ef780de756c2610ce832d5dcf73dd.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status verified · tests `dec-vt100/reports/da1-vt100-parameters#da1` ✅, `dec-vt100/reports/da1-vt100-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, primary cold run of a paired acquisition, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-decreqtparm-reply-shape"></a>

## ✅ Asking the terminal for its line settings

A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. Old communication programs used it; the answer's first number says whether the terminal may also send the report on its own.

**What you should see:** The terminal was asked for its line settings twice. Each "Terminal answered:" line shows ESC \[ followed by seven numbers separated by ; and a final x: the first answer starts with 2 and the second with 3, and both have 1 in the sixth place. "(no answer)" or a different shape means the request is not supported.

![Asking the terminal for its line settings on Genuine VT100 firmware (emulated) (test demo)](../media/65/65e9ce2e3f64bdfb5d3c0ae6579e64c437e72ca7433427cb42b2f657850a7556.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/decreqtparm-reply-shape/README.md)

<sub>`dec-vt100/reports/decreqtparm-reply-shape` · status verified · tests `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed` ✅, `dec-vt100/reports/decreqtparm-reply-shape#no-parameter` ✅, `dec-vt100/reports/decreqtparm-reply-shape#on-request-only` ✅, `dec-vt100/reports/decreqtparm-reply-shape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, primary cold run of a paired acquisition, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-reply-timing"></a>

## ❔ How long a full reset keeps the terminal from answering

A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. This check measures that pause. It resets the terminal, asks for the cursor position on a fixed timetable, notes when the first answer comes back and counts every answer. It then waits for a quiet line before reading the screen state once. The same timetable without the reset is the comparison. This is a measurement for the test suite's own use, not a conformance check.

**What you should see:** The top rows explain the check: rows 5 to 10 were a scrolling region with origin mode on, then the terminal was fully reset and left alone for ten seconds before it was asked three times where its cursor was. Row 15 is empty: a line written there before the reset was erased by it. The bottom row starts with the letter A, written after a jump to row 99, and after a gap reads "&lt;- A belongs here". If an answer is missing or the jump does not reach the bottom row, the check stops before the picture is taken and reports why, including how long the terminal stayed silent.

![How long a full reset keeps the terminal from answering on Genuine VT100 firmware (emulated) (test demo)](../media/09/09e1dd71d1a3fe4bd69e00b0143e915df756e5a3bce8f3099dd203bc7bd83da1.png)

**Why this could not be scored**

- Test *immediate*: After reset, 11 of 12 cursor position requests received replies within 12500 ms. The timing check needs all 12 replies.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reset/ris-reply-timing/README.md)

<sub>`dec-vt100/reset/ris-reply-timing` · status draft · tests `dec-vt100/reset/ris-reply-timing#immediate-control` ✅, `dec-vt100/reset/ris-reply-timing#immediate` ❔, `dec-vt100/reset/ris-reply-timing#delayed-control` ✅, `dec-vt100/reset/ris-reply-timing#delayed` ✅, `dec-vt100/reset/ris-reply-timing#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T015107Z-1f53`, single cold capture, recorded 2026-12-20T01:51:07Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `dec-vt100/reset/ris-reply-timing#immediate`: 11 of 12 CPR replies within 12500 ms after RIS; first reply at 1018 ms; silent for 3497 ms before the end of the quiet boundary
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-resets-margins-and-origin-mode"></a>

## ✅ A full reset removes the scrolling region

The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. Settings the user chose in the terminal's setup screen (such as automatic wrapping and tab stops) come back from that setup, so they are not checked here.

**What you should see:** The screen was reset with a scrolling region (rows 5 to 10) and origin mode on; afterwards this explanation was drawn and the letter A written after a jump to row 99. A covers the dot at the start of the bottom row. When the region or origin mode survives the reset, A lands on row 10 or is mixed into the explanation, and the dot stays visible.

Screen measurements for test margins-and-origin <img src="../media/ff/ff2f24d9aa6560ab7e356e3bfa851491e749a51272207c02ac72282f0a33ad10.png" alt="cursor on a space" width="240"> <img src="../media/ff/ff2f24d9aa6560ab7e356e3bfa851491e749a51272207c02ac72282f0a33ad10.png" alt="cursor on a space" width="240"> <img src="../media/c1/c1343f4cef81c62aa56a5762cdac32d5b0cfc58496671d7a15998a6ad2804947.png" alt="cursor on a space" width="240"> <img src="../media/ff/ff2f24d9aa6560ab7e356e3bfa851491e749a51272207c02ac72282f0a33ad10.png" alt="cursor on a space" width="240"> <img src="../media/ff/ff2f24d9aa6560ab7e356e3bfa851491e749a51272207c02ac72282f0a33ad10.png" alt="cursor on a space" width="240"> <img src="../media/c1/c1343f4cef81c62aa56a5762cdac32d5b0cfc58496671d7a15998a6ad2804947.png" alt="cursor on a space" width="240"> <img src="../media/a6/a6b12f7b794078e7952fd2fca408542f3cfbe4c7e4f50b5b577723af6ae71a9c.png" alt="cursor on A" width="240"> <img src="../media/a6/a6b12f7b794078e7952fd2fca408542f3cfbe4c7e4f50b5b577723af6ae71a9c.png" alt="cursor on A" width="240"> <img src="../media/c1/c1343f4cef81c62aa56a5762cdac32d5b0cfc58496671d7a15998a6ad2804947.png" alt="cursor on A" width="240"> <img src="../media/a6/a6b12f7b794078e7952fd2fca408542f3cfbe4c7e4f50b5b577723af6ae71a9c.png" alt="cursor on A" width="240"> <img src="../media/a6/a6b12f7b794078e7952fd2fca408542f3cfbe4c7e4f50b5b577723af6ae71a9c.png" alt="cursor on A" width="240"> <img src="../media/c1/c1343f4cef81c62aa56a5762cdac32d5b0cfc58496671d7a15998a6ad2804947.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/d2/d2fcc7350ad5a8f6d5f07520d70ce4747fbd6b51412ab99a92e2662cc86671ff.png" alt="before reading the screen" width="240"> <img src="../media/d2/d2fcc7350ad5a8f6d5f07520d70ce4747fbd6b51412ab99a92e2662cc86671ff.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/d2/d2fcc7350ad5a8f6d5f07520d70ce4747fbd6b51412ab99a92e2662cc86671ff.png" alt="before reading the screen" width="240"> <img src="../media/d2/d2fcc7350ad5a8f6d5f07520d70ce4747fbd6b51412ab99a92e2662cc86671ff.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/d2/d2fcc7350ad5a8f6d5f07520d70ce4747fbd6b51412ab99a92e2662cc86671ff.png" alt="after reading the screen" width="240"> <img src="../media/d2/d2fcc7350ad5a8f6d5f07520d70ce4747fbd6b51412ab99a92e2662cc86671ff.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/d2/d2fcc7350ad5a8f6d5f07520d70ce4747fbd6b51412ab99a92e2662cc86671ff.png" alt="after reading the screen" width="240"> <img src="../media/d2/d2fcc7350ad5a8f6d5f07520d70ce4747fbd6b51412ab99a92e2662cc86671ff.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

*No screenshot was captured for this behaviour in this run.*

![A full reset removes the scrolling region on Genuine VT100 firmware (emulated) (test demo)](../media/24/2445db0fe8640d7bf943b94224d527022410ce35addb5ab7c512135f9555c511.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/ris-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T014623Z-a962`, primary cold run of a paired acquisition, recorded 2026-12-21T01:46:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-fills-screen-with-e"></a>

## ✅ The screen-alignment test pattern

DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. Terminal test suites use the same command to fill the screen quickly, so emulators are expected to support it.

**What you should see:** The whole screen is filled with the letter E, except for a box in the middle holding this explanation. A star sits in the top-left corner: it was written right after the pattern was drawn, so the cursor was at home. When the pattern is not supported, the screen is empty around the box; when the cursor stays where it was, the star is elsewhere.

![The screen-alignment test pattern on Genuine VT100 firmware (emulated) (test demo)](../media/fd/fdfea9f89378a4bdaa67d39746bf60b430aca4eeeae255f20348cd69b26fbe71.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/decaln-fills-screen-with-e/README.md)

<sub>`dec-vt100/reset/decaln-fills-screen-with-e` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/decaln-fills-screen-with-e#fills` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#demo` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#homes` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-resets-margins-and-origin-mode"></a>

## ✅ The test pattern also removes the scrolling region

Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. Test programs use the pattern as a quick way to start from a known screen, so the cursor rules afterwards must be the ordinary ones.

**What you should see:** The screen is full of E's except a box in the middle holding this explanation. The bottom-left corner shows the letter A instead of an E: before the pattern, rows 5 to 10 were a scrolling region with origin mode on, and A was written after a jump to row 99 once the pattern had been drawn. When the region or origin mode survives, A replaces an E at the start of row 10 instead and the bottom-left corner shows E.

![The test pattern also removes the scrolling region on Genuine VT100 firmware (emulated) (test demo)](../media/60/6001c08e3a874396bc792853bd6bb66833be6642c761f44862c4efd02a6f3f09.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/decaln-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reset/decaln-resets-margins-and-origin-mode#demo` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#origin-mode-reset` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#margins-removed` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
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

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ✅ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Setting a scrolling region with origin mode on sends the cursor to the top of the region on Genuine VT100 firmware (emulated) (test demo)](../media/65/65d69a5f30c737caa4747bb1d8204496803ccd8e211fabf65ae1ca4c89283d11.png)

Screen measurements for test origin-mode-set <img src="../media/df/df631d3832dd1701e79c873938b3731e97a99eeed975c68a02dd4b9e6df037b2.png" alt="cursor on a space" width="240"> <img src="../media/df/df631d3832dd1701e79c873938b3731e97a99eeed975c68a02dd4b9e6df037b2.png" alt="cursor on a space" width="240"> <img src="../media/db/dbda17761aef415d0b117f9ede49fccfde060168ee167ed8882de71ffe93e29a.png" alt="cursor on a space" width="240"> <img src="../media/df/df631d3832dd1701e79c873938b3731e97a99eeed975c68a02dd4b9e6df037b2.png" alt="cursor on a space" width="240"> <img src="../media/df/df631d3832dd1701e79c873938b3731e97a99eeed975c68a02dd4b9e6df037b2.png" alt="cursor on a space" width="240"> <img src="../media/db/dbda17761aef415d0b117f9ede49fccfde060168ee167ed8882de71ffe93e29a.png" alt="cursor on a space" width="240"> <img src="../media/2f/2ffb33ba9e3406b7b41c4a4fcdfb0d571e4a32f61d109010396c7cb8fc586279.png" alt="cursor on A" width="240"> <img src="../media/2f/2ffb33ba9e3406b7b41c4a4fcdfb0d571e4a32f61d109010396c7cb8fc586279.png" alt="cursor on A" width="240"> <img src="../media/db/dbda17761aef415d0b117f9ede49fccfde060168ee167ed8882de71ffe93e29a.png" alt="cursor on A" width="240"> <img src="../media/2f/2ffb33ba9e3406b7b41c4a4fcdfb0d571e4a32f61d109010396c7cb8fc586279.png" alt="cursor on A" width="240"> <img src="../media/2f/2ffb33ba9e3406b7b41c4a4fcdfb0d571e4a32f61d109010396c7cb8fc586279.png" alt="cursor on A" width="240"> <img src="../media/db/dbda17761aef415d0b117f9ede49fccfde060168ee167ed8882de71ffe93e29a.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ✅, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T094745Z-1115`, primary cold run of a paired acquisition, recorded 2026-12-21T09:47:45Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 845470c5bb2d44dd6a4cd315a0b0ac0fda59746085b27bae03230ea3666a4b62.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

## ✅ A scrolling region must be at least two rows

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

![A scrolling region must be at least two rows on Genuine VT100 firmware (emulated) (test demo)](../media/4b/4b4b82053f18941bde6ea5b23099ffecce4e74adf5cb9e6ecd03afed87ab0a05.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

<sub>`dec-vt100/scroll/decstbm-rejects-single-line-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-rejects-single-line-region#demo` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#one-line` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#bottom-above-top` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-defaults-to-full-screen"></a>

## ✅ Leaving out the region's limits means the whole screen

When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. Sending it with no numbers at all is how programs switch the region off again before they exit.

**What you should see:** The letters A and B cover the dots on the bottom row and C covers the dot on row 10. Each was written after moving the cursor down 99 rows: after a region was cleared with no limits (A), after a region with only a top row, 5 (B), and after a region with only a bottom row, 10 (C). When a missing limit is not taken as the edge of the screen, a letter stops on an earlier row and its dot stays visible.

![Leaving out the region's limits means the whole screen on Genuine VT100 firmware (emulated) (test demo)](../media/22/2206ee981455d8fb3b364d8432f9a832883d912fcaa92728bae22510862ad9ec.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md)

<sub>`dec-vt100/scroll/decstbm-defaults-to-full-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-defaults-to-full-screen#demo` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#no-parameters` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#top-only` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#bottom-only` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-moves-down-one-line"></a>

## ✅ Index: moving down one row

With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. Later DEC terminals keep that column even with the setting on, but the VT100 is documented as an exception, so this check uses the setting off.

**What you should see:** The letters A and B cover the dots on rows 6 and 10, column 20: A was written after one index from row 5, B after two from row 8. When index does not move the cursor, the letters land on rows 5 and 8; when it also returns to the first column, they land at the start of the row.

![Index: moving down one row on Genuine VT100 firmware (emulated) (test demo)](../media/77/778b46e490aecf2474abc216a3b2c2a5df3111bc8f9b7944cee8c7d1b739ed0e.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-moves-down-one-line/README.md)

<sub>`dec-vt100/scroll/ind-moves-down-one-line` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-moves-down-one-line#demo` ✅, `dec-vt100/scroll/ind-moves-down-one-line#one-step` ✅, `dec-vt100/scroll/ind-moves-down-one-line#two-steps` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-stays-on-bottom-margin"></a>

## ✅ Moving down at the bottom of the region keeps the cursor there

When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. This is how a terminal keeps showing new output at the bottom of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region, ending with 3 on row 10, the region's last row: each digit was written after an index at the bottom row, so the earlier ones moved up with the scroll. Nothing is below the lower bar. When the cursor leaves the region, the digits land below the lower bar.

![Moving down at the bottom of the region keeps the cursor there on Genuine VT100 firmware (emulated) (test demo)](../media/04/044f236c1d2b4dc9f4c4e5df21998109e9d4d65dfa10e57d5e96d45180e7ee89.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-stays-on-bottom-margin/README.md)

<sub>`dec-vt100/scroll/ind-stays-on-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-stays-on-bottom-margin#demo` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#ind` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#nel` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#lf` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#screen-bottom` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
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

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-stays-on-top-margin"></a>

## ✅ Moving up at the top of the region keeps the cursor there

Reverse index moves the cursor up one row. When the cursor is already on the first row of the scrolling region, the region's text scrolls down instead and the cursor stays on that first row, which is how programs insert a line at the top of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region going up to 3 on row 5, the region's first row: each was written after a reverse index on that row, so the earlier ones moved down with the scroll. Nothing is above the upper bar. When the cursor leaves the region, the digits land above the upper bar.

![Moving up at the top of the region keeps the cursor there on Genuine VT100 firmware (emulated) (test demo)](../media/94/94cbff25aa19d7e83fc8c1377359692379738acd89f1cb57d7aaa101df4904eb.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ri-stays-on-top-margin/README.md)

<sub>`dec-vt100/scroll/ri-stays-on-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ri-stays-on-top-margin#demo` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#at-top-margin` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#screen-top` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153437Z-9389`, single session with resets between cases, recorded 2026-12-19T15:34:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-scrolls-only-the-region"></a>

## ✅ Scrolling down moves only the rows of the scrolling region

Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. Editors use it to scroll a window backwards while keeping their header and status line fixed.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them rows 5 and 6 are empty and "region row 5" to "region row 8" now sit on rows 7 to 10, because the region scrolled down twice. When the whole screen scrolls instead, the outside lines move down too; when nothing scrolls, the region still starts with "region row 5" on row 5.

![Scrolling down moves only the rows of the scrolling region on Genuine VT100 firmware (emulated) (test demo)](../media/1d/1d3d33fcefb19d6797c548e7d572ca0fde7def1db7eb58ce3d78e5fb89899a53.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ri-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ri-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153540Z-ef21`, single session with resets between cases, recorded 2026-12-19T15:35:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-index-outside-region-never-scrolls"></a>

## ✅ Outside the scrolling region nothing scrolls

Once a scrolling region is set, only the region scrolls. If the cursor has been placed on a row outside the region, for example on a status line at the bottom, line feeds and reverse index move it but never scroll anything: at the edge of the screen the cursor simply stays put.

**What you should see:** The title stays on the top row and the line "bottom row: must stay on row 24" stays on the bottom row. The letter L covers the dot at the end of the bottom row (written after a line feed there) and R covers the dot at the end of the top row (written after a reverse index there). Two bars of = mark the region, rows 5 to 10, which must be unchanged. When the screen scrolls, the title or the bottom line moves and a letter lands one row away from its dot.

![Outside the scrolling region nothing scrolls on Genuine VT100 firmware (emulated) (test demo)](../media/90/90b35da42d309496b558e589939db6e7893a8c36ce46e4fdcc7b1816fb9d43b3.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/index-outside-region-never-scrolls/README.md)

<sub>`dec-vt100/scroll/index-outside-region-never-scrolls` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/index-outside-region-never-scrolls#lf-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ri-above-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#demo` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ind-below-region` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153540Z-ef21`, single session with resets between cases, recorded 2026-12-19T15:35:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ❌ Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

Screen measurements for test separate-sgrs <img src="../media/bb/bbdb945ce7bcba10f8b0cb5610395a1d3739b24f66a2c19bef76a8c0b1970070.png" alt="VT100 character reference" width="240"> <img src="../media/bb/bbdb945ce7bcba10f8b0cb5610395a1d3739b24f66a2c19bef76a8c0b1970070.png" alt="VT100 character reference" width="240"> <img src="../media/8f/8fde767e2825f591dea30028d9f239d8c86d03a7164d512333c34aa6bf093fbc.png" alt="VT100 character reference" width="240"> <img src="../media/bb/bbdb945ce7bcba10f8b0cb5610395a1d3739b24f66a2c19bef76a8c0b1970070.png" alt="VT100 character reference" width="240"> <img src="../media/bb/bbdb945ce7bcba10f8b0cb5610395a1d3739b24f66a2c19bef76a8c0b1970070.png" alt="VT100 character reference" width="240"> <img src="../media/8f/8fde767e2825f591dea30028d9f239d8c86d03a7164d512333c34aa6bf093fbc.png" alt="VT100 character reference" width="240"> <img src="../media/c9/c96693effab72325d7149c354fe90f91a90f558890b11f1cd9874892525943f9.png" alt="VT100 cursor blink" width="240"> <img src="../media/c9/c96693effab72325d7149c354fe90f91a90f558890b11f1cd9874892525943f9.png" alt="VT100 cursor blink" width="240"> <img src="../media/fe/fe1c9088e424da6b534b11599412249b20b874be6e877c0fef6687c4318814eb.png" alt="VT100 cursor blink" width="240"> <img src="../media/c9/c96693effab72325d7149c354fe90f91a90f558890b11f1cd9874892525943f9.png" alt="VT100 cursor blink" width="240"> <img src="../media/c9/c96693effab72325d7149c354fe90f91a90f558890b11f1cd9874892525943f9.png" alt="VT100 cursor blink" width="240"> <img src="../media/fe/fe1c9088e424da6b534b11599412249b20b874be6e877c0fef6687c4318814eb.png" alt="VT100 cursor blink" width="240"> <img src="../media/90/908df0477ad1f685b22e5c04fc1bbc3772ff208bae5505f4c471236d9f47da92.png" alt="VT100 cursor blink" width="240"> <img src="../media/90/908df0477ad1f685b22e5c04fc1bbc3772ff208bae5505f4c471236d9f47da92.png" alt="VT100 cursor blink" width="240"> <img src="../media/fe/fe1c9088e424da6b534b11599412249b20b874be6e877c0fef6687c4318814eb.png" alt="VT100 cursor blink" width="240"> <img src="../media/90/908df0477ad1f685b22e5c04fc1bbc3772ff208bae5505f4c471236d9f47da92.png" alt="VT100 cursor blink" width="240"> <img src="../media/90/908df0477ad1f685b22e5c04fc1bbc3772ff208bae5505f4c471236d9f47da92.png" alt="VT100 cursor blink" width="240"> <img src="../media/fe/fe1c9088e424da6b534b11599412249b20b874be6e877c0fef6687c4318814eb.png" alt="VT100 cursor blink" width="240">

Screen measurements for test one-sgr <img src="../media/1c/1c9de3faf926c8aac6e012464b0d42f0fb355d5b571c43c76c33f8d2f20c24d6.png" alt="VT100 character reference" width="240"> <img src="../media/1c/1c9de3faf926c8aac6e012464b0d42f0fb355d5b571c43c76c33f8d2f20c24d6.png" alt="VT100 character reference" width="240"> <img src="../media/7b/7b27e0b1593173a0405abb3d361b5e1d0130a2f1f62a5f8e17250495f6599959.png" alt="VT100 character reference" width="240"> <img src="../media/1c/1c9de3faf926c8aac6e012464b0d42f0fb355d5b571c43c76c33f8d2f20c24d6.png" alt="VT100 character reference" width="240"> <img src="../media/1c/1c9de3faf926c8aac6e012464b0d42f0fb355d5b571c43c76c33f8d2f20c24d6.png" alt="VT100 character reference" width="240"> <img src="../media/7b/7b27e0b1593173a0405abb3d361b5e1d0130a2f1f62a5f8e17250495f6599959.png" alt="VT100 character reference" width="240"> <img src="../media/fb/fbebf4262e5e66cbb663786cc7ec2857a74acc7318725bccfd32f620df25f486.png" alt="VT100 cursor blink" width="240"> <img src="../media/fb/fbebf4262e5e66cbb663786cc7ec2857a74acc7318725bccfd32f620df25f486.png" alt="VT100 cursor blink" width="240"> <img src="../media/01/010c315b924587acfb9d5ca561f8fbae1d8be170367506d04c3f0730651e1579.png" alt="VT100 cursor blink" width="240"> <img src="../media/fb/fbebf4262e5e66cbb663786cc7ec2857a74acc7318725bccfd32f620df25f486.png" alt="VT100 cursor blink" width="240"> <img src="../media/fb/fbebf4262e5e66cbb663786cc7ec2857a74acc7318725bccfd32f620df25f486.png" alt="VT100 cursor blink" width="240"> <img src="../media/01/010c315b924587acfb9d5ca561f8fbae1d8be170367506d04c3f0730651e1579.png" alt="VT100 cursor blink" width="240"> <img src="../media/86/86463c4e734c5900340c417c3922f96c9b515297ffe1dd645da500898ea4cb13.png" alt="VT100 cursor blink" width="240"> <img src="../media/86/86463c4e734c5900340c417c3922f96c9b515297ffe1dd645da500898ea4cb13.png" alt="VT100 cursor blink" width="240"> <img src="../media/01/010c315b924587acfb9d5ca561f8fbae1d8be170367506d04c3f0730651e1579.png" alt="VT100 cursor blink" width="240"> <img src="../media/86/86463c4e734c5900340c417c3922f96c9b515297ffe1dd645da500898ea4cb13.png" alt="VT100 cursor blink" width="240"> <img src="../media/86/86463c4e734c5900340c417c3922f96c9b515297ffe1dd645da500898ea4cb13.png" alt="VT100 cursor blink" width="240"> <img src="../media/01/010c315b924587acfb9d5ca561f8fbae1d8be170367506d04c3f0730651e1579.png" alt="VT100 cursor blink" width="240">

![Text styles add up on Genuine VT100 firmware (emulated) (test demo)](../media/ac/ac7940679f08ef7e9c1d3d50432bd2780559d90556874fe95bae189bc235f2b6.gif)

*No change seen during 4.0 seconds (target region).*

**What went wrong**

- Test *separate-sgrs*: expected the cell at row 3, column 1 to hold “B”; the cell at row 3, column 1 held “B”
- Test *one-sgr*: expected the cell at row 3, column 1 to hold “A”; the cell at row 3, column 1 held “A”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status verified-provisional · tests `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ❌, `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ❌, `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174936Z-3556`, primary cold run of a paired acquisition, recorded 2026-12-22T17:49:36Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/sgr-attributes-combine#one-sgr`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/sgr-attributes-combine#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ✅ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

Screen measurements for test after-cr-lf <img src="../media/70/70bdef17a7341c68c21350f4479b11cd17c05ee40fc8c73b7d43370cc80608d8.png" alt="VT100 character reference" width="240"> <img src="../media/70/70bdef17a7341c68c21350f4479b11cd17c05ee40fc8c73b7d43370cc80608d8.png" alt="VT100 character reference" width="240"> <img src="../media/09/09ebfd7ee76432fd23b43eb0e737c22e60dd3cabc5d9f60e98d6bda53e40a96d.png" alt="VT100 character reference" width="240"> <img src="../media/70/70bdef17a7341c68c21350f4479b11cd17c05ee40fc8c73b7d43370cc80608d8.png" alt="VT100 character reference" width="240"> <img src="../media/70/70bdef17a7341c68c21350f4479b11cd17c05ee40fc8c73b7d43370cc80608d8.png" alt="VT100 character reference" width="240"> <img src="../media/09/09ebfd7ee76432fd23b43eb0e737c22e60dd3cabc5d9f60e98d6bda53e40a96d.png" alt="VT100 character reference" width="240"> <img src="../media/24/2402bd77ef57ecb54588335a864626fc5311ee0e4664a3090be0b1d194731a82.png" alt="VT100 cursor blink" width="240"> <img src="../media/24/2402bd77ef57ecb54588335a864626fc5311ee0e4664a3090be0b1d194731a82.png" alt="VT100 cursor blink" width="240"> <img src="../media/33/3383c1e076cd3c73b901716e66d2ff70eea212f7433e238e4a44d25e23d435e9.png" alt="VT100 cursor blink" width="240"> <img src="../media/24/2402bd77ef57ecb54588335a864626fc5311ee0e4664a3090be0b1d194731a82.png" alt="VT100 cursor blink" width="240"> <img src="../media/24/2402bd77ef57ecb54588335a864626fc5311ee0e4664a3090be0b1d194731a82.png" alt="VT100 cursor blink" width="240"> <img src="../media/33/3383c1e076cd3c73b901716e66d2ff70eea212f7433e238e4a44d25e23d435e9.png" alt="VT100 cursor blink" width="240"> <img src="../media/21/21c9d3d2bf9cfc080ffa1021f8535d17ae0a92cd99dcbac727e9ea81f87d5ce5.png" alt="VT100 cursor blink" width="240"> <img src="../media/21/21c9d3d2bf9cfc080ffa1021f8535d17ae0a92cd99dcbac727e9ea81f87d5ce5.png" alt="VT100 cursor blink" width="240"> <img src="../media/33/3383c1e076cd3c73b901716e66d2ff70eea212f7433e238e4a44d25e23d435e9.png" alt="VT100 cursor blink" width="240"> <img src="../media/21/21c9d3d2bf9cfc080ffa1021f8535d17ae0a92cd99dcbac727e9ea81f87d5ce5.png" alt="VT100 cursor blink" width="240"> <img src="../media/21/21c9d3d2bf9cfc080ffa1021f8535d17ae0a92cd99dcbac727e9ea81f87d5ce5.png" alt="VT100 cursor blink" width="240"> <img src="../media/33/3383c1e076cd3c73b901716e66d2ff70eea212f7433e238e4a44d25e23d435e9.png" alt="VT100 cursor blink" width="240">

Screen measurements for test after-cup <img src="../media/0e/0e044702f8bdf635ea61941b5ae9c416fee53970f6b3552787de128e1d750ab2.png" alt="VT100 character reference" width="240"> <img src="../media/0e/0e044702f8bdf635ea61941b5ae9c416fee53970f6b3552787de128e1d750ab2.png" alt="VT100 character reference" width="240"> <img src="../media/43/4314683b97b56ac5b8467d005536014803b945262e80d602bdebaa6ed96926be.png" alt="VT100 character reference" width="240"> <img src="../media/0e/0e044702f8bdf635ea61941b5ae9c416fee53970f6b3552787de128e1d750ab2.png" alt="VT100 character reference" width="240"> <img src="../media/0e/0e044702f8bdf635ea61941b5ae9c416fee53970f6b3552787de128e1d750ab2.png" alt="VT100 character reference" width="240"> <img src="../media/43/4314683b97b56ac5b8467d005536014803b945262e80d602bdebaa6ed96926be.png" alt="VT100 character reference" width="240"> <img src="../media/cb/cb9d8fa8f4af74d65023aa4046e88a2051b5044148f2c0d14d924d0df782f067.png" alt="VT100 cursor blink" width="240"> <img src="../media/cb/cb9d8fa8f4af74d65023aa4046e88a2051b5044148f2c0d14d924d0df782f067.png" alt="VT100 cursor blink" width="240"> <img src="../media/e0/e0b70c2ea6c4ed1d1655bd5b0e4569a6d7ce3ae3d1c24b209f9f7210897006c3.png" alt="VT100 cursor blink" width="240"> <img src="../media/cb/cb9d8fa8f4af74d65023aa4046e88a2051b5044148f2c0d14d924d0df782f067.png" alt="VT100 cursor blink" width="240"> <img src="../media/cb/cb9d8fa8f4af74d65023aa4046e88a2051b5044148f2c0d14d924d0df782f067.png" alt="VT100 cursor blink" width="240"> <img src="../media/e0/e0b70c2ea6c4ed1d1655bd5b0e4569a6d7ce3ae3d1c24b209f9f7210897006c3.png" alt="VT100 cursor blink" width="240"> <img src="../media/ce/ce785e531642f3692a51ec6a98d09f5778f46a3919f9c9c97d453251125584c2.png" alt="VT100 cursor blink" width="240"> <img src="../media/ce/ce785e531642f3692a51ec6a98d09f5778f46a3919f9c9c97d453251125584c2.png" alt="VT100 cursor blink" width="240"> <img src="../media/e0/e0b70c2ea6c4ed1d1655bd5b0e4569a6d7ce3ae3d1c24b209f9f7210897006c3.png" alt="VT100 cursor blink" width="240"> <img src="../media/ce/ce785e531642f3692a51ec6a98d09f5778f46a3919f9c9c97d453251125584c2.png" alt="VT100 cursor blink" width="240"> <img src="../media/ce/ce785e531642f3692a51ec6a98d09f5778f46a3919f9c9c97d453251125584c2.png" alt="VT100 cursor blink" width="240"> <img src="../media/e0/e0b70c2ea6c4ed1d1655bd5b0e4569a6d7ce3ae3d1c24b209f9f7210897006c3.png" alt="VT100 cursor blink" width="240">

![A text style stays on when the cursor moves on Genuine VT100 firmware (emulated) (test demo)](../media/39/399c0aa17fca918122f0055c3535ceb81de22273202db47933e6fe9aa9773f88.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status verified-provisional · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174936Z-3556`, primary cold run of a paired acquisition, recorded 2026-12-22T17:49:36Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ✅ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

Screen measurements for test ed <img src="../media/b7/b736e8dd5a3bd1c97502b1961a1115d39f5e8300a10ed98fe5c89396c2713542.png" alt="VT100 character reference" width="240"> <img src="../media/b7/b736e8dd5a3bd1c97502b1961a1115d39f5e8300a10ed98fe5c89396c2713542.png" alt="VT100 character reference" width="240"> <img src="../media/0a/0a846a8c56e4f4946f1743452cd73a37a1ed34ec40bd4c950f77e884ed5cf4cb.png" alt="VT100 character reference" width="240"> <img src="../media/b7/b736e8dd5a3bd1c97502b1961a1115d39f5e8300a10ed98fe5c89396c2713542.png" alt="VT100 character reference" width="240"> <img src="../media/b7/b736e8dd5a3bd1c97502b1961a1115d39f5e8300a10ed98fe5c89396c2713542.png" alt="VT100 character reference" width="240"> <img src="../media/0a/0a846a8c56e4f4946f1743452cd73a37a1ed34ec40bd4c950f77e884ed5cf4cb.png" alt="VT100 character reference" width="240"> <img src="../media/ad/ad1315a4ad5041ad47ee7965ed5b75e56c783bd56f6756beeb2fb181863f9300.png" alt="VT100 cursor blink" width="240"> <img src="../media/ad/ad1315a4ad5041ad47ee7965ed5b75e56c783bd56f6756beeb2fb181863f9300.png" alt="VT100 cursor blink" width="240"> <img src="../media/b3/b3bb4f5512022b301060a70bed551937021ed07f61f2973ebcb6f40b9412c9b7.png" alt="VT100 cursor blink" width="240"> <img src="../media/ad/ad1315a4ad5041ad47ee7965ed5b75e56c783bd56f6756beeb2fb181863f9300.png" alt="VT100 cursor blink" width="240"> <img src="../media/ad/ad1315a4ad5041ad47ee7965ed5b75e56c783bd56f6756beeb2fb181863f9300.png" alt="VT100 cursor blink" width="240"> <img src="../media/b3/b3bb4f5512022b301060a70bed551937021ed07f61f2973ebcb6f40b9412c9b7.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6ee61a1af6420cae3811a0f02d39b094165f3f7cae2b3bf0ad3e4707286d3888.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6ee61a1af6420cae3811a0f02d39b094165f3f7cae2b3bf0ad3e4707286d3888.png" alt="VT100 cursor blink" width="240"> <img src="../media/b3/b3bb4f5512022b301060a70bed551937021ed07f61f2973ebcb6f40b9412c9b7.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6ee61a1af6420cae3811a0f02d39b094165f3f7cae2b3bf0ad3e4707286d3888.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6ee61a1af6420cae3811a0f02d39b094165f3f7cae2b3bf0ad3e4707286d3888.png" alt="VT100 cursor blink" width="240"> <img src="../media/b3/b3bb4f5512022b301060a70bed551937021ed07f61f2973ebcb6f40b9412c9b7.png" alt="VT100 cursor blink" width="240">

Screen measurements for test el <img src="../media/f1/f1baa776c76ac539184ed738bcca31f64623291d627f9ef3e7f4ddcdb865c7b2.png" alt="VT100 character reference" width="240"> <img src="../media/f1/f1baa776c76ac539184ed738bcca31f64623291d627f9ef3e7f4ddcdb865c7b2.png" alt="VT100 character reference" width="240"> <img src="../media/84/8499fc7aff4a140904cf79e36384995c55be23ce2b67ef5aa52db47e93099ef1.png" alt="VT100 character reference" width="240"> <img src="../media/f1/f1baa776c76ac539184ed738bcca31f64623291d627f9ef3e7f4ddcdb865c7b2.png" alt="VT100 character reference" width="240"> <img src="../media/f1/f1baa776c76ac539184ed738bcca31f64623291d627f9ef3e7f4ddcdb865c7b2.png" alt="VT100 character reference" width="240"> <img src="../media/84/8499fc7aff4a140904cf79e36384995c55be23ce2b67ef5aa52db47e93099ef1.png" alt="VT100 character reference" width="240"> <img src="../media/ad/ad1315a4ad5041ad47ee7965ed5b75e56c783bd56f6756beeb2fb181863f9300.png" alt="VT100 cursor blink" width="240"> <img src="../media/ad/ad1315a4ad5041ad47ee7965ed5b75e56c783bd56f6756beeb2fb181863f9300.png" alt="VT100 cursor blink" width="240"> <img src="../media/b3/b3bb4f5512022b301060a70bed551937021ed07f61f2973ebcb6f40b9412c9b7.png" alt="VT100 cursor blink" width="240"> <img src="../media/ad/ad1315a4ad5041ad47ee7965ed5b75e56c783bd56f6756beeb2fb181863f9300.png" alt="VT100 cursor blink" width="240"> <img src="../media/ad/ad1315a4ad5041ad47ee7965ed5b75e56c783bd56f6756beeb2fb181863f9300.png" alt="VT100 cursor blink" width="240"> <img src="../media/b3/b3bb4f5512022b301060a70bed551937021ed07f61f2973ebcb6f40b9412c9b7.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6ee61a1af6420cae3811a0f02d39b094165f3f7cae2b3bf0ad3e4707286d3888.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6ee61a1af6420cae3811a0f02d39b094165f3f7cae2b3bf0ad3e4707286d3888.png" alt="VT100 cursor blink" width="240"> <img src="../media/b3/b3bb4f5512022b301060a70bed551937021ed07f61f2973ebcb6f40b9412c9b7.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6ee61a1af6420cae3811a0f02d39b094165f3f7cae2b3bf0ad3e4707286d3888.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6ee61a1af6420cae3811a0f02d39b094165f3f7cae2b3bf0ad3e4707286d3888.png" alt="VT100 cursor blink" width="240"> <img src="../media/b3/b3bb4f5512022b301060a70bed551937021ed07f61f2973ebcb6f40b9412c9b7.png" alt="VT100 cursor blink" width="240">

![Erasing leaves plain blanks, whatever the style on Genuine VT100 firmware (emulated) (test demo)](../media/a2/a223220dcb9092017ecb72beab606f7fd87aea13c5c0287b5e5947a02a1ebc4d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status verified-provisional · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ✅, `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ✅, `dec-vt100/sgr/erase-leaves-cells-unattributed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T174936Z-3556`, primary cold run of a paired acquisition, recorded 2026-12-22T17:49:36Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-tabs-ht-stops-at-last-column"></a>

## ❌ A tab past the last tab stop stops at the right edge

A tab moves the cursor to the next tab stop. When there are no more stops on the line, a DEC terminal moves the cursor to the last column and keeps it there, even with automatic wrapping on; it never continues onto the next line. Programs that line up columns with tabs depend on a tab never breaking a line.

**What you should see:** On row 6, with tab stops only at columns 20 and 40, the digits 1, 2 and 3 cover the dots at columns 20, 40 and 80 (the far right): each was written after one tab. On row 8 the digit 4 covers the dot at the far right: it was written after three tabs from column 75. Row 9 stays empty. When a tab past the last stop wraps, 3 or 4 turns up at the start of the next row.

![A tab past the last tab stop stops at the right edge on Genuine VT100 firmware (emulated) (test demo)](../media/21/21b4db3cb1389ef8fe7b7d43ca60f5c5f4648cf708452a47702392fbf6f772fa.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected the cell at row 8, column 80 to hold “4”; the cell at row 8, column 80 held “.”; expected the cell at row 9, column 1 to hold an empty cell; the cell at row 9, column 1 held “4”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/tabs/ht-stops-at-last-column/README.md)

<sub>`dec-vt100/tabs/ht-stops-at-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/tabs/ht-stops-at-last-column#never-wraps` ✅, `dec-vt100/tabs/ht-stops-at-last-column#demo` ❌, `dec-vt100/tabs/ht-stops-at-last-column#no-stops` ✅, `dec-vt100/tabs/ht-stops-at-last-column#past-last-stop` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153540Z-ef21`, single session with resets between cases, recorded 2026-12-19T15:35:40Z.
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

- Run `2026-12-21T014623Z-a962`, primary cold run of a paired acquisition, recorded 2026-12-21T01:46:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion"></a>

## ✅ Moving the cursor away cancels a waiting wrap

After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line.

**What you should see:** Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with "YX": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead.

![Moving the cursor away cancels a waiting wrap on Genuine VT100 firmware (emulated) (test demo)](../media/01/019307b0c2d9a43f634c302512ea16d888fa83b256ac46b9e0820df969b1e6bb.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md)

<sub>`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cr` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cub` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cup-elsewhere` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153540Z-ef21`, single session with resets between cases, recorded 2026-12-19T15:35:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-survives-sgr"></a>

## ✅ Changing the text style keeps a waiting wrap

Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. Programs that write coloured text right up to the edge of the screen depend on the next character still starting the next line.

**What you should see:** Row 5 ends with X in the last column and row 6 starts with Y, covering the dot there: the style was switched between X and Y. When changing the style cancels the wrap, Y replaces X at the end of row 5 and the dot on row 6 stays visible.

![Changing the text style keeps a waiting wrap on Genuine VT100 firmware (emulated) (test demo)](../media/9e/9e1854e41865443401ca51141e0626ae80ee11fa8428066873ef8623fe9415ec.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-survives-sgr/README.md)

<sub>`dec-vt100/wrap/pending-wrap-survives-sgr` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-zero` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-on-and-off` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153540Z-ef21`, single session with resets between cases, recorded 2026-12-19T15:35:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-reset-overwrites-last-column"></a>

## ✅ With wrapping off, the last column is overwritten

With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. Programs switch wrapping off to write a long line without disturbing the rows below it.

**What you should see:** Row 5 ends with the letter Z in the last column: "XYZ" was written starting in that column with wrapping off, so Y replaced X and Z replaced Y. Row 6 starts with a dot that nothing covers. When the terminal wraps anyway, Y and Z appear at the start of row 6.

![With wrapping off, the last column is overwritten on Genuine VT100 firmware (emulated) (test demo)](../media/ff/ff475bef6f037c8a298cc2d3b024a24247874be74b68ddbba1f4e1e693b17e74.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md)

<sub>`dec-vt100/wrap/decawm-reset-overwrites-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-reset-overwrites-last-column#overwrites` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#demo` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#long-line` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153540Z-ef21`, single session with resets between cases, recorded 2026-12-19T15:35:40Z.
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

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | 95.6% (86/90) | 84.1% (90/107) | 107 | 86 | 4 | 0 | 0 | 17 | 0 | 0 |
| dec-vt100 (own) | 93.2% (55/59) | 96.7% (59/61) | 61 | 55 | 4 | 0 | 0 | 2 | 0 | 0 |
| ecma-48 (own) | 100% (21/21) | 65.6% (21/32) | 32 | 21 | 0 | 0 | 0 | 11 | 0 | 0 |
| ecma-35 (own) | — | 0% (0/4) | 4 | 0 | 0 | 0 | 0 | 4 | 0 | 0 |
| dec-vt52 (own) | 100% (10/10) | 100% (10/10) | 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | 100% (25/25) | 100% (25/25) | 25 | 25 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | 100% (21/21) | 100% (21/21) | 21 | 21 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T095558Z-2f0f`: primary cold run of a paired acquisition · no level limit · 4 behaviours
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
- Run `2026-12-23T095045Z-feaf`: primary cold run of a paired acquisition · no level limit · 5 behaviours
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
- Run `2026-12-22T174936Z-3556`: primary cold run of a paired acquisition · no level limit · 5 behaviours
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
- Run `2026-12-22T164443Z-bcbb`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-12-21T094745Z-1115`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-12-21T073953Z-41f1`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- Run `2026-12-21T024234Z-22d2`: single cold capture · no level limit · 6 behaviours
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
- Run `2026-12-21T014623Z-a962`: primary cold run of a paired acquisition · no level limit · 6 behaviours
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
- Run `2026-12-20T110034Z-3685`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
- Run `2026-12-20T080237Z-d207`: single cold capture · no level limit · 3 behaviours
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
- Run `2026-12-20T015107Z-1f53`: single cold capture · no level limit · 10 behaviours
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
- Run `2026-12-20T014551Z-eed3`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-12-20T012722Z-566d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-12-19T153540Z-ef21`: single session with resets between cases · no level limit · 8 behaviours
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
- Run `2026-12-19T153437Z-9389`: single session with resets between cases · no level limit · 22 behaviours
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
- Run `2026-12-19T152847Z-3636`: single session with resets between cases · no level limit · 13 behaviours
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
- Run `2026-12-19T144128Z-ad99`: single session with resets between cases · no level limit · 18 behaviours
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
- Run `2026-12-03T035538Z-b3b4`: primary cold run of a paired acquisition · no level limit · 6 behaviours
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
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
- Run `2026-11-16T010755Z-aa1c`: whole run · no level limit · 35 behaviours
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
