# How Rio in an isolated X11 window did against DEC VT102 (DEC Level 1)

Rio running on a private display with a fixed font and a fresh configuration, drawn by the software Vulkan driver. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 116 behaviours: 69 pass, 28 fail, 19 unobservable. Of the unobservable ones: 10 blocked by another check, 9 not checked yet.

<sub>Verification of the rules themselves: 23 verified; 5 verified-provisional; 71 awaiting re-verification; 17 draft.</sub>

<sub>ttest scorecard · terminal `rio` 0.5.28 · standard `dec-vt102`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 116 of the 129 behaviours in [DEC VT102 (DEC Level 1)](../../library/README.md#dec-vt102). The other 13 have not been run on Rio in an isolated X11 window for this card.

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
| ✅ pass | [Asking the terminal what kind of device it is](#ecma-48-reports-da-request-answered) | A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. |
| ✅ pass | [Asking the terminal whether it is working](#ecma-48-reports-dsr-five-answered-with-status) | A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". |
| ✅ pass | [Going to the start of the next row in one step](#ecma-48-scroll-nel-moves-to-start-of-next-line) | A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. |
| ✅ pass | [Stepping the cursor up one row](#ecma-48-scroll-ri-moves-cursor-up-one-line) | A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. |
| ✅ pass | [Bold text](#ecma-48-sgr-sgr-one-selects-bold) | A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. |
| ✅ pass | [Underlined text](#ecma-48-sgr-sgr-four-selects-underline) | A program can switch on underlining for whatever it writes next, until it switches it off again. |
| ❔ not checked yet | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again.<br>*The test could not read the text style through a settings report (DECRQSS) or a screen checksum.* |
| ✅ pass | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back. |
| ❔ not checked yet | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text.<br>*The test could not read the text style through a settings report (DECRQSS) or a screen checksum.* |
| ✅ pass | [Setting a tab stop](#ecma-48-tabs-hts-sets-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. |
| ✅ pass | [Removing one tab stop](#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. |
| ✅ pass | [Removing one tab stop with the short form](#ecma-48-tabs-tbc-no-parameter-means-zero) | When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. |
| ✅ pass | [Removing all tab stops](#ecma-48-tabs-tbc-three-clears-all-stops) | A program can remove every tab stop at once, so it can then set exactly the stops it wants. |
| ❌ fail | [VT52 arrow commands move one step and stop at the edge](#dec-vt52-cursor-cursor-moves-stop-at-edges) | The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. |
| ❌ fail | [The VT52 home command](#dec-vt52-cursor-esc-h-homes-cursor) | The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. |
| ❌ fail | [The VT52 jump to a row and column](#dec-vt52-cursor-esc-y-addresses-line-and-column) | The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. |
| ⏸️ blocked by another check | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values), [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | Not scored: they rely on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal. |
| ❌ fail | [The VT52 reverse line feed moves up a row](#dec-vt52-cursor-esc-i-moves-cursor-up) | The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping. |
| ❌ fail | [The VT52 erase to the end of the screen](#dec-vt52-erase-esc-j-erases-to-end-of-screen) | The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. |
| ❌ fail | [The VT52 erase to the end of the line](#dec-vt52-erase-esc-k-erases-to-end-of-line) | The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. |
| ❌ fail | [Identifying VT52 compatibility mode](#dec-vt52-reports-esc-z-identifies-as-vt52) | A program can ask whether a terminal is using the older VT52 commands. |
| ❌ fail | [The VT52 reverse line feed scrolls back at the top](#dec-vt52-scroll-esc-i-at-top-scrolls-down) | On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [A zero row or column in a cursor jump means 1](#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. |
| ❌ fail | [Moving the cursor up stops at the top of the scrolling region](#dec-vt100-cursor-cuu-stops-at-top-margin) | When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. |
| ⏸️ blocked by another check | [How long a full reset keeps the terminal from answering](#dec-vt100-reset-ris-reply-timing) | Not scored: it relies on [“Moving the cursor up stops at the top of the scrolling region”](#dec-vt100-cursor-cuu-stops-at-top-margin), which came out fail on this terminal. |
| ❌ fail | [Moving the cursor down stops at the bottom of the scrolling region](#dec-vt100-cursor-cud-stops-at-bottom-margin) | When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. |
| ⏸️ blocked by another check | [A scrolling region must be at least two rows](#dec-vt100-scroll-decstbm-rejects-single-line-region), [Leaving out the region's limits means the whole screen](#dec-vt100-scroll-decstbm-defaults-to-full-screen) | Not scored: they rely on [“Moving the cursor down stops at the bottom of the scrolling region”](#dec-vt100-cursor-cud-stops-at-bottom-margin), which came out fail on this terminal. |
| ✅ pass | [Moving the cursor right stops at the right edge](#dec-vt100-cursor-cuf-stops-at-right-margin) | When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. |
| ✅ pass | [Moving the cursor left stops at the left edge](#dec-vt100-cursor-cub-stops-at-left-margin) | When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. |
| ✅ pass | [A cursor move of zero steps moves one step](#dec-vt100-cursor-cursor-moves-treat-zero-as-one) | DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. |
| ✅ pass | [Moving the cursor never scrolls the screen](#dec-vt100-cursor-cursor-moves-never-scroll) | Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. |
| ✅ pass | [Backspace in the first column stays put](#dec-vt100-cursor-bs-stops-at-left-margin) | Backspace moves the cursor one place to the left. |
| ✅ pass | [Vertical tab and form feed act as a line feed](#dec-vt100-cursor-vt-and-ff-act-as-line-feed) | Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. |
| ✅ pass | [Saving and restoring the cursor position](#dec-vt100-cursor-decsc-saves-cursor-position) | A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. |
| ❔ not checked yet | [Saving and restoring the text style](#dec-vt100-cursor-decsc-saves-graphic-rendition) | Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore.<br>*No screen checksum or cell attributes were available. A picture alone cannot establish the stored text style.* |
| ✅ pass | [Erasing part of the screen leaves the cursor where it is](#dec-vt100-erase-ed-leaves-cursor-in-place) | A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. |
| ✅ pass | [Clearing the whole screen does not move the cursor](#dec-vt100-erase-ed-two-leaves-cursor-in-place) | Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. |
| ✅ pass | [Erasing part of a line leaves the cursor where it is](#dec-vt100-erase-el-leaves-cursor-in-place) | A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. |
| ✅ pass | [Arrow keys switch their reports](#dec-vt100-keyboard-decckm-selects-cursor-encoding) | The four arrow keys send cursor movements in normal mode and application reports in application mode. |
| ❌ fail | [The keypad can send application reports](#dec-vt100-keyboard-deckpam-selects-application-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. |
| ❌ fail | [The keypad returns to numbers](#dec-vt100-keyboard-deckpnm-restores-numeric-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ⏸️ blocked by another check | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | Not scored: it relies on [“Double-width lines hold half as many characters”](#dec-vt100-lines-decdwl-halves-line-width), which came out fail on this terminal. |
| ❌ fail | [Double-height lines hold half as many characters](#dec-vt100-lines-decdhl-halves-line-width) | A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. |
| ❌ fail | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ⏸️ blocked by another check | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Not scored: it relies on [“Switching between 80 and 132 columns”](#dec-vt100-modes-deccolm-selects-column-count), which came out fail on this terminal. |
| ❌ fail | [New-line mode also applies to vertical tab and form feed](#dec-vt100-modes-lnm-applies-to-vt-and-ff) | On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. |
| ❌ fail | [Switching the whole screen to dark-on-light](#dec-vt100-modes-decscnm-is-a-mode) | A DEC terminal can turn its whole screen to dark letters on a light background and back. |
| ❌ fail | [Switching to the older VT52 command set](#dec-vt100-modes-decanm-reset-enters-vt52-mode) | A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. |
| ❔ not checked yet | [Reversing the screen colours](#dec-vt100-rendering-decscnm-reverses-screen) | Screen reversal exchanges the foreground and background for the whole page.<br>*The test needs two independent captures that can be checked against the terminal’s original text and background colours.* |
| ❌ fail | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows. |
| ❌ fail | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows. |
| ❌ fail | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ⏸️ blocked by another check | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode), [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode), [Setting a scrolling region with origin mode on sends the cursor to the top of the region](#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | Not scored: they rely on [“Cursor reports inside a scrolling region (origin mode)”](#dec-vt100-reports-cpr-honours-origin-mode), which came out fail on this terminal. |
| ❌ fail | [Identifying as a VT102](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT102 answers with the code for a VT102. |
| ✅ pass | [A full reset removes the scrolling region](#dec-vt100-reset-ris-resets-margins-and-origin-mode) | The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. |
| ❌ fail | [The screen-alignment test pattern](#dec-vt100-reset-decaln-fills-screen-with-e) | DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. |
| ❌ fail | [The test pattern also removes the scrolling region](#dec-vt100-reset-decaln-resets-margins-and-origin-mode) | Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Index: moving down one row](#dec-vt100-scroll-ind-moves-down-one-line) | With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. |
| ✅ pass | [Moving down at the bottom of the region keeps the cursor there](#dec-vt100-scroll-ind-stays-on-bottom-margin) | When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. |
| ✅ pass | [Scrolling up moves only the rows of the scrolling region](#dec-vt100-scroll-ind-scrolls-only-the-region) | When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. |
| ✅ pass | [Moving up at the top of the region keeps the cursor there](#dec-vt100-scroll-ri-stays-on-top-margin) | Reverse index moves the cursor up one row. |
| ✅ pass | [Scrolling down moves only the rows of the scrolling region](#dec-vt100-scroll-ri-scrolls-only-the-region) | Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. |
| ✅ pass | [Outside the scrolling region nothing scrolls](#dec-vt100-scroll-index-outside-region-never-scrolls) | Once a scrolling region is set, only the region scrolls. |
| ❔ not checked yet | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches.<br>*No screen checksum or cell attributes were available. A picture alone cannot establish the stored text style.* |
| ✅ pass | [A text style stays on when the cursor moves](#dec-vt100-sgr-sgr-persists-across-cursor-moves) | Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. |
| ❌ fail | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. |
| ✅ pass | [A tab past the last tab stop stops at the right edge](#dec-vt100-tabs-ht-stops-at-last-column) | A tab moves the cursor to the next tab stop. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Moving the cursor away cancels a waiting wrap](#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | After a character lands in the last column, the terminal waits to wrap until the next character arrives. |
| ✅ pass | [Changing the text style keeps a waiting wrap](#dec-vt100-wrap-pending-wrap-survives-sgr) | Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. |
| ✅ pass | [With wrapping off, the last column is overwritten](#dec-vt100-wrap-decawm-reset-overwrites-last-column) | With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. |
| ❌ fail | [Deleting more characters than the line has left](#dec-vt102-edit-dch-clamps-at-line-end) | A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. |
| ✅ pass | [Deleting characters leaves the cursor where it was](#dec-vt102-edit-dch-leaves-cursor-in-place) | When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. |
| ✅ pass | [A count of zero deletes or inserts one](#dec-vt102-edit-dch-il-dl-zero-means-one) | Commands that delete characters, insert lines or delete lines take a count. |
| ❌ fail | [Inserting or deleting a line sends the cursor to the start of the line](#dec-vt102-edit-il-dl-move-cursor-to-column-one) | When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. |
| ✅ pass | [Inserting lines inside a scrolling region](#dec-vt102-edit-il-stays-inside-scrolling-region) | A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. |
| ✅ pass | [Deleting lines inside a scrolling region](#dec-vt102-edit-dl-stays-inside-scrolling-region) | Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. |
| ✅ pass | [Inserting or deleting lines outside the scrolling region does nothing](#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) | When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. |
| ✅ pass | [Insert mode drops what is pushed off the right edge](#dec-vt102-edit-irm-drops-characters-past-right-edge) | In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it. |
| ✅ pass | [Insert mode moves the cursor along as it writes](#dec-vt102-edit-irm-cursor-advances-as-in-replace) | In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. |
| ❔ not checked yet | [Printing the displayed page](#dec-vt102-printer-mc-zero-prints-screen) | The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print.<br>*The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.* |
| ❔ not checked yet | [Sending raw text to the printer](#dec-vt102-printer-mc-five-routes-to-printer) | Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.<br>*The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.* |
| ❌ fail | [Returning from the printer to the screen](#dec-vt102-printer-mc-four-resumes-display) | The screen starts with EARLIER. |
| ❔ not checked yet | [Printing the margin region or the whole page](#dec-vt102-printer-decpex-selects-print-extent) | OUT is outside a two-row margin region and IN is inside.<br>*The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.* |
| ❔ not checked yet | [Ending a printed page with form feed](#dec-vt102-printer-decpff-controls-form-feed) | The same page is printed twice.<br>*The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.* |
| ✅ pass | [A full reset turns insert mode off](#dec-vt102-reset-ris-resets-insert-mode) | A full reset puts the terminal back to how it was when it was switched on. |

<a id="ecma-48-controls-bs-moves-back-one-position"></a>

## ✅ Moving back one character

In this left-to-right example, a backspace moves the cursor left without printing a character. A program can then replace the character it has just written.

**What you should see:** A covers the dot at row 8, column 19. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 19. If the move fails, the dot remains and A lands elsewhere.

![Moving back one character on Rio in an isolated X11 window (test demo)](../media/18/1810ac1b41cbb587c447166ecc9e85a50775e6ed6f70324b4c4492028f0f41b4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/bs-moves-back-one-position/README.md)

<sub>`ecma-48/controls/bs-moves-back-one-position` · status verified · tests `ecma-48/controls/bs-moves-back-one-position#interior` ✅, `ecma-48/controls/bs-moves-back-one-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-cr-moves-to-line-home"></a>

## ✅ Returning to the start of a line

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**What you should see:** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

![Returning to the start of a line on Rio in an isolated X11 window (test demo)](../media/3f/3f2bff9547e98956ee011404cb7e667de120eed40d049d658d0de70d8c037d20.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/cr-moves-to-line-home/README.md)

<sub>`ecma-48/controls/cr-moves-to-line-home` · status verified · tests `ecma-48/controls/cr-moves-to-line-home#interior` ✅, `ecma-48/controls/cr-moves-to-line-home#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-lf-moves-to-following-line"></a>

## ✅ Moving down without returning left

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**What you should see:** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

![Moving down without returning left on Rio in an isolated X11 window (test demo)](../media/2a/2a278816804101c7949f4e7aa3a45e88007e576f82f4ecf31d1033e002eeec5d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/lf-moves-to-following-line/README.md)

<sub>`ecma-48/controls/lf-moves-to-following-line` · status verified · tests `ecma-48/controls/lf-moves-to-following-line#interior` ✅, `ecma-48/controls/lf-moves-to-following-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-vt-preserves-character-position"></a>

## ✅ Keeping the column during a vertical tab

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a vertical tab on Rio in an isolated X11 window (test demo)](../media/ad/ad59f4fff36b60d94a75b90e9fe8bd95e9be28ca411c7ed0d669617c30baaeec.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/vt-preserves-character-position/README.md)

<sub>`ecma-48/controls/vt-preserves-character-position` · status verified · tests `ecma-48/controls/vt-preserves-character-position#column` ✅, `ecma-48/controls/vt-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-ff-preserves-character-position"></a>

## ✅ Keeping the column during a form feed

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a form feed on Rio in an isolated X11 window (test demo)](../media/5b/5b74c4a7e156e840ea5d9c7221418099e99fb5a34246ff333da0cfa9924e723c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/ff-preserves-character-position/README.md)

<sub>`ecma-48/controls/ff-preserves-character-position` · status verified · tests `ecma-48/controls/ff-preserves-character-position#column` ✅, `ecma-48/controls/ff-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on Rio in an isolated X11 window (test demo)](../media/77/77502715f28c0aab28b7db650e82f23e12ae727ddebea329708972e2d12b9ed0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T190233Z-e6aa`, primary cold run of a paired acquisition, recorded 2026-12-22T19:02:33Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5bf97002c8b3f80bd404831823710c75598204797953c9ce56fec3546e33bbb5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup-default-parameters"></a>

## ✅ Leaving out the row or column of a cursor jump

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**What you should see:** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Leaving out the row or column of a cursor jump on Rio in an isolated X11 window (test demo)](../media/f9/f99be74078108c782499c7ed82cbc8b897264702c66dfad6749630f2149c6691.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup-default-parameters/README.md)

<sub>`ecma-48/cursor/cup-default-parameters` · status verified · tests `ecma-48/cursor/cup-default-parameters#no-parameters` ✅, `ecma-48/cursor/cup-default-parameters#empty-line` ✅, `ecma-48/cursor/cup-default-parameters#empty-column` ✅, `ecma-48/cursor/cup-default-parameters#trailing-column-omitted` ✅, `ecma-48/cursor/cup-default-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuu-moves-cursor-up"></a>

## ✅ Moving the cursor up

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**What you should see:** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor up on Rio in an isolated X11 window (test demo)](../media/c8/c810650a73f8d019634c5a568ecd41094884f7bbe6b43763eaecfbd571ea5433.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuu-moves-cursor-up/README.md)

<sub>`ecma-48/cursor/cuu-moves-cursor-up` · status verified · tests `ecma-48/cursor/cuu-moves-cursor-up#by-count` ✅, `ecma-48/cursor/cuu-moves-cursor-up#no-parameter` ✅, `ecma-48/cursor/cuu-moves-cursor-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cud-moves-cursor-down"></a>

## ✅ Moving the cursor down

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**What you should see:** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor down on Rio in an isolated X11 window (test demo)](../media/f9/f940f4bd4b0fea85bfa8e8d8c274ef13e1c92302ae8ae3a4fbf0c0d7b7751624.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cud-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/cud-moves-cursor-down` · status verified · tests `ecma-48/cursor/cud-moves-cursor-down#by-count` ✅, `ecma-48/cursor/cud-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/cud-moves-cursor-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuf-moves-cursor-right"></a>

## ✅ Moving the cursor right

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**What you should see:** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right on Rio in an isolated X11 window (test demo)](../media/5a/5a0345eb497f902fbe5062eb75da0b90145a194af4c688f1090c925dba1d4dee.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuf-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/cuf-moves-cursor-right` · status verified · tests `ecma-48/cursor/cuf-moves-cursor-right#by-count` ✅, `ecma-48/cursor/cuf-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/cuf-moves-cursor-right#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cub-moves-cursor-left"></a>

## ✅ Moving the cursor left

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**What you should see:** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor left on Rio in an isolated X11 window (test demo)](../media/5b/5b75bdd8b730740fc074a59690f6ab2f643776b1b845e385208eb41c91c2be79.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cub-moves-cursor-left/README.md)

<sub>`ecma-48/cursor/cub-moves-cursor-left` · status verified · tests `ecma-48/cursor/cub-moves-cursor-left#by-count` ✅, `ecma-48/cursor/cub-moves-cursor-left#no-parameter` ✅, `ecma-48/cursor/cub-moves-cursor-left#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

## ✅ Jumping the cursor to a row and column (second form)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**What you should see:** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Jumping the cursor to a row and column (second form) on Rio in an isolated X11 window (test demo)](../media/8e/8ea6e9d5ee211a6c97809db188975102652956626fae460e9bb33b1c404c7eb9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

<sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column` · status verified · tests `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#positions` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#no-parameters` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#empty-line` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#column-omitted` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ✅ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

*No screenshot was captured for this behaviour in this run.*

![Deleting characters from a row on Rio in an isolated X11 window (test demo)](../media/34/349905545cb553fe2f3ca12ecfd42dc12bbf2bf7db89ae85e8ddd638e5b75877.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dch-deletes-characters#by-count` ✅, `ecma-48/edit/dch-deletes-characters#no-parameter` ✅, `ecma-48/edit/dch-deletes-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Note from test `ecma-48/edit/dch-deletes-characters#by-count`: Readback: screen grid
- Note from test `ecma-48/edit/dch-deletes-characters#no-parameter`: Readback: screen grid
- Note from test `ecma-48/edit/dch-deletes-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-il-inserts-blank-lines"></a>

## ✅ Inserting blank rows

A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below.

**What you should see:** Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height.

![Inserting blank rows on Rio in an isolated X11 window (test demo)](../media/97/97622c480970aa04e66d3b5cd86bc40d4f02375e27a902aae1ec5b452700a04c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/il-inserts-blank-lines/README.md)

<sub>`ecma-48/edit/il-inserts-blank-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/il-inserts-blank-lines#by-count` ✅, `ecma-48/edit/il-inserts-blank-lines#demo` ✅, `ecma-48/edit/il-inserts-blank-lines#no-parameter` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dl-deletes-lines"></a>

## ✅ Deleting rows

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**What you should see:** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Deleting rows on Rio in an isolated X11 window (test demo)](../media/49/49030aeb0fbe19031bf431ad5bc579f4457c035997ba61ae0dc43cdf7cba78a9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/dl-deletes-lines/README.md)

<sub>`ecma-48/edit/dl-deletes-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dl-deletes-lines#by-count` ✅, `ecma-48/edit/dl-deletes-lines#demo` ✅, `ecma-48/edit/dl-deletes-lines#no-parameter` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ✅ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

*No screenshot was captured for this behaviour in this run.*

![Typing in insert mode on Rio in an isolated X11 window (test demo)](../media/74/7472687f389646ed14672a1648cab05834b67c38ecdb92007e5bed18a5eace73.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/irm-inserts-written-characters#insert` ✅, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ✅, `ecma-48/edit/irm-inserts-written-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Note from test `ecma-48/edit/irm-inserts-written-characters#insert`: Readback: screen grid
- Note from test `ecma-48/edit/irm-inserts-written-characters#reset-replaces`: Readback: screen grid
- Note from test `ecma-48/edit/irm-inserts-written-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

## ✅ Erasing from the cursor to the end of the screen

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

*No screenshot was captured for this behaviour in this run.*

![Erasing from the cursor to the end of the screen on Rio in an isolated X11 window (test demo)](../media/d7/d7f4f58956ad409d35ae8d22ffe31b70fe065feb06aa0a1150e395fc68f7c953.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

<sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

## ✅ Erasing from the top of the screen to the cursor

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

*No screenshot was captured for this behaviour in this run.*

![Erasing from the top of the screen to the cursor on Rio in an isolated X11 window (test demo)](../media/bf/bff6c32c5227a6d46283dff465dc1a983443f36c974d488fba6698225720f8f0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

<sub>`ecma-48/erase/ed-one-erases-from-start-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before` ✅, `ecma-48/erase/ed-one-erases-from-start-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-two-erases-whole-screen"></a>

## ✅ Clearing the whole screen

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

*No screenshot was captured for this behaviour in this run.*

![Clearing the whole screen on Rio in an isolated X11 window (test demo)](../media/50/50f6190f598bbed1a0cd92e28befbfafaef284310309593ea28b6f907b919314.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-two-erases-whole-screen/README.md)

<sub>`ecma-48/erase/ed-two-erases-whole-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-two-erases-whole-screen#erases-all` ✅, `ecma-48/erase/ed-two-erases-whole-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-zero-erases-to-end-of-line"></a>

## ✅ Erasing from the cursor to the end of the row

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

*No screenshot was captured for this behaviour in this run.*

![Erasing from the cursor to the end of the row on Rio in an isolated X11 window (test demo)](../media/87/8727a22afd2a0471fc58a811e00e7693f302c405f6450712933c13c3dfd5c851.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

<sub>`ecma-48/erase/el-zero-erases-to-end-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-one-erases-from-start-of-line"></a>

## ✅ Erasing from the start of the row to the cursor

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

*No screenshot was captured for this behaviour in this run.*

![Erasing from the start of the row to the cursor on Rio in an isolated X11 window (test demo)](../media/8b/8beec9781ffcbd599ee5d517a8414f9a09cb242ce4f7285576033ef1d6b78220.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-one-erases-from-start-of-line/README.md)

<sub>`ecma-48/erase/el-one-erases-from-start-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-one-erases-from-start-of-line#erases-before` ✅, `ecma-48/erase/el-one-erases-from-start-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-two-erases-whole-line"></a>

## ✅ Erasing the whole row

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

*No screenshot was captured for this behaviour in this run.*

![Erasing the whole row on Rio in an isolated X11 window (test demo)](../media/b8/b8cc88617a05788e08fb33b5dfd04dbafa559034c0da1c722116864a72c1d9aa.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-two-erases-whole-line/README.md)

<sub>`ecma-48/erase/el-two-erases-whole-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-two-erases-whole-line#erases-line` ✅, `ecma-48/erase/el-two-erases-whole-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Rio in an isolated X11 window (test demo)](../media/59/5960b36786470052b65233f26d6e89165ab08b4a23959d9f226ac65edf293d51.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T035804Z-776b`, primary cold run of a paired acquisition, recorded 2026-12-23T03:58:04Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `19ec3b734059ef3b5eeba08fa3ff852eddf0df4c`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment f840d7b0db1a7a1f27b78789e9e79932523e3e0ecbb051e44c2cd718cf05952e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-da-request-answered"></a>

## ✅ Asking the terminal what kind of device it is

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**What you should see:** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Asking the terminal what kind of device it is on Rio in an isolated X11 window (test demo)](../media/a9/a972bb88395721a0a3246e1648d78da15a3be88b6c72722d13773c81d1736941.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/da-request-answered/README.md)

<sub>`ecma-48/reports/da-request-answered` · status verified · tests `ecma-48/reports/da-request-answered#no-parameter` ✅, `ecma-48/reports/da-request-answered#zero-parameter` ✅, `ecma-48/reports/da-request-answered#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on Rio in an isolated X11 window (test demo)](../media/72/72f7d4628ffeadba9aa0fc3c7133fc301dd2adf5447bc69978abd611ba786058.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

## ✅ Going to the start of the next row in one step

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**What you should see:** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Going to the start of the next row in one step on Rio in an isolated X11 window (test demo)](../media/ea/ea17115eacdab32d223c786027359407bca6e6cc059922d91c041e3bf7277114.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

<sub>`ecma-48/scroll/nel-moves-to-start-of-next-line` · status verified · tests `ecma-48/scroll/nel-moves-to-start-of-next-line#one-step` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#two-steps` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

## ✅ Stepping the cursor up one row

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**What you should see:** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Stepping the cursor up one row on Rio in an isolated X11 window (test demo)](../media/2c/2c7052d16402fd1068c8fac86ac2134b65198276cf43b1c80826e5ce553facf1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

<sub>`ecma-48/scroll/ri-moves-cursor-up-one-line` · status verified · tests `ecma-48/scroll/ri-moves-cursor-up-one-line#one-step` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#three-steps` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ✅ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on Rio in an isolated X11 window (test demo)](../media/b3/b3e0466896c04e2a26aa98add1e8c450413b02c8a0e08b3853c1fe17d3b167f9.png)

![Bold text on Rio in an isolated X11 window (test demo)](../media/47/477c87603f93e81cf2830915cf0a93132f98d647a7f392edd3a9d8aac86e2478.png)

![Bold text on Rio in an isolated X11 window (test demo)](../media/10/102e7136e01ce154b2eb0a63a24fb964dcddc58140d6963d6018019dce5ab0db.png)

![Bold text on Rio in an isolated X11 window (test demo)](../media/10/102e7136e01ce154b2eb0a63a24fb964dcddc58140d6963d6018019dce5ab0db.png)

![Bold text on Rio in an isolated X11 window (test demo)](../media/47/477c87603f93e81cf2830915cf0a93132f98d647a7f392edd3a9d8aac86e2478.png)

![Bold text on Rio in an isolated X11 window (test sets-bold)](../media/47/47b16d584d6ebcefdfc7cb712cad91f10fea7eb72ddd5c4a661ca95eff5ecabf.png)

![Bold text on Rio in an isolated X11 window (test sets-bold)](../media/14/144cf95ad88125b9fb3ea9319c30a32edefa43c1f34fa853924a62e8ad402eb2.png)

![Bold text on Rio in an isolated X11 window (test sets-bold)](../media/14/144cf95ad88125b9fb3ea9319c30a32edefa43c1f34fa853924a62e8ad402eb2.png)

![Bold text on Rio in an isolated X11 window (test sets-bold)](../media/47/47b16d584d6ebcefdfc7cb712cad91f10fea7eb72ddd5c4a661ca95eff5ecabf.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-one-selects-bold#demo` ✅, `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T190233Z-e6aa`, primary cold run of a paired acquisition, recorded 2026-12-22T19:02:33Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5bf97002c8b3f80bd404831823710c75598204797953c9ce56fec3546e33bbb5.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: Readback: screen checksum (DECRQCRA) read through the screen selection and eight style controls; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: Readback: screen checksum (DECRQCRA) read through the screen selection and eight style controls; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ✅ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on Rio in an isolated X11 window (test demo)](../media/35/353a7661b1886ca397ade2a204471d937e64c89f3e12cd5b221ed94e1d995273.png)

![Underlined text on Rio in an isolated X11 window (test demo)](../media/28/28626ef751006815e3575b31e7cfacc938741a01ea4d2f099a97bb73f532628b.png)

![Underlined text on Rio in an isolated X11 window (test demo)](../media/28/2893be13433facbed1f54c6cc4d994054a7429d254a002d2c75fe5f0f855fc09.png)

![Underlined text on Rio in an isolated X11 window (test demo)](../media/28/2893be13433facbed1f54c6cc4d994054a7429d254a002d2c75fe5f0f855fc09.png)

![Underlined text on Rio in an isolated X11 window (test demo)](../media/28/28626ef751006815e3575b31e7cfacc938741a01ea4d2f099a97bb73f532628b.png)

![Underlined text on Rio in an isolated X11 window (test sets-underline)](../media/77/7771fea45cbaba851e26e1c1dbf3af9e3f6386ffe859e70561b5acb17401a525.png)

![Underlined text on Rio in an isolated X11 window (test sets-underline)](../media/20/20b1a838370a0bbe2b5bde51f6eab9391718eed92404f152a8e0945200455a17.png)

![Underlined text on Rio in an isolated X11 window (test sets-underline)](../media/20/20b1a838370a0bbe2b5bde51f6eab9391718eed92404f152a8e0945200455a17.png)

![Underlined text on Rio in an isolated X11 window (test sets-underline)](../media/77/7771fea45cbaba851e26e1c1dbf3af9e3f6386ffe859e70561b5acb17401a525.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-four-selects-underline#demo` ✅, `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T190233Z-e6aa`, primary cold run of a paired acquisition, recorded 2026-12-22T19:02:33Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5bf97002c8b3f80bd404831823710c75598204797953c9ce56fec3546e33bbb5.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: Readback: screen checksum (DECRQCRA) read through the screen selection and eight style controls; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: Readback: screen checksum (DECRQCRA) read through the screen selection and eight style controls; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ❔ Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Blinking text on Rio in an isolated X11 window (test demo)](../media/c1/c16bf127e7e9d8043e8edde8c4f01deaea4c4fc5d8aa2989b6a2a8cf440f2ea2.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-blink*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.
- Test *demo*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ❔, `ecma-48/sgr/sgr-five-selects-blink#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ✅ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on Rio in an isolated X11 window (test demo)](../media/35/35054f5dbd31ae40d6b1868325684ecd3043202b1a4d3a61062c4d720c6458e2.png)

![Reverse-video text on Rio in an isolated X11 window (test demo)](../media/fa/faed29759c4ab7a7b0892b644218f741e71380446c25ec23915a641654111025.png)

![Reverse-video text on Rio in an isolated X11 window (test demo)](../media/af/af1a605613e3ce9275be154216da390f19be57ec9f57b527c41ba7ddabb0c482.png)

![Reverse-video text on Rio in an isolated X11 window (test demo)](../media/af/af1a605613e3ce9275be154216da390f19be57ec9f57b527c41ba7ddabb0c482.png)

![Reverse-video text on Rio in an isolated X11 window (test demo)](../media/fa/faed29759c4ab7a7b0892b644218f741e71380446c25ec23915a641654111025.png)

![Reverse-video text on Rio in an isolated X11 window (test sets-negative-image)](../media/8e/8ecfc4402f99286b2f4ba727101370a9b22d3f9e9b4711824c66b10f36e4a8ae.png)

![Reverse-video text on Rio in an isolated X11 window (test sets-negative-image)](../media/fc/fcb0f4761ea1f1ab76df40dacf69fd5c7029adc5ca8e7ec19d9313de75c4d6a1.png)

![Reverse-video text on Rio in an isolated X11 window (test sets-negative-image)](../media/fc/fcb0f4761ea1f1ab76df40dacf69fd5c7029adc5ca8e7ec19d9313de75c4d6a1.png)

![Reverse-video text on Rio in an isolated X11 window (test sets-negative-image)](../media/8e/8ecfc4402f99286b2f4ba727101370a9b22d3f9e9b4711824c66b10f36e4a8ae.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ✅, `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T190233Z-e6aa`, primary cold run of a paired acquisition, recorded 2026-12-22T19:02:33Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5bf97002c8b3f80bd404831823710c75598204797953c9ce56fec3546e33bbb5.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: Readback: screen checksum (DECRQCRA) read through the screen selection and eight style controls; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: Readback: screen checksum (DECRQCRA) read through the screen selection and eight style controls; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ❔ Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Switching all text styles off at once on Rio in an isolated X11 window (test demo)](../media/c7/c750bf72adedad945c11e1550b14c16e83784298db43491f4aac244cd2a389d2.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *zero-parameter*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.
- Test *no-parameter*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.
- Test *demo*: The test could not read the text style through a settings report (DECRQSS) or a screen checksum.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ❔, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ❔, `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on Rio in an isolated X11 window (test demo)](../media/ce/ceddb85245b4f485b42283f23e5a43a222da434c9e0acb4e22a099ca59120174.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status verified · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

## ✅ Removing one tab stop

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop on Rio in an isolated X11 window (test demo)](../media/5b/5bbf890397580c4b339e7c727e13cbe4baf5cec83eaeb867df0c551f9a03c921.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

<sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor` · status verified · tests `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#zero-parameter` ✅, `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-no-parameter-means-zero"></a>

## ✅ Removing one tab stop with the short form

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop with the short form on Rio in an isolated X11 window (test demo)](../media/73/73c164c20f60d6825ca869514c44be7dc376fbddd84e768792de00ef02cabb38.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

<sub>`ecma-48/tabs/tbc-no-parameter-means-zero` · status verified · tests `ecma-48/tabs/tbc-no-parameter-means-zero#no-parameter` ✅, `ecma-48/tabs/tbc-no-parameter-means-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on Rio in an isolated X11 window (test demo)](../media/91/9123f596131287acd5964cb93690a596a3bcc76aeef7d9cabdbd2a92ccbf6471.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status verified · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-cursor-moves-stop-at-edges"></a>

## ❌ VT52 arrow commands move one step and stop at the edge

The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. At the edge of the screen the cursor simply stays put, so a program can push it against an edge without wrapping or scrolling.

**What you should see:** A plus sign marks the middle of a small cross; the letters U, D, R and L cover the dots directly above, below, right and left of it, each written after one VT52 move from the plus sign. The letter E covers the dot in the top-right corner of the screen: it was moved up and right three times each from row 2, column 78, more than there was room for. When the moves do nothing, the letters pile up on the plus sign; when they do not stop at the edge, E is missing from its corner.

![VT52 arrow commands move one step and stop at the edge on Rio in an isolated X11 window (test demo)](../media/1f/1f57a060de492367cc07cf79f29934c1a09dc9dc2056cd82d7fe433c7f8a2545.png)

**What went wrong**

- Test *up*: expected the terminal to report the cursor at row 9, column 10; it reported row 1, column 3
- Test *down*: expected the terminal to report the cursor at row 11, column 10; it reported row 1, column 3
- Test *right*: expected the terminal to report the cursor at row 10, column 11; it reported row 1, column 3
- Test *left*: expected the terminal to report the cursor at row 10, column 9; it reported row 2, column 3
- Test *top-left-edge*: expected the terminal to report the cursor at row 1, column 1; it reported row 3, column 1
- Test *bottom-right-edge*: expected the terminal to report the cursor at row 24, column 80; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 1, column 80; it reported row 12, column 9

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/cursor-moves-stop-at-edges/README.md)

<sub>`dec-vt52/cursor/cursor-moves-stop-at-edges` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/cursor-moves-stop-at-edges#up` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#down` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#right` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#left` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#top-left-edge` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#bottom-right-edge` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#up`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#down`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#right`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#left`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#top-left-edge`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#bottom-right-edge`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-h-homes-cursor"></a>

## ❌ The VT52 home command

The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. Programs written for it use it before redrawing the screen.

**What you should see:** The letter H covers the dot in the top-left corner: it was written after the VT52 home command, sent with the cursor near the bottom of the screen. When the command is ignored, H appears near the bottom instead and the dot stays visible.

![The VT52 home command on Rio in an isolated X11 window (test demo)](../media/22/225597b6065a937cbdeaf5e0dc9079f9f27e0d1d53c23e04fb043797222ec12e.png)

**What went wrong**

- Test *from-middle*: expected the terminal to report the cursor at row 1, column 1; it reported row 12, column 40
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 20, column 58

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-h-homes-cursor/README.md)

<sub>`dec-vt52/cursor/esc-h-homes-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-h-homes-cursor#from-middle` ❌, `dec-vt52/cursor/esc-h-homes-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#from-middle`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ❌ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on Rio in an isolated X11 window (test demo)](../media/40/40ca4a12f861ee571f77052c11c11465575f91f6a19c1d36afc7adedb83b068e.png)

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

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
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

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.

</details>

<a id="dec-vt52-cursor-esc-i-moves-cursor-up"></a>

## ❌ The VT52 reverse line feed moves up a row

The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping.

**What you should see:** The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot.

![The VT52 reverse line feed moves up a row on Rio in an isolated X11 window (test demo)](../media/4b/4ba90a5862720637fd0557ad63ff6b91c27d441ce9e83bb664a5307354818ce4.png)

**What went wrong**

- Test *one-line*: expected the terminal to report the cursor at row 9, column 10; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 9, column 20; it reported row 10, column 33

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-i-moves-cursor-up/README.md)

<sub>`dec-vt52/cursor/esc-i-moves-cursor-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-i-moves-cursor-up#one-line` ❌, `dec-vt52/cursor/esc-i-moves-cursor-up#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#one-line`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-j-erases-to-end-of-screen"></a>

## ❌ The VT52 erase to the end of the screen

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

**What you should see:** Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

*No screenshot was captured for this behaviour in this run.*

![The VT52 erase to the end of the screen on Rio in an isolated X11 window (test demo)](../media/13/13076ca5dfad7acfd464e050d7fed7b7c937db380701eb7bf57c44006ccba973.png)

**What went wrong**

- Test *erases*: expected row 5 to read “abcdefghi”; row 5 read “abcdefghijkl”; expected row 6 to read “”; row 6 read “gone$)”
- Test *cursor-stays*: expected the terminal to report the cursor at row 5, column 10; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 9, column 40; it reported row 4, column 71

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md)

<sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen` · status draft · tests `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases` ❌, `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays` ❌, `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T075851Z-2f21`, primary cold run of a paired acquisition, recorded 2026-12-20T07:58:51Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 75cfe5bad1f0b3f69db526ce0f902e7c120dd8e9f85b028b18c969abac04c422.
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-k-erases-to-end-of-line"></a>

## ❌ The VT52 erase to the end of the line

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

**What you should see:** Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

*No screenshot was captured for this behaviour in this run.*

![The VT52 erase to the end of the line on Rio in an isolated X11 window (test demo)](../media/8c/8c5ad658ecdb1c5ca65e8ff04505944675b5c1fc5bab175c5933f9335f9befdb.png)

**What went wrong**

- Test *erases*: expected row 5 to read “abcdefghi”; row 5 read “abcdefghijkl”; expected row 6 to read “keep”; row 6 read “keep$)”
- Test *cursor-stays*: expected the terminal to report the cursor at row 5, column 10; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 6, column 40; it reported row 8, column 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/erase/esc-k-erases-to-end-of-line/README.md)

<sub>`dec-vt52/erase/esc-k-erases-to-end-of-line` · status draft · tests `dec-vt52/erase/esc-k-erases-to-end-of-line#erases` ❌, `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays` ❌, `dec-vt52/erase/esc-k-erases-to-end-of-line#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T075851Z-2f21`, primary cold run of a paired acquisition, recorded 2026-12-20T07:58:51Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 75cfe5bad1f0b3f69db526ce0f902e7c120dd8e9f85b028b18c969abac04c422.
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#erases`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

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

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.

</details>

<a id="dec-vt52-reports-esc-z-identifies-as-vt52"></a>

## ❌ Identifying VT52 compatibility mode

A program can ask whether a terminal is using the older VT52 commands. A VT100 in that compatibility mode answers with a fixed three-character code. A physical VT52 has a different identifier.

**What you should see:** The terminal was switched to VT52 commands and asked to identify itself. The line "Terminal answered:" shows ESC / Z, matching the correct compatibility-mode answer printed above it. "(no answer)" or a different code does not match the VT100's VT52-mode reply.

![Identifying VT52 compatibility mode on Rio in an isolated X11 window (test demo)](../media/ae/aeffd6d872d4396b8db95a704c03b10c0742a825b2c18b448a724af90585393e.png)

**What went wrong**

- Test *answered*: expected an answer like `ESC / Z`; it answered `ESC [ ? 6 2 ; 4 ; 6 ; 2 2 ; 5 2 c`
- Test *demo*: expected an answer like `ESC / Z`; it answered `ESC [ ? 6 2 ; 4 ; 6 ; 2 2 ; 5 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/reports/esc-z-identifies-as-vt52/README.md)

<sub>`dec-vt52/reports/esc-z-identifies-as-vt52` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/reports/esc-z-identifies-as-vt52#answered` ❌, `dec-vt52/reports/esc-z-identifies-as-vt52#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#answered`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-scroll-esc-i-at-top-scrolls-down"></a>

## ❌ The VT52 reverse line feed scrolls back at the top

On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. Programs use it to scroll back through text.

**What you should see:** The top row is empty except for an S written there after the scroll, and the line "was on row 1" now sits on row 2, "was on row 2" on row 3. When the command does not scroll, the title and those lines stay where they were and S overwrites the title's first letter.

![The VT52 reverse line feed scrolls back at the top on Rio in an isolated X11 window (test demo)](../media/53/53c688f3d99a3268b6fc5c8c2407d9fcb82b8e8c361e3f47bbb1d44c306c8e9c.png)

**What went wrong**

- Test *scrolls*: expected the terminal to report the cursor at row 1, column 1; it reported row 2, column 5
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 4, column 48

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md)

<sub>`dec-vt52/scroll/esc-i-at-top-scrolls-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls` ❌, `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T003506Z-1dec`, primary cold run of a paired acquisition, recorded 2026-12-19T00:35:06Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Rio in an isolated X11 window (test demo)](../media/04/0421e610ee021cfae94f1fa51c03f7afcfec41f061486fadd311269a1daa6a76.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-zero-parameter-means-one"></a>

## ✅ A zero row or column in a cursor jump means 1

DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this.

**What you should see:** On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![A zero row or column in a cursor jump means 1 on Rio in an isolated X11 window (test demo)](../media/de/de23e80a96e4f8cb50d887159eea0e201104ae1efa5b5281b6b88058305a51f1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-zero-parameter-means-one/README.md)

<sub>`dec-vt100/cursor/cup-zero-parameter-means-one` · status verified · tests `dec-vt100/cursor/cup-zero-parameter-means-one#both-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#line-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#column-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T014840Z-ac81`, primary cold run of a paired acquisition, recorded 2026-12-19T01:48:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ⏸️ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Cursor reports inside a scrolling region (origin mode)”](#dec-vt100-reports-cpr-honours-origin-mode), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ⏸️, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ⏸️, `dec-vt100/cursor/cup-honours-origin-mode#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T014840Z-ac81`, primary cold run of a paired acquisition, recorded 2026-12-19T01:48:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.

</details>

<a id="dec-vt100-cursor-cuu-stops-at-top-margin"></a>

## ❌ Moving the cursor up stops at the top of the scrolling region

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Moving the cursor up stops at the top of the scrolling region on Rio in an isolated X11 window (test demo)](../media/98/98d4a559f37ab7f230014e7cd7003bb6839effd81ad9e5d6e97a4d7d83343177.png)

**What went wrong**

- Test *inside-region*: expected the terminal to report the cursor at row 5, column 7; it reported row 1, column 7
- Test *demo*: expected the terminal to report the cursor at row 8, column 10; it reported row 1, column 10

One behaviour on this card relies on this one and was not scored: [How long a full reset keeps the terminal from answering](#dec-vt100-reset-ris-reply-timing).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

<sub>`dec-vt100/cursor/cuu-stops-at-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuu-stops-at-top-margin#inside-region` ❌, `dec-vt100/cursor/cuu-stops-at-top-margin#screen-top` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#above-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T014840Z-ac81`, primary cold run of a paired acquisition, recorded 2026-12-19T01:48:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

## ❌ Moving the cursor down stops at the bottom of the scrolling region

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Moving the cursor down stops at the bottom of the scrolling region on Rio in an isolated X11 window (test demo)](../media/92/92f7343e4403a66216ebfa332ac19e21d956883d432141ecb40bb4a690a2c3e5.png)

**What went wrong**

- Test *inside-region*: expected the terminal to report the cursor at row 10, column 7; it reported row 16, column 7
- Test *demo*: expected the terminal to report the cursor at row 14, column 10; it reported row 24, column 10

2 behaviours on this card rely on this one and were not scored: [A scrolling region must be at least two rows](#dec-vt100-scroll-decstbm-rejects-single-line-region), [Leaving out the region's limits means the whole screen](#dec-vt100-scroll-decstbm-defaults-to-full-screen).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

<sub>`dec-vt100/cursor/cud-stops-at-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cud-stops-at-bottom-margin#inside-region` ❌, `dec-vt100/cursor/cud-stops-at-bottom-margin#screen-bottom` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#below-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T014840Z-ac81`, primary cold run of a paired acquisition, recorded 2026-12-19T01:48:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuf-stops-at-right-margin"></a>

## ✅ Moving the cursor right stops at the right edge

When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. Programs use this to reach the right edge without knowing how wide the screen is.

**What you should see:** The letters A and B sit in the last column of rows 5 and 7, at the far right, each at the end of the arrow that points to its place. A was moved right 200 columns from the start of its row, B 40 columns from column 60. When the cursor wraps instead of stopping, the letters land at the start of rows 6 and 8, under the arrows.

![Moving the cursor right stops at the right edge on Rio in an isolated X11 window (test demo)](../media/2f/2ffe10e343559029a1d098d8e304bf3aee28be746e5840424c9c5a9a33e84389.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cuf-stops-at-right-margin/README.md)

<sub>`dec-vt100/cursor/cuf-stops-at-right-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuf-stops-at-right-margin#demo` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#from-start-of-line` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#near-the-edge` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cub-stops-at-left-margin"></a>

## ✅ Moving the cursor left stops at the left edge

When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. Programs rely on this to return to the start of a line without counting.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was moved left 99 columns from column 40, B 3 columns from column 2. When the cursor wraps back instead of stopping, a letter lands at the end of the row above and its dot stays visible.

![Moving the cursor left stops at the left edge on Rio in an isolated X11 window (test demo)](../media/5c/5c7dac80ae81199774e48cc49f23eb54abd6b0bb8ac7218c6a1964cc5ad8a88b.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cub-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/cub-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cub-stops-at-left-margin#demo` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#far-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#just-past-the-edge` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-treat-zero-as-one"></a>

## ✅ A cursor move of zero steps moves one step

DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. Software written for DEC terminals sometimes sends 0, and on a terminal that reads it literally the cursor would not move at all.

**What you should see:** A plus sign marks the middle of a small cross on row 10. The letters U, D, R and L cover the dots directly above, below, right and left of it: each was written after moving the cursor 0 steps from the plus sign. When 0 means no movement, the letters all land on the plus sign itself (only the last, L, stays visible there) and the four dots remain.

![A cursor move of zero steps moves one step on Rio in an isolated X11 window (test demo)](../media/56/5636f9db72283cc11b5dd5a73b4d69472a1d4e4429eab52c0d941a51c1e19955.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md)

<sub>`dec-vt100/cursor/cursor-moves-treat-zero-as-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cursor-moves-treat-zero-as-one#demo` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuu-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cud-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuf-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cub-zero` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-never-scroll"></a>

## ✅ Moving the cursor never scrolls the screen

Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. Only line feeds and the index commands scroll; full-screen programs depend on this to move around without disturbing what is drawn.

**What you should see:** The title stays on the top row and the line "bottom row: this text must stay on row 24" stays on the bottom row, with the letters T and B covering the dots that mark where the cursor ended after moving 5 rows up from the top and 5 rows down from the bottom. When cursor movement scrolls, the title or the bottom line moves off its row and a blank row appears.

*No screenshot was captured for this behaviour in this run.*

![Moving the cursor never scrolls the screen on Rio in an isolated X11 window (test demo)](../media/79/79e1f6a4efe80b557663c9ab2fff4a3dd8cc738376d8bdd995d2723e65eefa61.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-never-scroll/README.md)

<sub>`dec-vt100/cursor/cursor-moves-never-scroll` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-bs-stops-at-left-margin"></a>

## ✅ Backspace in the first column stays put

Backspace moves the cursor one place to the left. In the first column there is nowhere to go, so a DEC terminal leaves the cursor where it is instead of jumping to the end of the line above; programs that send extra backspaces to be sure they reached the start of a line depend on it.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was written after five backspaces from column 3, B after three backspaces from column 1. When backspace wraps to the line above, a letter turns up at the end of the row above its dot and the dot stays visible.

![Backspace in the first column stays put on Rio in an isolated X11 window (test demo)](../media/19/192c3872153ae973242670001cf3d8f2f390f90a53ab2db9fe99d1796ff4e39a.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/bs-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/bs-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/bs-stops-at-left-margin#demo` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#at-column-one` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#several-past-the-edge` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-vt-and-ff-act-as-line-feed"></a>

## ✅ Vertical tab and form feed act as a line feed

Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. A DEC terminal simply moves the cursor down one row for each of them, as for an ordinary line feed, so text meant for a printer still comes out readable on the screen.

**What you should see:** The letters V and F cover the dots on rows 6 and 9, column 20: each was written after one vertical tab or form feed sent from the row above, column 20. The legend stays on screen. When form feed clears the screen, everything above F disappears; when either control jumps elsewhere, its letter lands on another row and its dot stays visible.

![Vertical tab and form feed act as a line feed on Rio in an isolated X11 window (test demo)](../media/a3/a3a9ce57914e15fd9308f3a16dd8919bd6c6852dfd2591679b69e044a2a615c2.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md)

<sub>`dec-vt100/cursor/vt-and-ff-act-as-line-feed` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#vt` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-cursor-position"></a>

## ✅ Saving and restoring the cursor position

A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly.

**What you should see:** The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write "far away". When restoring fails, A appears right after "far away" in the bottom-right corner, or at the top-left corner, and the dot stays visible.

![Saving and restoring the cursor position on Rio in an isolated X11 window (test demo)](../media/2b/2bebed837053744e96a8ba44c78bbddb530109f3cff468cc394327b5d7cd2ebc.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-cursor-position/README.md)

<sub>`dec-vt100/cursor/decsc-saves-cursor-position` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-cursor-position#demo` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#restores-position` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#after-writing` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ❔ Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

![Saving and restoring the text style on Rio in an isolated X11 window (test restores-plain)](../media/ab/abdd0f5ccdcc7311456d7aae710337c1c9e107b3e080ee321fc7db431d63f5aa.png)

![Saving and restoring the text style on Rio in an isolated X11 window (test restores-plain)](../media/c8/c86623ea409a079e9b2b7fdd04bcd3632bd6ce80cfa35cc361dc66ec7901f638.png)

![Saving and restoring the text style on Rio in an isolated X11 window (test restores-plain)](../media/c8/c86623ea409a079e9b2b7fdd04bcd3632bd6ce80cfa35cc361dc66ec7901f638.png)

![Saving and restoring the text style on Rio in an isolated X11 window (test restores-plain)](../media/ab/abdd0f5ccdcc7311456d7aae710337c1c9e107b3e080ee321fc7db431d63f5aa.png)

![Saving and restoring the text style on Rio in an isolated X11 window (test restores-reverse)](../media/7d/7d27d2539a9bbe787a53094f4771613fea5b0feeac5eada108276649b0bfa06c.png)

![Saving and restoring the text style on Rio in an isolated X11 window (test restores-reverse)](../media/96/968e9f737deff93fe98b7adf92d0548e37071f55f92b5ba7344cd47009bcb9a4.png)

![Saving and restoring the text style on Rio in an isolated X11 window (test restores-reverse)](../media/96/968e9f737deff93fe98b7adf92d0548e37071f55f92b5ba7344cd47009bcb9a4.png)

![Saving and restoring the text style on Rio in an isolated X11 window (test restores-reverse)](../media/7d/7d27d2539a9bbe787a53094f4771613fea5b0feeac5eada108276649b0bfa06c.png)

![Saving and restoring the text style on Rio in an isolated X11 window (test demo)](../media/bf/bf829924150e218cb73084d333063c272a54cd3becb7b7aae1ec11f693e0429e.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

- Test *restores-blink*: No screen checksum or cell attributes were available. A picture alone cannot establish the stored text style.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink` ❔, `dec-vt100/cursor/decsc-saves-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T183004Z-9d19`, primary cold run of a paired acquisition, recorded 2026-12-22T18:30:04Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5bf97002c8b3f80bd404831823710c75598204797953c9ce56fec3546e33bbb5.
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain`: Readback: screen grid attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse`: Readback: screen grid attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ⏸️ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Cursor jumps inside a scrolling region (origin mode)”](#dec-vt100-cursor-cup-honours-origin-mode), which came out unobservable on this terminal, so its own checks could not be trusted and were not scored.

That in turn relies on [“Cursor reports inside a scrolling region (origin mode)”](#dec-vt100-reports-cpr-honours-origin-mode), which came out fail on this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set` ⏸️, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ⏸️, `dec-vt100/cursor/decsc-saves-origin-mode#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.

</details>

<a id="dec-vt100-erase-ed-leaves-cursor-in-place"></a>

## ✅ Erasing part of the screen leaves the cursor where it is

A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. The cursor does not move, so the program can carry on writing at the same place.

**What you should see:** The rows above row 8 and the start of row 8 were erased, then the letter B was written: it sits right after the arrow on row 8. Rows 9 to 15 still show their x's. Everything after row 16, column 40 was erased, then A was written: it sits right after the arrow on row 16. When an erase moves the cursor, B or A appears somewhere else, often in a corner.

![Erasing part of the screen leaves the cursor where it is on Rio in an isolated X11 window (test demo)](../media/67/67a5d16dbe1a7c4a8cc71a7dab2e8abf49825da03005023f42762d49d5346032.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-leaves-cursor-in-place#demo` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-default` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-zero` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-one` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-two-leaves-cursor-in-place"></a>

## ✅ Clearing the whole screen does not move the cursor

Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. Some other terminals (the IBM PC's ANSI.SYS, for one) do move it home, so a program that relies on either behaviour can draw in the wrong place.

**What you should see:** The screen was full of x's and was cleared while the cursor was on row 12, column 40; then the letter A was written. A sits right after the arrow on row 12. When clearing moves the cursor home, A appears in the top-left corner (overwriting the title's first letter) and nothing follows the arrow.

![Clearing the whole screen does not move the cursor on Rio in an isolated X11 window (test demo)](../media/d5/d5d5c3ebaf3fa85f064673e357a8c99dc493348d79ec0d831a8862114e7bcd01.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-two-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#mid-screen` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#last-line` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-el-leaves-cursor-in-place"></a>

## ✅ Erasing part of a line leaves the cursor where it is

A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. The cursor stays where it was, so the program can write straight away.

**What you should see:** Rows 6, 8 and 10 were full of x's. On row 6 everything from column 40 on was erased, on row 8 everything up to column 40, and row 10 completely, each time with the cursor on column 40; then A, B and C were written. A follows the remaining x's on row 6; B and C sit right after their arrows on rows 8 and 10. When an erase moves the cursor, the letter appears at the start or end of its row instead.

![Erasing part of a line leaves the cursor where it is on Rio in an isolated X11 window (test demo)](../media/fc/fc752b954132f50911e911fa3fb8c62e82d476a0a40f5a840b9d80642b1b024a.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/el-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/el-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/el-leaves-cursor-in-place#demo` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-zero` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-one` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-two` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

## ✅ Arrow keys switch their reports

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Arrow keys switch their reports on Rio in an isolated X11 window (test demo)](../media/c2/c2eb370c6597316b44c39f81610793a35327c529f787bf6e702da65731f71830.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

<sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding` · status draft · tests `dec-vt100/keyboard/decckm-selects-cursor-encoding#scored` ✅, `dec-vt100/keyboard/decckm-selects-cursor-encoding#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpam-selects-application-keypad"></a>

## ❌ The keypad can send application reports

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. They send short escape reports instead of a number and carriage return.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad can send application reports on Rio in an isolated X11 window (test demo)](../media/a2/a2a134b29c4ac3d6f40cc7189c20681c40b90751af1ec226f29a9d1ed7b22e2d.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC O q`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `ESC O q`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/keyboard/deckpam-selects-application-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpam-selects-application-keypad` · status draft · tests `dec-vt100/keyboard/deckpam-selects-application-keypad#scored` ❌, `dec-vt100/keyboard/deckpam-selects-application-keypad#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#scored`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#demo`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpnm-restores-numeric-keypad"></a>

## ❌ The keypad returns to numbers

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad returns to numbers on Rio in an isolated X11 window (test demo)](../media/ca/ca8f57ef3947282d92dfc794a72402b012a5eccca3387b5f8f01ca05757dc39a.png)

**What went wrong**

- Test *scored*: expected the terminal to send `1`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `1`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpnm-restores-numeric-keypad` · status draft · tests `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored` ❌, `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Exact check for test `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored`: expected `(:INPUT (:BYTES 49))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Exact check for test `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo`: expected `(:INPUT (:BYTES 49))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on Rio in an isolated X11 window (test demo)](../media/50/50ba43d81305e6fbb5a8c8700e31745a5ba01f254568550e6404c49f119b7332.png)

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 60
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

One behaviour on this card relies on this one and was not scored: [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdhl-halves-line-width"></a>

## ❌ Double-height lines hold half as many characters

A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. Each of those rows holds only half as many characters as an ordinary line.

**What you should see:** Rows 5 and 6 together show "BIG" in double-height letters (the top halves on row 5, the bottom halves on row 6), each row ending in half of a big Z at the right edge of the screen. When double height is not supported, "BIG" appears twice in ordinary letters and each Z sits in column 40, the middle of the screen.

![Double-height lines hold half as many characters on Rio in an isolated X11 window (test demo)](../media/61/618a625c499b873c3563c6637513d2ee3963753399c9152ca6e45aea18adadfc.png)

**What went wrong**

- Test *top-half*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *bottom-half*: expected the terminal to report the cursor at row 6, column 40; it reported row 6, column 80
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdhl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdhl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdhl-halves-line-width#top-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#bottom-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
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

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ❌ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on Rio in an isolated X11 window (test demo)](../media/14/14b60656f25071c5dc23ed813d1dfc56cc431bdba76552381c0114dfaf331622.png)

**What went wrong**

- Test *set-gives-132*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 7, column 132; it reported row 7, column 80

One behaviour on this card relies on this one and was not scored: [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ❌, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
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

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ⏸️, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ⏸️, `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ⏸️, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.

</details>

<a id="dec-vt100-modes-lnm-applies-to-vt-and-ff"></a>

## ❌ New-line mode also applies to vertical tab and form feed

On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. The terminal treats vertical tab and form feed as line feeds, so in this mode they too go to the start of the next line.

**What you should see:** The letters V and F cover the dots at the start of rows 6 and 9: each was written after one vertical tab or form feed sent from column 30 of the row above, with new-line mode on. When new-line mode does not apply to them, the letters land in column 30 of those rows and the dots stay visible.

![New-line mode also applies to vertical tab and form feed on Rio in an isolated X11 window (test demo)](../media/f5/f594ec8664f17ea922412b84cd5c9fc65279cc8875a3a7bfd3809e3dc54785a3.png)

**What went wrong**

- Test *vt*: expected the terminal to report the cursor at row 6, column 1; it reported row 6, column 10
- Test *ff*: expected the terminal to report the cursor at row 6, column 1; it reported row 6, column 10
- Test *demo*: expected the terminal to report the cursor at row 6, column 1; it reported row 6, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md)

<sub>`dec-vt100/modes/lnm-applies-to-vt-and-ff` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/lnm-applies-to-vt-and-ff#vt` ❌, `dec-vt100/modes/lnm-applies-to-vt-and-ff#ff` ❌, `dec-vt100/modes/lnm-applies-to-vt-and-ff#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decscnm-is-a-mode"></a>

## ❌ Switching the whole screen to dark-on-light

A DEC terminal can turn its whole screen to dark letters on a light background and back. Programs use it as a visual bell, flashing the screen instead of beeping. This checks that the terminal keeps track of the setting; how the screen actually looks is checked from the pictures.

**What you should see:** The whole screen is light with dark letters, and the text says so. When the screen stays dark with light letters, the setting was ignored.

![Switching the whole screen to dark-on-light on Rio in an isolated X11 window (test demo)](../media/35/359c53b7d4ac660324aed7cf057cb1eda9faed7d01c3bba6a71036d6c8fbcb6e.png)

**What went wrong**

- Test *set*: expected the terminal to report mode `?5` as set; it said it does not recognise that mode
- Test *reset*: expected the terminal to report mode `?5` as reset; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/decscnm-is-a-mode/README.md)

<sub>`dec-vt100/modes/decscnm-is-a-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/decscnm-is-a-mode#set` ❌, `dec-vt100/modes/decscnm-is-a-mode#reset` ❌, `dec-vt100/modes/decscnm-is-a-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Exact check for test `dec-vt100/modes/decscnm-is-a-mode#set`: expected `(:MODE (:DEC 5) :SET)`; observed `(:MODE (:DEC 5) :NOT-RECOGNISED 0)`
- Exact check for test `dec-vt100/modes/decscnm-is-a-mode#reset`: expected `(:MODE (:DEC 5) :RESET)`; observed `(:MODE (:DEC 5) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decanm-reset-enters-vt52-mode"></a>

## ❌ Switching to the older VT52 command set

A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. After the switch, a VT52 command such as "cursor up" is obeyed; switching back restores the normal commands.

**What you should see:** The letter A covers the dot on row 8, column 20. It was written after the switch to VT52 commands, two VT52 "cursor up" commands from row 10, and the switch back. When the switch is ignored, the VT52 commands do nothing and A lands on row 10, under the dot; stray characters may also appear there.

![Switching to the older VT52 command set on Rio in an isolated X11 window (test demo)](../media/6b/6b07a4bcf9989f0324bcb2b2b440fc2be9bc11ff541e01f66c74204c3fda24c8.png)

**What went wrong**

- Test *esc-a-moves-up*: expected the terminal to report the cursor at row 8, column 10; it reported row 10, column 10
- Test *demo*: expected the terminal to report the cursor at row 8, column 20; it reported row 10, column 20

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/decanm-reset-enters-vt52-mode/README.md)

<sub>`dec-vt100/modes/decanm-reset-enters-vt52-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up` ❌, `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up`: reprobed after DECSCL: level 2
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decscnm-reverses-screen"></a>

## ❔ Reversing the screen colours

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**What you should see:** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Reversing the screen colours on Rio in an isolated X11 window (test scored)](../media/60/603409808a96133652b6f103d38a6386b711cb6d31b9994a0c7bb388ad55dfa3.png)

![Reversing the screen colours on Rio in an isolated X11 window (test demo)](../media/60/603409808a96133652b6f103d38a6386b711cb6d31b9994a0c7bb388ad55dfa3.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test needs two independent captures that can be checked against the terminal’s original text and background colours.
- Test *demo*: The test needs two independent captures that can be checked against the terminal’s original text and background colours.

[Compare with the original](../../library/dec-vt100/rendering/decscnm-reverses-screen/README.md)

<sub>`dec-vt100/rendering/decscnm-reverses-screen` · status draft · tests `dec-vt100/rendering/decscnm-reverses-screen#scored` incomparable, `dec-vt100/rendering/decscnm-reverses-screen#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❌ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

![A line of wider letters on Rio in an isolated X11 window (test scored)](../media/38/387c50b39404239c433669809a86c4cf96a5b3d85e553307742bd1617367bbf3.png)

![A line of wider letters on Rio in an isolated X11 window (test demo)](../media/38/387c50b39404239c433669809a86c4cf96a5b3d85e553307742bd1617367bbf3.png)

**What went wrong**

- Test *scored*: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.
- Test *demo*: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.

**Why this could not be scored**

- Test *glyph*: The test needs a calibrated UTF-8 screenshot with a whole number of pixels per cell. This run had no such capture.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#scored` ❌, `dec-vt100/rendering/decdwl-doubles-glyph-width#demo` ❌, `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#scored`: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#demo`: Row 8 repeats the normal line on row 6 pixel for pixel. Its letters should be twice as wide.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ❌ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

![Two rows make one tall line on Rio in an isolated X11 window (test scored)](../media/29/29519195207f42b4595f09a5c275be6e9055ad09e7152292e5b288f379dde1de.png)

![Two rows make one tall line on Rio in an isolated X11 window (test demo)](../media/29/29519195207f42b4595f09a5c275be6e9055ad09e7152292e5b288f379dde1de.png)

**What went wrong**

- Test *scored*: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.
- Test *demo*: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.

**Why this could not be scored**

- Test *glyph*: The test needs a calibrated UTF-8 screenshot with a whole number of pixels per cell. This run had no such capture.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#scored` ❌, `dec-vt100/rendering/decdhl-draws-two-halves#demo` ❌, `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#scored`: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#demo`: Rows 8 and 9 each repeat the normal line on row 6 pixel for pixel. They should form one line twice as wide and tall.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ❌ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

Screen measurements for test home-of-region <img src="../media/02/02f96fe8ad3d08d4af5a41882b9bfb61e8e9fd85853892e20d73cbb67851a6b6.png" alt="cursor on a space" width="240"> <img src="../media/41/4147cf702720173af7c9ba2a2a54a015c22513994f6ebc37c725cae3489ca0f8.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="before reading the screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="after reading the screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/75/75b33dbbfa888ce6d44281ee2c45a03b7a46ae48f52fb8daab8a4726ee9cadf0.png" alt="cursor on a space" width="240"> <img src="../media/d7/d7032e3ec253d7fe506ed7ffcbfe1dda853e10a4143bff09a986378775147533.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="before reading the screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="after reading the screen" width="240">

![Cursor reports inside a scrolling region (origin mode) on Rio in an isolated X11 window (test demo)](../media/a5/a5d22b402c8fd10c6fa4c7e5f7c069e790c9f1854ece537b3427eaa2a35ad052.png)

**What went wrong**

- Test *home-of-region*: expected the cursor at row 5, column 1; the cursor was at row 1, column 1
- Test *after-margin-clamp*: expected the cursor at row 5, column 1; the cursor was at row 1, column 1
- Test *after-relative-motion*: expected the terminal to report the cursor at row 3, column 4; it reported row 7, column 4
- Test *demo*: expected an answer like `ESC [ 3 ; 4 R`; it answered `ESC [ 7 ; 4 R`

3 behaviours on this card rely on this one and were not scored: [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode), [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode), [Setting a scrolling region with origin mode on sends the cursor to the top of the region](#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ❌, `dec-vt100/reports/cpr-honours-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT102

Asked what kind of device it is, a VT102 answers with the code for a VT102. Programs use the answer to tell a VT102 from a VT100, and so to know they can use the VT102's extra editing functions: deleting characters, inserting and deleting lines, and insert mode.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 6 c, matching the correct answer printed below it. A VT100-style answer such as ESC \[ ? 1 ; 2 c, or any other code, means the terminal is not identifying as a VT102.

![Identifying as a VT102 on Rio in an isolated X11 window (test demo)](../media/28/286dfc4e6623a0ebda508a25a4aa3dcd05d451feacd5eac206de6bfbe4451d8e.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 6 2 ; 4 ; 6 ; 2 2 ; 5 2 c`
- Test *demo*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 6 2 ; 4 ; 6 ; 2 2 ; 5 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt102)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt102 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-reply-timing"></a>

## ⏸️ How long a full reset keeps the terminal from answering

A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. This check measures that pause. It resets the terminal, asks for the cursor position on a fixed timetable, notes when the first answer comes back and counts every answer. It then waits for a quiet line before reading the screen state once. The same timetable without the reset is the comparison. This is a measurement for the test suite's own use, not a conformance check.

**What you should see:** The top rows explain the check: rows 5 to 10 were a scrolling region with origin mode on, then the terminal was fully reset and left alone for ten seconds before it was asked three times where its cursor was. Row 15 is empty: a line written there before the reset was erased by it. The bottom row starts with the letter A, written after a jump to row 99, and after a gap reads "&lt;- A belongs here". If an answer is missing or the jump does not reach the bottom row, the check stops before the picture is taken and reports why, including how long the terminal stayed silent.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Moving the cursor up stops at the top of the scrolling region”](#dec-vt100-cursor-cuu-stops-at-top-margin), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/reset/ris-reply-timing/README.md)

<sub>`dec-vt100/reset/ris-reply-timing` · status draft · tests `dec-vt100/reset/ris-reply-timing#immediate-control` ⏸️, `dec-vt100/reset/ris-reply-timing#immediate` ⏸️, `dec-vt100/reset/ris-reply-timing#delayed-control` ⏸️, `dec-vt100/reset/ris-reply-timing#delayed` ⏸️, `dec-vt100/reset/ris-reply-timing#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.

</details>

<a id="dec-vt100-reset-ris-resets-margins-and-origin-mode"></a>

## ✅ A full reset removes the scrolling region

The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. Settings the user chose in the terminal's setup screen (such as automatic wrapping and tab stops) come back from that setup, so they are not checked here.

**What you should see:** The screen was reset with a scrolling region (rows 5 to 10) and origin mode on; afterwards this explanation was drawn and the letter A written after a jump to row 99. A covers the dot at the start of the bottom row. When the region or origin mode survives the reset, A lands on row 10 or is mixed into the explanation, and the dot stays visible.

Screen measurements for test margins-and-origin <img src="../media/28/281c0644e3f46cbdd78d8ec482fd865a2818d2a39e37aa63b4909c1ec3e6a057.png" alt="cursor on a space" width="240"> <img src="../media/b0/b00dbd8aff9ccbb27b7d0aa88be4ec1a1baa0ab272fa5a7e46c50d3f36efd18e.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/17/178d5acfc247c115df31bf1561dac90f207812552e6bc41a648060029f86ef3d.png" alt="before reading the screen" width="240"> <img src="../media/17/178d5acfc247c115df31bf1561dac90f207812552e6bc41a648060029f86ef3d.png" alt="after reading the screen" width="240">

![A full reset removes the scrolling region on Rio in an isolated X11 window (test demo)](../media/81/81491491fdfe000984b65e810c4cf3da4c25d2b7795b3325baa10f6bdbf4247f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/ris-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-fills-screen-with-e"></a>

## ❌ The screen-alignment test pattern

DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. Terminal test suites use the same command to fill the screen quickly, so emulators are expected to support it.

**What you should see:** The whole screen is filled with the letter E, except for a box in the middle holding this explanation. A star sits in the top-left corner: it was written right after the pattern was drawn, so the cursor was at home. When the pattern is not supported, the screen is empty around the box; when the cursor stays where it was, the star is elsewhere.

*No screenshot was captured for this behaviour in this run.*

![The screen-alignment test pattern on Rio in an isolated X11 window (test demo)](../media/70/705dec05d957c9f77975853b7da4be18cbbae5d684e35cd3bc1c895e6d5a287e.png)

**What went wrong**

- Test *homes*: expected the terminal to report the cursor at row 1, column 1; it reported row 10, column 10
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 15, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reset/decaln-fills-screen-with-e/README.md)

<sub>`dec-vt100/reset/decaln-fills-screen-with-e` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/decaln-fills-screen-with-e#fills` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#homes` ❌, `dec-vt100/reset/decaln-fills-screen-with-e#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-resets-margins-and-origin-mode"></a>

## ❌ The test pattern also removes the scrolling region

Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. Test programs use the pattern as a quick way to start from a known screen, so the cursor rules afterwards must be the ordinary ones.

**What you should see:** The screen is full of E's except a box in the middle holding this explanation. The bottom-left corner shows the letter A instead of an E: before the pattern, rows 5 to 10 were a scrolling region with origin mode on, and A was written after a jump to row 99 once the pattern had been drawn. When the region or origin mode survives, A replaces an E at the start of row 10 instead and the bottom-left corner shows E.

![The test pattern also removes the scrolling region on Rio in an isolated X11 window (test demo)](../media/82/82919eaa29696669818259b15f768dfddaea6cb4d1bcd443d29b7935ba56ad03.png)

**What went wrong**

- Test *origin-mode-reset*: expected the terminal to report the cursor at row 24, column 1; it reported row 10, column 1
- Test *demo*: expected the terminal to report the cursor at row 24, column 1; it reported row 10, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/decaln-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reset/decaln-resets-margins-and-origin-mode#origin-mode-reset` ❌, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#margins-removed` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on Rio in an isolated X11 window (test demo)](../media/6f/6f0621ce81dfa022c5560b85a40732ae8312c8c701f95c7c83c3202b8888a488.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ⏸️ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Cursor reports inside a scrolling region (origin mode)”](#dec-vt100-reports-cpr-honours-origin-mode), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ⏸️, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T012338Z-31f1`, primary cold run of a paired acquisition, recorded 2026-12-19T01:23:38Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.

</details>

<a id="dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

## ⏸️ A scrolling region must be at least two rows

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Moving the cursor down stops at the bottom of the scrolling region”](#dec-vt100-cursor-cud-stops-at-bottom-margin), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

<sub>`dec-vt100/scroll/decstbm-rejects-single-line-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-rejects-single-line-region#one-line` ⏸️, `dec-vt100/scroll/decstbm-rejects-single-line-region#bottom-above-top` ⏸️, `dec-vt100/scroll/decstbm-rejects-single-line-region#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.

</details>

<a id="dec-vt100-scroll-decstbm-defaults-to-full-screen"></a>

## ⏸️ Leaving out the region's limits means the whole screen

When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. Sending it with no numbers at all is how programs switch the region off again before they exit.

**What you should see:** The letters A and B cover the dots on the bottom row and C covers the dot on row 10. Each was written after moving the cursor down 99 rows: after a region was cleared with no limits (A), after a region with only a top row, 5 (B), and after a region with only a bottom row, 10 (C). When a missing limit is not taken as the edge of the screen, a letter stops on an earlier row and its dot stays visible.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Moving the cursor down stops at the bottom of the scrolling region”](#dec-vt100-cursor-cud-stops-at-bottom-margin), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md)

<sub>`dec-vt100/scroll/decstbm-defaults-to-full-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-defaults-to-full-screen#no-parameters` ⏸️, `dec-vt100/scroll/decstbm-defaults-to-full-screen#top-only` ⏸️, `dec-vt100/scroll/decstbm-defaults-to-full-screen#bottom-only` ⏸️, `dec-vt100/scroll/decstbm-defaults-to-full-screen#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T010040Z-f680`, primary cold run of a paired acquisition, recorded 2026-12-19T01:00:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.

</details>

<a id="dec-vt100-scroll-ind-moves-down-one-line"></a>

## ✅ Index: moving down one row

With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. Later DEC terminals keep that column even with the setting on, but the VT100 is documented as an exception, so this check uses the setting off.

**What you should see:** The letters A and B cover the dots on rows 6 and 10, column 20: A was written after one index from row 5, B after two from row 8. When index does not move the cursor, the letters land on rows 5 and 8; when it also returns to the first column, they land at the start of the row.

![Index: moving down one row on Rio in an isolated X11 window (test demo)](../media/93/9379570d817191c729e0d4d534c1b74fb1a98eb6ed94d1d8d30f43a0b2a51139.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-moves-down-one-line/README.md)

<sub>`dec-vt100/scroll/ind-moves-down-one-line` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-moves-down-one-line#demo` ✅, `dec-vt100/scroll/ind-moves-down-one-line#one-step` ✅, `dec-vt100/scroll/ind-moves-down-one-line#two-steps` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-stays-on-bottom-margin"></a>

## ✅ Moving down at the bottom of the region keeps the cursor there

When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. This is how a terminal keeps showing new output at the bottom of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region, ending with 3 on row 10, the region's last row: each digit was written after an index at the bottom row, so the earlier ones moved up with the scroll. Nothing is below the lower bar. When the cursor leaves the region, the digits land below the lower bar.

![Moving down at the bottom of the region keeps the cursor there on Rio in an isolated X11 window (test demo)](../media/bb/bb54dd3171fdebc39a40c12644d79d0a5c8e4d7f238211b8de61d93f6606ba4d.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-stays-on-bottom-margin/README.md)

<sub>`dec-vt100/scroll/ind-stays-on-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-stays-on-bottom-margin#demo` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#ind` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#nel` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#lf` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#screen-bottom` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-scrolls-only-the-region"></a>

## ✅ Scrolling up moves only the rows of the scrolling region

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

*No screenshot was captured for this behaviour in this run.*

![Scrolling up moves only the rows of the scrolling region on Rio in an isolated X11 window (test demo)](../media/f1/f1aab5f6b5e069f6f85cfc1b1f16d93e61276f75f517fd8eb03269d754c6caf6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ind-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ind-scrolls-only-the-region#ind` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#lf` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#nel` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-stays-on-top-margin"></a>

## ✅ Moving up at the top of the region keeps the cursor there

Reverse index moves the cursor up one row. When the cursor is already on the first row of the scrolling region, the region's text scrolls down instead and the cursor stays on that first row, which is how programs insert a line at the top of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region going up to 3 on row 5, the region's first row: each was written after a reverse index on that row, so the earlier ones moved down with the scroll. Nothing is above the upper bar. When the cursor leaves the region, the digits land above the upper bar.

![Moving up at the top of the region keeps the cursor there on Rio in an isolated X11 window (test demo)](../media/f2/f263874a62d214bcc8054adca6bd3130c4757b8f263bd054495cb5052cd277dc.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ri-stays-on-top-margin/README.md)

<sub>`dec-vt100/scroll/ri-stays-on-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ri-stays-on-top-margin#demo` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#at-top-margin` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#screen-top` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-scrolls-only-the-region"></a>

## ✅ Scrolling down moves only the rows of the scrolling region

Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. Editors use it to scroll a window backwards while keeping their header and status line fixed.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them rows 5 and 6 are empty and "region row 5" to "region row 8" now sit on rows 7 to 10, because the region scrolled down twice. When the whole screen scrolls instead, the outside lines move down too; when nothing scrolls, the region still starts with "region row 5" on row 5.

*No screenshot was captured for this behaviour in this run.*

![Scrolling down moves only the rows of the scrolling region on Rio in an isolated X11 window (test demo)](../media/ff/ff17c90b6b6e77677732d7442d3b26f096e9d39b785ab15077c65f4b89c0e499.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ri-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ri-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-index-outside-region-never-scrolls"></a>

## ✅ Outside the scrolling region nothing scrolls

Once a scrolling region is set, only the region scrolls. If the cursor has been placed on a row outside the region, for example on a status line at the bottom, line feeds and reverse index move it but never scroll anything: at the edge of the screen the cursor simply stays put.

**What you should see:** The title stays on the top row and the line "bottom row: must stay on row 24" stays on the bottom row. The letter L covers the dot at the end of the bottom row (written after a line feed there) and R covers the dot at the end of the top row (written after a reverse index there). Two bars of = mark the region, rows 5 to 10, which must be unchanged. When the screen scrolls, the title or the bottom line moves and a letter lands one row away from its dot.

![Outside the scrolling region nothing scrolls on Rio in an isolated X11 window (test demo)](../media/19/1954d21532a305479e8d614b47ddc6b993ff398d0e9bbd35636996d39a385cf6.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/index-outside-region-never-scrolls/README.md)

<sub>`dec-vt100/scroll/index-outside-region-never-scrolls` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/index-outside-region-never-scrolls#lf-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ri-above-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#demo` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ind-below-region` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ❔ Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

![Text styles add up on Rio in an isolated X11 window (test separate-sgrs)](../media/9f/9f6fc447e0d061fe4e03dcabdd8b2a78ec370bae565a72de0bf4fa18b4ea7cf4.png)

![Text styles add up on Rio in an isolated X11 window (test separate-sgrs)](../media/6d/6dd3b0d9861e25af2ab201353b5b200a77d0ee2b9f5c3fb7d85d3e5907e9c966.png)

![Text styles add up on Rio in an isolated X11 window (test separate-sgrs)](../media/6d/6dd3b0d9861e25af2ab201353b5b200a77d0ee2b9f5c3fb7d85d3e5907e9c966.png)

![Text styles add up on Rio in an isolated X11 window (test separate-sgrs)](../media/9f/9f6fc447e0d061fe4e03dcabdd8b2a78ec370bae565a72de0bf4fa18b4ea7cf4.png)

![Text styles add up on Rio in an isolated X11 window (test demo)](../media/c7/c7cbd9e19de342fa2cdb130fa18690c339e67b7a909243d1e0d9a7ef9eeed944.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

- Test *one-sgr*: No screen checksum or cell attributes were available. A picture alone cannot establish the stored text style.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status verified-provisional · tests `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ✅, `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ❔, `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T183004Z-9d19`, primary cold run of a paired acquisition, recorded 2026-12-22T18:30:04Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5bf97002c8b3f80bd404831823710c75598204797953c9ce56fec3546e33bbb5.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/sgr-attributes-combine#one-sgr`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/sgr-attributes-combine#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ✅ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![A text style stays on when the cursor moves on Rio in an isolated X11 window (test after-cr-lf)](../media/e5/e58814e9c58e59d06fb120b72b6bb6bd4c0d381e90c8e4554cb8a32ac07e8665.png)

![A text style stays on when the cursor moves on Rio in an isolated X11 window (test after-cr-lf)](../media/ff/ff91b9684ae22fb8e9c8b7d7bd24d33817d3fa1620ec396a8a1ee16f096fd6fe.png)

![A text style stays on when the cursor moves on Rio in an isolated X11 window (test after-cr-lf)](../media/ff/ff91b9684ae22fb8e9c8b7d7bd24d33817d3fa1620ec396a8a1ee16f096fd6fe.png)

![A text style stays on when the cursor moves on Rio in an isolated X11 window (test after-cr-lf)](../media/e5/e58814e9c58e59d06fb120b72b6bb6bd4c0d381e90c8e4554cb8a32ac07e8665.png)

![A text style stays on when the cursor moves on Rio in an isolated X11 window (test after-cup)](../media/03/031df87df83b8eba45050c07061f79bf9d358c8318339874f0aee60d21bb864c.png)

![A text style stays on when the cursor moves on Rio in an isolated X11 window (test after-cup)](../media/9f/9f80c58bfcc457def7c65dc9f04cba79df2d71b00bd2cca2d29a2932c89f582c.png)

![A text style stays on when the cursor moves on Rio in an isolated X11 window (test after-cup)](../media/9f/9f80c58bfcc457def7c65dc9f04cba79df2d71b00bd2cca2d29a2932c89f582c.png)

![A text style stays on when the cursor moves on Rio in an isolated X11 window (test after-cup)](../media/03/031df87df83b8eba45050c07061f79bf9d358c8318339874f0aee60d21bb864c.png)

![A text style stays on when the cursor moves on Rio in an isolated X11 window (test demo)](../media/e6/e6867f1832eebf7163e4a86015c9ecd60a1ce4e996558496f8192d183de92730.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status verified-provisional · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T183004Z-9d19`, primary cold run of a paired acquisition, recorded 2026-12-22T18:30:04Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5bf97002c8b3f80bd404831823710c75598204797953c9ce56fec3546e33bbb5.
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ❌ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test ed)](../media/fd/fd2f77ead32c4548c9b43da55e3f0a14e57a6c0be14487cb80121010eb294dca.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test ed)](../media/03/030fa870131e20e02ee1eefb996e66e97582023b1fdc8f383042fbc081bf06f2.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test ed)](../media/03/030fa870131e20e02ee1eefb996e66e97582023b1fdc8f383042fbc081bf06f2.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test ed)](../media/fd/fd2f77ead32c4548c9b43da55e3f0a14e57a6c0be14487cb80121010eb294dca.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test el)](../media/f3/f31c482bd5c1b54ba420a5cf20ce2e6e57406269d2f20ed9cf03cb30f31d134a.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test el)](../media/ab/ab3a67e1808d010af17fd79306e7576398f5ce619568a6de072cc5349fb871c3.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test el)](../media/ab/ab3a67e1808d010af17fd79306e7576398f5ce619568a6de072cc5349fb871c3.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test el)](../media/f3/f31c482bd5c1b54ba420a5cf20ce2e6e57406269d2f20ed9cf03cb30f31d134a.png)

![Erasing leaves plain blanks, whatever the style on Rio in an isolated X11 window (test demo)](../media/bb/bbea3d71063aa45b419cf53c690f2b3d0a3f34c032b64197bbc9be73ee366b30.png)

**What went wrong**

- Test *ed*: expected the cell at row 4, column 1 to hold an empty cell; the cell at row 4, column 1 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status verified-provisional · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ❌, `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ✅, `dec-vt100/sgr/erase-leaves-cells-unattributed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T035804Z-776b`, primary cold run of a paired acquisition, recorded 2026-12-23T03:58:04Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `19ec3b734059ef3b5eeba08fa3ff852eddf0df4c`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment f840d7b0db1a7a1f27b78789e9e79932523e3e0ecbb051e44c2cd718cf05952e.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: Readback: screen checksum (DECRQCRA) read through the calibrated plain and reversed space controls; Readback: screen checksum (DECRQCRA) read through the calibrated plain and reversed space controls; Readback: screen grid attributes
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: Readback: screen checksum (DECRQCRA) read through the calibrated plain and reversed space controls; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-tabs-ht-stops-at-last-column"></a>

## ✅ A tab past the last tab stop stops at the right edge

A tab moves the cursor to the next tab stop. When there are no more stops on the line, a DEC terminal moves the cursor to the last column and keeps it there, even with automatic wrapping on; it never continues onto the next line. Programs that line up columns with tabs depend on a tab never breaking a line.

**What you should see:** On row 6, with tab stops only at columns 20 and 40, the digits 1, 2 and 3 cover the dots at columns 20, 40 and 80 (the far right): each was written after one tab. On row 8 the digit 4 covers the dot at the far right: it was written after three tabs from column 75. Row 9 stays empty. When a tab past the last stop wraps, 3 or 4 turns up at the start of the next row.

![A tab past the last tab stop stops at the right edge on Rio in an isolated X11 window (test demo)](../media/2c/2c5fd0f745f89ca879e18c3135efe3a2eaa8eb03815701b6eae5c405e9140af6.png)

Screen measurements for test never-wraps <img src="../media/a2/a2af192796384b7bf9508b4f03ba411ed4b9e6b12ffa955063b5739c7ffc5ce5.png" alt="cursor on a space" width="240"> <img src="../media/b9/b9145a8e584c8e069d37efc22642fc50a466733ed2ebb3286747510bb062fa4d.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/35/35e5798162903a81980d8a0830854e1ef53502222a06f61f229021e5121adc41.png" alt="before reading the screen" width="240"> <img src="../media/35/35e5798162903a81980d8a0830854e1ef53502222a06f61f229021e5121adc41.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/f8/f854b45cf24ac869e6696fffff93338a5393355b1e57fb0761a1d04dd59f9709.png" alt="cursor on a space" width="240"> <img src="../media/4e/4e0ac6abc514756320ba002060ba8860da6c50b7b6d3a0089d99cc7b9ec79a84.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/2c/2c5fd0f745f89ca879e18c3135efe3a2eaa8eb03815701b6eae5c405e9140af6.png" alt="before reading the screen" width="240"> <img src="../media/2c/2c5fd0f745f89ca879e18c3135efe3a2eaa8eb03815701b6eae5c405e9140af6.png" alt="after reading the screen" width="240">

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/tabs/ht-stops-at-last-column/README.md)

<sub>`dec-vt100/tabs/ht-stops-at-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/tabs/ht-stops-at-last-column#never-wraps` ✅, `dec-vt100/tabs/ht-stops-at-last-column#demo` ✅, `dec-vt100/tabs/ht-stops-at-last-column#no-stops` ✅, `dec-vt100/tabs/ht-stops-at-last-column#past-last-stop` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on Rio in an isolated X11 window (test demo)](../media/a0/a0167f5097ff09e7196cd01d506ab010ce90a12a676e92a8d4a3a5749abd5251.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion"></a>

## ✅ Moving the cursor away cancels a waiting wrap

After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line.

**What you should see:** Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with "YX": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead.

![Moving the cursor away cancels a waiting wrap on Rio in an isolated X11 window (test demo)](../media/39/395e561bce7b6889a0d944184341f1e76fc4a68693df6441023a01bda6d9c34d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md)

<sub>`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cr` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cub` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cup-elsewhere` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-survives-sgr"></a>

## ✅ Changing the text style keeps a waiting wrap

Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. Programs that write coloured text right up to the edge of the screen depend on the next character still starting the next line.

**What you should see:** Row 5 ends with X in the last column and row 6 starts with Y, covering the dot there: the style was switched between X and Y. When changing the style cancels the wrap, Y replaces X at the end of row 5 and the dot on row 6 stays visible.

![Changing the text style keeps a waiting wrap on Rio in an isolated X11 window (test demo)](../media/16/16b590cabe169f5013a47cdae9b5cc537d50fd8d12390736420b9ff5ecda3fbf.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-survives-sgr/README.md)

<sub>`dec-vt100/wrap/pending-wrap-survives-sgr` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-zero` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#demo` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-on-and-off` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-reset-overwrites-last-column"></a>

## ✅ With wrapping off, the last column is overwritten

With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. Programs switch wrapping off to write a long line without disturbing the rows below it.

**What you should see:** Row 5 ends with the letter Z in the last column: "XYZ" was written starting in that column with wrapping off, so Y replaced X and Z replaced Y. Row 6 starts with a dot that nothing covers. When the terminal wraps anyway, Y and Z appear at the start of row 6.

![With wrapping off, the last column is overwritten on Rio in an isolated X11 window (test demo)](../media/d9/d96db70e47a1fbf212bed9587002c58cc46c0b4a4a761898a95d4f1587a7b9da.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md)

<sub>`dec-vt100/wrap/decawm-reset-overwrites-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-reset-overwrites-last-column#overwrites` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#demo` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#long-line` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-clamps-at-line-end"></a>

## ❌ Deleting more characters than the line has left

A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. When it asks for more characters than the line still holds, the terminal deletes only up to the end of the line, leaving the rest of that line blank. Editors rely on this to clear the tail of a line with one large delete without disturbing the line below.

**What you should see:** Row 6 first held ABCD followed by a long run of x's reaching the right edge. The cursor went to the first x and the terminal was told to delete 99 characters, more than the row had left. Row 6 now reads only ABCD, every x is gone, and row 7 underneath is unchanged. A terminal that ignores an oversized count leaves the x's in place; one that carries the deletion onto the next row eats the start of row 7.

*No screenshot was captured for this behaviour in this run.*

![Deleting more characters than the line has left on Rio in an isolated X11 window (test demo)](../media/1c/1c586358415100a2ef3dcd470b28e1d1f382e305484e147ceabc8befebd4fd6e.png)

**What went wrong**

- Test *near-right-edge*: expected the cell at row 3, column 77 to hold “B”; the cell at row 3, column 77 held an empty cell
- Test *past-line-end*: expected row 3 to read “ABCD”; row 3 was blank

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/dch-clamps-at-line-end/README.md)

<sub>`dec-vt102/edit/dch-clamps-at-line-end` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dch-clamps-at-line-end#near-right-edge` ❌, `dec-vt102/edit/dch-clamps-at-line-end#past-line-end` ❌, `dec-vt102/edit/dch-clamps-at-line-end#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#near-right-edge`: Readback: screen grid
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#past-line-end`: Readback: screen grid
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-leaves-cursor-in-place"></a>

## ✅ Deleting characters leaves the cursor where it was

When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. Editors depend on this: after deleting a word they type the replacement at the same spot without moving the cursor again.

**What you should see:** Row 8 first read "Hello, XXXXworld". The cursor went to the first X, the terminal deleted four characters, and a capital W was then written wherever the cursor had stopped. Row 8 now reads "Hello, World", and the line "Terminal answered:" matches "Correct answer: row 8, column 8" above it. A terminal that moves the cursor while deleting puts the W somewhere else on the row and answers a different position.

![Deleting characters leaves the cursor where it was on Rio in an isolated X11 window (test demo)](../media/29/296334023eba2cccdec2cb81bcc447102666430cde455c962515d049961efc2f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dch-leaves-cursor-in-place/README.md)

<sub>`dec-vt102/edit/dch-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dch-leaves-cursor-in-place#mid-line` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#past-line-end` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#last-column` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T014840Z-ac81`, primary cold run of a paired acquisition, recorded 2026-12-19T01:48:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt102/edit/dch-leaves-cursor-in-place#mid-line`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-il-dl-zero-means-one"></a>

## ✅ A count of zero deletes or inserts one

Commands that delete characters, insert lines or delete lines take a count. DEC terminals read a count of 0 the same as 1, so the command always does something. Programs that compute the count and send 0 for "just one" rely on this; a terminal that treats 0 as "do nothing" leaves their screens out of date.

**What you should see:** Each edit below was sent with a count of 0. On row 5 the X has been deleted, so the digits read 1234 without a gap. Under "Insert one blank line above B" a blank row now separates A from B, and C follows B. Under "Delete the X line" the X line is gone, so E sits directly under D. A terminal that treats 0 as "nothing" still shows 12X34, no blank row between A and B, and the X line between D and E.

*No screenshot was captured for this behaviour in this run.*

![A count of zero deletes or inserts one on Rio in an isolated X11 window (test demo)](../media/32/320b7cb6a4a300fbeae60e9be3ca4e18022ff9354db3e689b1cf516de4376002.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dch-il-dl-zero-means-one/README.md)

<sub>`dec-vt102/edit/dch-il-dl-zero-means-one` · status draft · tests `dec-vt102/edit/dch-il-dl-zero-means-one#dch` ✅, `dec-vt102/edit/dch-il-dl-zero-means-one#dl` ✅, `dec-vt102/edit/dch-il-dl-zero-means-one#il` ✅, `dec-vt102/edit/dch-il-dl-zero-means-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#dch`: Readback: screen grid
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-dl-move-cursor-to-column-one"></a>

## ❌ Inserting or deleting a line sends the cursor to the start of the line

When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. A program that assumes this, and writes straight after inserting a line, puts its text in the wrong place on a terminal that leaves the cursor where it was.

**What you should see:** The cursor was placed in column 40 of row 18 and a blank line was inserted there; the letter I and its label were then written wherever the cursor stood, so they start in column 1 of row 18. Then a line was deleted from column 40 of row 21, and the letter D with its label starts in column 1 of row 21. Both "Terminal answered:" lines match the "Correct answer:" lines above them. A terminal that leaves the cursor in column 40 answers column 40 and writes the I and D lines halfway across the screen.

![Inserting or deleting a line sends the cursor to the start of the line on Rio in an isolated X11 window (test demo)](../media/e3/e329d37503fda89ba1fa1a8aebae0decc22ffeca0eec1ac3a75a6ed4f12f9628.png)

**What went wrong**

- Test *il*: expected the terminal to report the cursor at row 5, column 1; it reported row 5, column 10
- Test *dl*: expected the terminal to report the cursor at row 5, column 1; it reported row 5, column 10
- Test *il-inside-region*: expected the terminal to report the cursor at row 6, column 1; it reported row 6, column 30
- Test *dl-inside-region*: expected the terminal to report the cursor at row 6, column 1; it reported row 6, column 30
- Test *demo*: expected the terminal to report the cursor at row 18, column 1; it reported row 18, column 40

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/il-dl-move-cursor-to-column-one/README.md)

<sub>`dec-vt102/edit/il-dl-move-cursor-to-column-one` · status draft · tests `dec-vt102/edit/il-dl-move-cursor-to-column-one#il` ❌, `dec-vt102/edit/il-dl-move-cursor-to-column-one#dl` ❌, `dec-vt102/edit/il-dl-move-cursor-to-column-one#il-inside-region` ❌, `dec-vt102/edit/il-dl-move-cursor-to-column-one#dl-inside-region` ❌, `dec-vt102/edit/il-dl-move-cursor-to-column-one#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T014840Z-ac81`, primary cold run of a paired acquisition, recorded 2026-12-19T01:48:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-stays-inside-scrolling-region"></a>

## ✅ Inserting lines inside a scrolling region

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**What you should see:** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

*No screenshot was captured for this behaviour in this run.*

![Inserting lines inside a scrolling region on Rio in an isolated X11 window (test demo)](../media/6d/6d4afe500cc330bcc8efc415d2889e0f3560315f7d6baedde5b4133d02663d70.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

## ✅ Deleting lines inside a scrolling region

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**What you should see:** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

*No screenshot was captured for this behaviour in this run.*

![Deleting lines inside a scrolling region on Rio in an isolated X11 window (test demo)](../media/ce/ce9e27a3d2e6f8061890f7ff91c7e5c991154ec5554cf2e54224cfc4ab215f09.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/dl-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-dl-ignored-outside-scrolling-region"></a>

## ✅ Inserting or deleting lines outside the scrolling region does nothing

When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. Asking to insert or delete lines while the cursor is on one of those fixed rows is ignored, so the fixed rows can never be shifted by accident.

**What you should see:** Rows 6 to 9 formed a scrolling region and the cursor was on row 12, below it, in column 30. The terminal was told to insert one line and then to delete two. Rows 12, 13 and 14 still say they are on rows 12, 13 and 14, and the line "Terminal answered:" matches "Correct answer: row 12, column 30". A terminal that carries out the commands anyway moves or removes those lines and usually answers column 1.

![Inserting or deleting lines outside the scrolling region does nothing on Rio in an isolated X11 window (test demo)](../media/8f/8ff288505d63bd018aa0bcc43544500727264ef7f41ca6e2088f1342966c78d3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-dl-ignored-outside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-dl-ignored-outside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-below` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-below` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-above` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-above` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-irm-drops-characters-past-right-edge"></a>

## ✅ Insert mode drops what is pushed off the right edge

In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it. Whatever is pushed past the right edge of the screen is thrown away; it does not reappear on the next line. Programs that insert text in the middle of a line count on the line below staying as it was.

**What you should see:** Row 7 ended in ABCDEFGH at the right edge of the screen. In insert mode, 1234 was written just before the A: the letters slid right, so row 7 now ends in 1234ABCD at the right edge, and EFGH were dropped. Row 8 is unchanged. A terminal without insert mode writes over the letters and shows 1234EFGH; one that wraps the pushed letters shows EFGH at the start of row 8.

*No screenshot was captured for this behaviour in this run.*

![Insert mode drops what is pushed off the right edge on Rio in an isolated X11 window (test demo)](../media/73/7385c0770bed2e6e3286cfa1e3c29b068512959e4b1b0fa9037c3861e8d1926b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/irm-drops-characters-past-right-edge/README.md)

<sub>`dec-vt102/edit/irm-drops-characters-past-right-edge` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/irm-drops-characters-past-right-edge#at-right-edge` ✅, `dec-vt102/edit/irm-drops-characters-past-right-edge#full-line` ✅, `dec-vt102/edit/irm-drops-characters-past-right-edge#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T090229Z-1630`, primary cold run of a paired acquisition, recorded 2026-12-21T09:02:29Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 255c8da09b7fd879c6d2999f53eb04b2d3f08cc2aae066b6f1447f9b11dbf0f8.
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#at-right-edge`: Readback: screen grid
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#full-line`: Readback: screen grid
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-irm-cursor-advances-as-in-replace"></a>

## ✅ Insert mode moves the cursor along as it writes

In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. Programs rely on this to know where the cursor is after inserting a word, so they can carry on writing without asking.

**What you should see:** Row 8 read "In insert mode: \[\] &lt;- ..." and the cursor went to the \] before the word "inserted" was written in insert mode. The word now sits between the brackets, the \] and the rest of the sentence moved right, and the line "Terminal answered:" matches "Correct answer: row 8, column 26", the column of the \]. A terminal that does not move the cursor while inserting answers column 18; one without insert mode writes over the \] and the text after it.

![Insert mode moves the cursor along as it writes on Rio in an isolated X11 window (test demo)](../media/54/5438f8689819d1f10e141d99d19bfb0964f27f42edc4b650327ec63256f72c3f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/irm-cursor-advances-as-in-replace/README.md)

<sub>`dec-vt102/edit/irm-cursor-advances-as-in-replace` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/irm-cursor-advances-as-in-replace#advance` ✅, `dec-vt102/edit/irm-cursor-advances-as-in-replace#last-column` ✅, `dec-vt102/edit/irm-cursor-advances-as-in-replace#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T014840Z-ac81`, primary cold run of a paired acquisition, recorded 2026-12-19T01:48:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt102/edit/irm-cursor-advances-as-in-replace#advance`: Readback: cursor position report (CPR)
- Note from test `dec-vt102/edit/irm-cursor-advances-as-in-replace#last-column`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-zero-prints-screen"></a>

## ❔ Printing the displayed page

The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings.

**What you should see:** SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows what the xterm sink received: a single-width line marker and an attribute reset, SCREEN, another attribute reset and a carriage return with line feed, then a bare carriage return and line feed for each of the 23 empty rows. On a terminal whose print carries plain text only, the expected bytes are SCREEN, a carriage return and a line feed, then a carriage return and line feed for each empty row; a terminal that ends its lines with a line feed alone shows only line feeds there.

![Printing the displayed page on Rio in an isolated X11 window (test demo)](../media/a0/a0c2348fa1ab9b795007cedf8bf9739614096f53bb707d29bc3b73147ad85eb1.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.
- Test *demo*: The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-zero-prints-screen/README.md)

<sub>`dec-vt102/printer/mc-zero-prints-screen` · status draft · tests `dec-vt102/printer/mc-zero-prints-screen#scored` ❔, `dec-vt102/printer/mc-zero-prints-screen#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T014840Z-ac81`, primary cold run of a paired acquisition, recorded 2026-12-19T01:48:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt102/printer/mc-zero-prints-screen#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/mc-zero-prints-screen#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-five-routes-to-printer"></a>

## ❔ Sending raw text to the printer

Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.

**What you should see:** The printer sink line shows RAW then 0x0D 0x0A, not just a line feed. The explanatory text is drawn only after printer-controller mode is turned off.

![Sending raw text to the printer on Rio in an isolated X11 window (test demo)](../media/fe/fe2cbaf23312ebb55e1e8570775eec81efdaec29a3cdd224107915b38464ee71.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.
- Test *demo*: The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-five-routes-to-printer/README.md)

<sub>`dec-vt102/printer/mc-five-routes-to-printer` · status draft · tests `dec-vt102/printer/mc-five-routes-to-printer#scored` ❔, `dec-vt102/printer/mc-five-routes-to-printer#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T014840Z-ac81`, primary cold run of a paired acquisition, recorded 2026-12-19T01:48:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt102/printer/mc-five-routes-to-printer#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/mc-five-routes-to-printer#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-four-resumes-display"></a>

## ❌ Returning from the printer to the screen

The screen starts with EARLIER. Printer-controller mode sends RAW to the printer without changing that line. After printer-controller mode is turned off, DISPLAY replaces EARLIER on screen and does not go to the printer.

**What you should see:** DISPLAY replaces EARLIER at the top left. The observed printer bytes contain RAW and its carriage-return/line-feed pair, with no DISPLAY text.

![Returning from the printer to the screen on Rio in an isolated X11 window (test demo)](../media/ed/ed20033b9b142718373c1104a9340ffb4db6eaa6704a3c36e4a833a37bf6821b.png)

**What went wrong**

- Test *demo*: expected row 1 to read “EARLIER”; row 1 read “RAWLIER”
- Test *scored*: expected row 1 to read “EARLIER”; row 1 read “RAWLIER”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-four-resumes-display/README.md)

<sub>`dec-vt102/printer/mc-four-resumes-display` · status draft · tests `dec-vt102/printer/mc-four-resumes-display#demo` ❌, `dec-vt102/printer/mc-four-resumes-display#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T125723Z-a58b`, primary cold run of a paired acquisition, recorded 2026-12-22T12:57:23Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `c9923a9fb210616513b7ec139338af0ff5cd1d07`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 5816c862a74f61471e6e66e0613a3c4792750c843d07761c5815bf5f14d5c61b.
- Note from test `dec-vt102/printer/mc-four-resumes-display#demo`: Readback: screen grid
- Note from test `dec-vt102/printer/mc-four-resumes-display#scored`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpex-selects-print-extent"></a>

## ❔ Printing the margin region or the whole page

OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page.

**What you should see:** OUT and IN remain on rows 1 and 2. The final sink observation contains both words for the full-page print; the separately scored first print contains only IN.

![Printing the margin region or the whole page on Rio in an isolated X11 window (test demo)](../media/ae/aeec1ddb5d2f1e7dfd9ea5037878ad5fbedb187fc3e309266abb0a5bc60044c4.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.
- Test *demo*: The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/decpex-selects-print-extent/README.md)

<sub>`dec-vt102/printer/decpex-selects-print-extent` · status draft · tests `dec-vt102/printer/decpex-selects-print-extent#scored` ❔, `dec-vt102/printer/decpex-selects-print-extent#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T014840Z-ac81`, primary cold run of a paired acquisition, recorded 2026-12-19T01:48:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt102/printer/decpex-selects-print-extent#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/decpex-selects-print-extent#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpff-controls-form-feed"></a>

## ❔ Ending a printed page with form feed

The same page is printed twice. Form-feed mode is off for the first print and on for the second. Only the second print should end with byte 12.

**What you should see:** FORM remains at the top of the screen. The final printer observation ends in 0x0C after the carriage-return and line-feed pairs; the earlier scored print has no 0x0C.

![Ending a printed page with form feed on Rio in an isolated X11 window (test demo)](../media/d5/d5a4b78a8fadd092ac07042bb27fb1bc92819d380e37e512e87b471fb99b433f.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.
- Test *demo*: The test could not monitor printer output. The screen alone cannot show which bytes went to the printer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/decpff-controls-form-feed/README.md)

<sub>`dec-vt102/printer/decpff-controls-form-feed` · status draft · tests `dec-vt102/printer/decpff-controls-form-feed#scored` ❔, `dec-vt102/printer/decpff-controls-form-feed#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T014840Z-ac81`, primary cold run of a paired acquisition, recorded 2026-12-19T01:48:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment de16b8099c8b1810e45cf146cc642238e25baa1d0c766995997075b81a0a2af3.
- Note from test `dec-vt102/printer/decpff-controls-form-feed#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/decpff-controls-form-feed#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-reset-ris-resets-insert-mode"></a>

## ✅ A full reset turns insert mode off

A full reset puts the terminal back to how it was when it was switched on. Insert mode cannot be chosen in the VT102's set-up screen, so after a reset it is always off and new characters type over old ones. A program that resets the terminal before it starts relies on this; if insert mode survived, everything it wrote over old text would push that text along instead.

**What you should see:** Insert mode was switched on, the terminal was fully reset (which also clears the screen), and then this explanation was drawn. Row 8 first read "XXXXX &lt;- HELLO must replace these five X's"; then HELLO was written at the start of row 8. Row 8 now reads "HELLO &lt;- HELLO must replace these five X's" with no X left. If insert mode survived the reset, the X's are pushed right and row 8 reads "HELLOXXXXX &lt;- ...".

![A full reset turns insert mode off on Rio in an isolated X11 window (test demo)](../media/44/44e260df28562399be68860ae8ccb04e477503695165e28bf3dc1d72008acef7.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/reset/ris-resets-insert-mode/README.md)

<sub>`dec-vt102/reset/ris-resets-insert-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/reset/ris-resets-insert-mode#demo` ✅, `dec-vt102/reset/ris-resets-insert-mode#replace-after-reset` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T062631Z-6b6a`, primary cold run of a paired acquisition, recorded 2026-12-21T06:26:31Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 9f1768a6929de415706af9ad22f1ee444bd66601d6944e0c3fab7c64ede836c9.
- Note from test `dec-vt102/reset/ris-resets-insert-mode#replace-after-reset`: Readback: mode report (DECRQM)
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
| dec-vt102 | 71.1% (69/97) | 83.6% (97/116) | 116 | 69 | 28 | 0 | 0 | 19 | 0 | 0 |
| dec-vt102 (own) | 66.7% (8/12) | 75% (12/16) | 16 | 8 | 4 | 0 | 0 | 4 | 0 | 0 |
| dec-vt100 (own) | 62.8% (27/43) | 79.6% (43/54) | 54 | 27 | 16 | 0 | 0 | 11 | 0 | 0 |
| ecma-48 (own) | 100% (34/34) | 94.4% (34/36) | 36 | 34 | 0 | 0 | 0 | 2 | 0 | 0 |
| dec-vt52 (own) | — (0/8, n<10) | 80% (8/10) | 10 | 0 | 8 | 0 | 0 | 2 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 71.1% (69/97) | 83.6% (97/116) | 116 | 69 | 28 | 0 | 0 | 19 | 0 | 0 |
| cumulative L1 | 71.1% (69/97) | 83.6% (97/116) | 116 | 69 | 28 | 0 | 0 | 19 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt102 | 100% (23/23) | 100% (23/23) | 23 | 23 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt102 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | 100% (21/21) | 100% (21/21) | 21 | 21 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 100% (23/23) | 100% (23/23) | 23 | 23 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1 | 100% (23/23) | 100% (23/23) | 23 | 23 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T035804Z-776b`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-22T190233Z-e6aa`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-22T183004Z-9d19`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-22T181959Z-8497`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-22T125723Z-a58b`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:rio`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, ttest selects the 24 visible rows as a rectangle on the private X11 display. It checks a fresh marker, the rightmost column and the cleared screen before each test. Each read requires a new selection and verified release. This reader cannot verify cell attributes.
- Run `2026-12-21T090229Z-1630`: primary cold run of a paired acquisition · no level limit · 21 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-21T062631Z-6b6a`: primary cold run of a paired acquisition · no level limit · 34 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-20T075851Z-2f21`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:rio`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, ttest selects the 24 visible rows as a rectangle on the private X11 display. It checks a fresh marker, the rightmost column and the cleared screen before each test. Each read requires a new selection and verified release. This reader cannot verify cell attributes.
- Run `2026-12-19T014840Z-ac81`: primary cold run of a paired acquisition · no level limit · 21 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-19T012338Z-31f1`: primary cold run of a paired acquisition · no level limit · 26 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-19T010040Z-f680`: primary cold run of a paired acquisition · no level limit · 21 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-19T003506Z-1dec`: primary cold run of a paired acquisition · no level limit · 23 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
