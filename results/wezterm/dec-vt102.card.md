# How WezTerm in an isolated X11 window did against DEC VT102 (DEC Level 1)

WezTerm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 127 behaviours: 59 pass, 16 fail, 1 unsupported, 51 unobservable. Of the unobservable ones: 4 blocked by another check, 47 not checked yet.

<sub>Verification of the rules themselves: 23 verified; 8 verified-provisional; 75 awaiting re-verification; 21 draft.</sub>

<sub>ttest scorecard · terminal `wezterm` 0-unstable-2026-11-08 · standard `dec-vt102`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 127 of the 129 behaviours in [DEC VT102 (DEC Level 1)](../../library/README.md#dec-vt102). The other 2 have not been run on WezTerm in an isolated X11 window for this card.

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
| ❔ not checked yet | [Deleting characters from a row](#ecma-48-edit-dch-deletes-characters) | A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Inserting blank rows](#ecma-48-edit-il-inserts-blank-lines) | A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Deleting rows](#ecma-48-edit-dl-deletes-lines) | A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Typing in insert mode](#ecma-48-edit-irm-inserts-written-characters) | A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room.<br>*The test could not read the screen to check this.* |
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
| ❔ not checked yet | [Bold text](#ecma-48-sgr-sgr-one-selects-bold) | A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [Underlined text](#ecma-48-sgr-sgr-four-selects-underline) | A program can switch on underlining for whatever it writes next, until it switches it off again.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text.<br>*The test could not read the screen attributes this check needs.* |
| ✅ pass | [Setting a tab stop](#ecma-48-tabs-hts-sets-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. |
| ✅ pass | [Removing one tab stop](#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. |
| ✅ pass | [Removing one tab stop with the short form](#ecma-48-tabs-tbc-no-parameter-means-zero) | When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. |
| ✅ pass | [Removing all tab stops](#ecma-48-tabs-tbc-three-clears-all-stops) | A program can remove every tab stop at once, so it can then set exactly the stops it wants. |
| ❔ not checked yet | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0.<br>*The test could not determine which glyph the terminal drew.* |
| ❌ fail | [VT52 arrow commands move one step and stop at the edge](#dec-vt52-cursor-cursor-moves-stop-at-edges) | The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. |
| ❌ fail | [The VT52 home command](#dec-vt52-cursor-esc-h-homes-cursor) | The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. |
| ❌ fail | [The VT52 jump to a row and column](#dec-vt52-cursor-esc-y-addresses-line-and-column) | The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. |
| ⏸️ blocked by another check | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values), [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | Not scored: they rely on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal. |
| ❌ fail | [The VT52 reverse line feed moves up a row](#dec-vt52-cursor-esc-i-moves-cursor-up) | The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping. |
| ❌ fail | [The VT52 erase to the end of the screen](#dec-vt52-erase-esc-j-erases-to-end-of-screen) | The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. |
| ❌ fail | [The VT52 erase to the end of the line](#dec-vt52-erase-esc-k-erases-to-end-of-line) | The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. |
| 🚫 unsupported | [Identifying VT52 compatibility mode](#dec-vt52-reports-esc-z-identifies-as-vt52) | A program can ask whether a terminal is using the older VT52 commands. |
| ❌ fail | [The VT52 reverse line feed scrolls back at the top](#dec-vt52-scroll-esc-i-at-top-scrolls-down) | On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. |
| ❔ not checked yet | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set.<br>*The test could not determine which glyph the terminal drew.* |
| ❔ not checked yet | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £.<br>*The test could not determine which glyph the terminal drew.* |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [A zero row or column in a cursor jump means 1](#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ✅ pass | [Moving the cursor up stops at the top of the scrolling region](#dec-vt100-cursor-cuu-stops-at-top-margin) | When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. |
| ✅ pass | [Moving the cursor down stops at the bottom of the scrolling region](#dec-vt100-cursor-cud-stops-at-bottom-margin) | When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. |
| ✅ pass | [Moving the cursor right stops at the right edge](#dec-vt100-cursor-cuf-stops-at-right-margin) | When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. |
| ✅ pass | [Moving the cursor left stops at the left edge](#dec-vt100-cursor-cub-stops-at-left-margin) | When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. |
| ✅ pass | [A cursor move of zero steps moves one step](#dec-vt100-cursor-cursor-moves-treat-zero-as-one) | DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. |
| ❔ not checked yet | [Moving the cursor never scrolls the screen](#dec-vt100-cursor-cursor-moves-never-scroll) | Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is.<br>*The test could not read the screen to check this.* |
| ✅ pass | [Backspace in the first column stays put](#dec-vt100-cursor-bs-stops-at-left-margin) | Backspace moves the cursor one place to the left. |
| ✅ pass | [Vertical tab and form feed act as a line feed](#dec-vt100-cursor-vt-and-ff-act-as-line-feed) | Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. |
| ✅ pass | [Saving and restoring the cursor position](#dec-vt100-cursor-decsc-saves-cursor-position) | A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. |
| ❔ not checked yet | [Saving and restoring the text style](#dec-vt100-cursor-decsc-saves-graphic-rendition) | Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore.<br>*The test could not determine which glyph the terminal drew.* |
| ✅ pass | [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode) | When origin mode is on, cursor jumps count from the top of the scrolling region. |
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
| ✅ pass | [New-line mode also applies to vertical tab and form feed](#dec-vt100-modes-lnm-applies-to-vt-and-ff) | On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. |
| ❌ fail | [Switching the whole screen to dark-on-light](#dec-vt100-modes-decscnm-is-a-mode) | A DEC terminal can turn its whole screen to dark letters on a light background and back. |
| ❌ fail | [Switching to the older VT52 command set](#dec-vt100-modes-decanm-reset-enters-vt52-mode) | A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. |
| ❔ not checked yet | [Reversing the screen colours](#dec-vt100-rendering-decscnm-reverses-screen) | Screen reversal exchanges the foreground and background for the whole page.<br>*The picture has not been compared with an approved picture for this terminal.* |
| ❔ not checked yet | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows.<br>*The picture has not been compared with an approved picture for this terminal.* |
| ❔ not checked yet | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows.<br>*The picture has not been compared with an approved picture for this terminal.* |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ❌ fail | [Identifying as a VT102](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT102 answers with the code for a VT102. |
| ✅ pass | [How long a full reset keeps the terminal from answering](#dec-vt100-reset-ris-reply-timing) | A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. |
| ✅ pass | [A full reset removes the scrolling region](#dec-vt100-reset-ris-resets-margins-and-origin-mode) | The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. |
| ❔ not checked yet | [The screen-alignment test pattern](#dec-vt100-reset-decaln-fills-screen-with-e) | DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture.<br>*The test could not read the screen to check this.* |
| ✅ pass | [The test pattern also removes the scrolling region](#dec-vt100-reset-decaln-resets-margins-and-origin-mode) | Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Setting a scrolling region with origin mode on sends the cursor to the top of the region](#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | Origin mode makes the screen act as if it started at the top of the scrolling region. |
| ✅ pass | [A scrolling region must be at least two rows](#dec-vt100-scroll-decstbm-rejects-single-line-region) | The smallest scrolling region a DEC terminal accepts is two rows. |
| ✅ pass | [Leaving out the region's limits means the whole screen](#dec-vt100-scroll-decstbm-defaults-to-full-screen) | When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. |
| ✅ pass | [Index: moving down one row](#dec-vt100-scroll-ind-moves-down-one-line) | With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. |
| ✅ pass | [Moving down at the bottom of the region keeps the cursor there](#dec-vt100-scroll-ind-stays-on-bottom-margin) | When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. |
| ❔ not checked yet | [Scrolling up moves only the rows of the scrolling region](#dec-vt100-scroll-ind-scrolls-only-the-region) | When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are.<br>*The test could not read the screen to check this.* |
| ✅ pass | [Moving up at the top of the region keeps the cursor there](#dec-vt100-scroll-ri-stays-on-top-margin) | Reverse index moves the cursor up one row. |
| ❔ not checked yet | [Scrolling down moves only the rows of the scrolling region](#dec-vt100-scroll-ri-scrolls-only-the-region) | Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are.<br>*The test could not read the screen to check this.* |
| ✅ pass | [Outside the scrolling region nothing scrolls](#dec-vt100-scroll-index-outside-region-never-scrolls) | Once a scrolling region is set, only the region scrolls. |
| ❔ not checked yet | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [A text style stays on when the cursor moves](#dec-vt100-sgr-sgr-persists-across-cursor-moves) | Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks.<br>*The test could not read the screen attributes this check needs.* |
| ✅ pass | [A tab past the last tab stop stops at the right edge](#dec-vt100-tabs-ht-stops-at-last-column) | A tab moves the cursor to the next tab stop. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Moving the cursor away cancels a waiting wrap](#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | After a character lands in the last column, the terminal waits to wrap until the next character arrives. |
| ✅ pass | [Changing the text style keeps a waiting wrap](#dec-vt100-wrap-pending-wrap-survives-sgr) | Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. |
| ✅ pass | [With wrapping off, the last column is overwritten](#dec-vt100-wrap-decawm-reset-overwrites-last-column) | With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. |
| ❔ not checked yet | [Deleting more characters than the line has left](#dec-vt102-edit-dch-clamps-at-line-end) | A program can ask the terminal to delete characters at the cursor and pull the rest of the line left.<br>*The test could not read the screen to check this.* |
| ✅ pass | [Deleting characters leaves the cursor where it was](#dec-vt102-edit-dch-leaves-cursor-in-place) | When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. |
| ❔ not checked yet | [A count of zero deletes or inserts one](#dec-vt102-edit-dch-il-dl-zero-means-one) | Commands that delete characters, insert lines or delete lines take a count.<br>*The test could not read the screen to check this.* |
| ❌ fail | [Inserting or deleting a line sends the cursor to the start of the line](#dec-vt102-edit-il-dl-move-cursor-to-column-one) | When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. |
| ❔ not checked yet | [Inserting lines inside a scrolling region](#dec-vt102-edit-il-stays-inside-scrolling-region) | A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Deleting lines inside a scrolling region](#dec-vt102-edit-dl-stays-inside-scrolling-region) | Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band.<br>*The test could not read the screen to check this.* |
| ✅ pass | [Inserting or deleting lines outside the scrolling region does nothing](#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) | When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. |
| ❔ not checked yet | [Insert mode drops what is pushed off the right edge](#dec-vt102-edit-irm-drops-characters-past-right-edge) | In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it.<br>*The test could not read the screen to check this.* |
| ✅ pass | [Insert mode moves the cursor along as it writes](#dec-vt102-edit-irm-cursor-advances-as-in-replace) | In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. |
| ❔ not checked yet | [Printing the displayed page](#dec-vt102-printer-mc-zero-prints-screen) | The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print.<br>*The test could not read the bytes sent to the printer.* |
| ❔ not checked yet | [Sending raw text to the printer](#dec-vt102-printer-mc-five-routes-to-printer) | Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.<br>*The test could not read the bytes sent to the printer.* |
| ❔ not checked yet | [Returning from the printer to the screen](#dec-vt102-printer-mc-four-resumes-display) | The screen starts with EARLIER.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Printing the margin region or the whole page](#dec-vt102-printer-decpex-selects-print-extent) | OUT is outside a two-row margin region and IN is inside.<br>*The test could not read the bytes sent to the printer.* |
| ❔ not checked yet | [Ending a printed page with form feed](#dec-vt102-printer-decpff-controls-form-feed) | The same page is printed twice.<br>*The test could not read the bytes sent to the printer.* |
| ✅ pass | [A full reset turns insert mode off](#dec-vt102-reset-ris-resets-insert-mode) | A full reset puts the terminal back to how it was when it was switched on. |

<a id="ecma-48-controls-bs-moves-back-one-position"></a>

## ✅ Moving back one character

In this left-to-right example, a backspace moves the cursor left without printing a character. A program can then replace the character it has just written.

**What you should see:** A covers the dot at row 8, column 19. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 19. If the move fails, the dot remains and A lands elsewhere.

![Moving back one character on WezTerm in an isolated X11 window (test demo)](../media/52/52207079f34fd1d958c2a2f7ebfc8699cd8a856abd6437ba6083b5edc742aa5a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/bs-moves-back-one-position/README.md)

<sub>`ecma-48/controls/bs-moves-back-one-position` · status verified · tests `ecma-48/controls/bs-moves-back-one-position#interior` ✅, `ecma-48/controls/bs-moves-back-one-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-cr-moves-to-line-home"></a>

## ✅ Returning to the start of a line

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**What you should see:** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

![Returning to the start of a line on WezTerm in an isolated X11 window (test demo)](../media/7b/7b0dbc8f4d252e9e4726516a980d03dd8a5aab2537e881adb7df4f867bf0cfc1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/cr-moves-to-line-home/README.md)

<sub>`ecma-48/controls/cr-moves-to-line-home` · status verified · tests `ecma-48/controls/cr-moves-to-line-home#interior` ✅, `ecma-48/controls/cr-moves-to-line-home#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-lf-moves-to-following-line"></a>

## ✅ Moving down without returning left

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**What you should see:** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

![Moving down without returning left on WezTerm in an isolated X11 window (test demo)](../media/b2/b2e283012b42542420d2e29fd8cf0387389ed3b9d9acd1cd66a2caf115719856.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/lf-moves-to-following-line/README.md)

<sub>`ecma-48/controls/lf-moves-to-following-line` · status verified · tests `ecma-48/controls/lf-moves-to-following-line#interior` ✅, `ecma-48/controls/lf-moves-to-following-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-vt-preserves-character-position"></a>

## ✅ Keeping the column during a vertical tab

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a vertical tab on WezTerm in an isolated X11 window (test demo)](../media/25/25a50ea38ad285944f9a8b74b71416005632fcf969c3df28862b253ff0f4e038.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/vt-preserves-character-position/README.md)

<sub>`ecma-48/controls/vt-preserves-character-position` · status verified · tests `ecma-48/controls/vt-preserves-character-position#column` ✅, `ecma-48/controls/vt-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-ff-preserves-character-position"></a>

## ✅ Keeping the column during a form feed

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a form feed on WezTerm in an isolated X11 window (test demo)](../media/11/11a591574458f32b7e0163decf77c450f67ff6fae6355386aa3b25dd1992d110.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/ff-preserves-character-position/README.md)

<sub>`ecma-48/controls/ff-preserves-character-position` · status verified · tests `ecma-48/controls/ff-preserves-character-position#column` ✅, `ecma-48/controls/ff-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on WezTerm in an isolated X11 window (test demo)](../media/eb/eb6a08924141de9e283342e021fccfe3c8ccdd289dadcbc580b3e668b2f9b766.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup-default-parameters"></a>

## ✅ Leaving out the row or column of a cursor jump

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**What you should see:** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Leaving out the row or column of a cursor jump on WezTerm in an isolated X11 window (test demo)](../media/c9/c9fb7f878faea99be3de23c73d560f4dc9c964c6a4a6484c46037e826819938d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup-default-parameters/README.md)

<sub>`ecma-48/cursor/cup-default-parameters` · status verified · tests `ecma-48/cursor/cup-default-parameters#no-parameters` ✅, `ecma-48/cursor/cup-default-parameters#empty-line` ✅, `ecma-48/cursor/cup-default-parameters#empty-column` ✅, `ecma-48/cursor/cup-default-parameters#trailing-column-omitted` ✅, `ecma-48/cursor/cup-default-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuu-moves-cursor-up"></a>

## ✅ Moving the cursor up

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**What you should see:** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor up on WezTerm in an isolated X11 window (test demo)](../media/f6/f6386706ba76e6fa0954338d56a71203fcba12dba598cddf1795a8b2ddabb27f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuu-moves-cursor-up/README.md)

<sub>`ecma-48/cursor/cuu-moves-cursor-up` · status verified · tests `ecma-48/cursor/cuu-moves-cursor-up#by-count` ✅, `ecma-48/cursor/cuu-moves-cursor-up#no-parameter` ✅, `ecma-48/cursor/cuu-moves-cursor-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cud-moves-cursor-down"></a>

## ✅ Moving the cursor down

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**What you should see:** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor down on WezTerm in an isolated X11 window (test demo)](../media/6a/6aad15891fbaa05f6158c833934e8f7bd772d61e773a385f4873859c6c28958e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cud-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/cud-moves-cursor-down` · status verified · tests `ecma-48/cursor/cud-moves-cursor-down#by-count` ✅, `ecma-48/cursor/cud-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/cud-moves-cursor-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuf-moves-cursor-right"></a>

## ✅ Moving the cursor right

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**What you should see:** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right on WezTerm in an isolated X11 window (test demo)](../media/63/6354d58f205cdcd8bb88d575451192eda8694cc04e7c89595ae2aed19f9c2268.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuf-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/cuf-moves-cursor-right` · status verified · tests `ecma-48/cursor/cuf-moves-cursor-right#by-count` ✅, `ecma-48/cursor/cuf-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/cuf-moves-cursor-right#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cub-moves-cursor-left"></a>

## ✅ Moving the cursor left

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**What you should see:** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor left on WezTerm in an isolated X11 window (test demo)](../media/9d/9d1b97438ace050ff4a948ef13a70a9859c3e0cded7e10d636ec831ef0faeb21.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cub-moves-cursor-left/README.md)

<sub>`ecma-48/cursor/cub-moves-cursor-left` · status verified · tests `ecma-48/cursor/cub-moves-cursor-left#by-count` ✅, `ecma-48/cursor/cub-moves-cursor-left#no-parameter` ✅, `ecma-48/cursor/cub-moves-cursor-left#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

## ✅ Jumping the cursor to a row and column (second form)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**What you should see:** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Jumping the cursor to a row and column (second form) on WezTerm in an isolated X11 window (test demo)](../media/c2/c20486832f0261740bd275349b7869594cd8a4b21ea1eae1ca01d80b93e54b6c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

<sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column` · status verified · tests `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#positions` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#no-parameters` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#empty-line` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#column-omitted` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ❔ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Deleting characters from a row on WezTerm in an isolated X11 window (test demo)](../media/12/125323fd91b835ff01b1d59752ddb39c1a826ccf7b8e90687e120fe5a17f23aa.png)

**Why this could not be scored**

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dch-deletes-characters#by-count` ❔, `ecma-48/edit/dch-deletes-characters#no-parameter` ❔, `ecma-48/edit/dch-deletes-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/edit/dch-deletes-characters#by-count`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/dch-deletes-characters#no-parameter`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/dch-deletes-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-il-inserts-blank-lines"></a>

## ❔ Inserting blank rows

A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below.

**What you should see:** Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height.

![Inserting blank rows on WezTerm in an isolated X11 window (test demo)](../media/0b/0bb8088e1ee49d5ad97f7fccb9a837461b97dc203ef57968e0aa2384e78c70b7.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/il-inserts-blank-lines/README.md)

<sub>`ecma-48/edit/il-inserts-blank-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/il-inserts-blank-lines#by-count` ❔, `ecma-48/edit/il-inserts-blank-lines#no-parameter` ❔, `ecma-48/edit/il-inserts-blank-lines#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/edit/il-inserts-blank-lines#by-count`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/il-inserts-blank-lines#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/il-inserts-blank-lines#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dl-deletes-lines"></a>

## ❔ Deleting rows

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**What you should see:** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Deleting rows on WezTerm in an isolated X11 window (test demo)](../media/38/383732ed6fa274ff201eae0c45535958e11f6df5e70385535263c1be535b5667.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/dl-deletes-lines/README.md)

<sub>`ecma-48/edit/dl-deletes-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dl-deletes-lines#by-count` ❔, `ecma-48/edit/dl-deletes-lines#no-parameter` ❔, `ecma-48/edit/dl-deletes-lines#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/edit/dl-deletes-lines#by-count`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/dl-deletes-lines#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/dl-deletes-lines#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ❔ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Typing in insert mode on WezTerm in an isolated X11 window (test demo)](../media/28/288aeb67150d9ff8a8a6029aef7529e88a6e09b4812882dd31d0fd58776b954c.png)

**Why this could not be scored**

- Test *insert*: the test could not read the screen to check this
- Test *reset-replaces*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/irm-inserts-written-characters#insert` ❔, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ❔, `ecma-48/edit/irm-inserts-written-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/edit/irm-inserts-written-characters#insert`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/irm-inserts-written-characters#reset-replaces`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/irm-inserts-written-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

## ❔ Erasing from the cursor to the end of the screen

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Erasing from the cursor to the end of the screen on WezTerm in an isolated X11 window (test demo)](../media/f7/f72abe3c3a8a4e4ae550f12544ad3629a5765383d182b653bfd642b5680276d0.png)

**Why this could not be scored**

- Test *no-parameter*: the test could not read the screen to check this
- Test *zero-parameter*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

<sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter` ❔, `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter` ❔, `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

## ❔ Erasing from the top of the screen to the cursor

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Erasing from the top of the screen to the cursor on WezTerm in an isolated X11 window (test demo)](../media/33/333a18db7f8cf6b37318e3797055034a4dd7bc72b81126f1b0c50be6b8b64f2e.png)

**Why this could not be scored**

- Test *erases-before*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

<sub>`ecma-48/erase/ed-one-erases-from-start-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before` ❔, `ecma-48/erase/ed-one-erases-from-start-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-two-erases-whole-screen"></a>

## ❔ Clearing the whole screen

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Clearing the whole screen on WezTerm in an isolated X11 window (test demo)](../media/b0/b0bfe775cb833d9d5e269f70ddad81c500009c8740f736f667fac24e96b8e432.png)

**Why this could not be scored**

- Test *erases-all*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ed-two-erases-whole-screen/README.md)

<sub>`ecma-48/erase/ed-two-erases-whole-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-two-erases-whole-screen#erases-all` ❔, `ecma-48/erase/ed-two-erases-whole-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#erases-all`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-zero-erases-to-end-of-line"></a>

## ❔ Erasing from the cursor to the end of the row

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Erasing from the cursor to the end of the row on WezTerm in an isolated X11 window (test demo)](../media/47/473102f9c484bcdc2b35c4104b47a6ad398c7f93ca7e8aa4c0252766c363eac5.png)

**Why this could not be scored**

- Test *no-parameter*: the test could not read the screen to check this
- Test *zero-parameter*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

<sub>`ecma-48/erase/el-zero-erases-to-end-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter` ❔, `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter` ❔, `ecma-48/erase/el-zero-erases-to-end-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-one-erases-from-start-of-line"></a>

## ❔ Erasing from the start of the row to the cursor

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Erasing from the start of the row to the cursor on WezTerm in an isolated X11 window (test demo)](../media/2a/2af5d40e3363fa64f6a614d35f438f898aed4ddb3cf7180b498b391ef901b2bd.png)

**Why this could not be scored**

- Test *erases-before*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/el-one-erases-from-start-of-line/README.md)

<sub>`ecma-48/erase/el-one-erases-from-start-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-one-erases-from-start-of-line#erases-before` ❔, `ecma-48/erase/el-one-erases-from-start-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#erases-before`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-two-erases-whole-line"></a>

## ❔ Erasing the whole row

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Erasing the whole row on WezTerm in an isolated X11 window (test demo)](../media/eb/ebd28cc3e74ce7919f0379e6088064c1d2b0e65dc922207e510046db4d17a7e6.png)

**Why this could not be scored**

- Test *erases-line*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/el-two-erases-whole-line/README.md)

<sub>`ecma-48/erase/el-two-erases-whole-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-two-erases-whole-line#erases-line` ❔, `ecma-48/erase/el-two-erases-whole-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/erase/el-two-erases-whole-line#erases-line`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-two-erases-whole-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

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

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-da-request-answered"></a>

## ✅ Asking the terminal what kind of device it is

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**What you should see:** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Asking the terminal what kind of device it is on WezTerm in an isolated X11 window (test demo)](../media/13/13ff10eb2976be698ecbd5ec148603e30e659590fcf1cff64d526b0f8daffe1b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/da-request-answered/README.md)

<sub>`ecma-48/reports/da-request-answered` · status verified · tests `ecma-48/reports/da-request-answered#no-parameter` ✅, `ecma-48/reports/da-request-answered#zero-parameter` ✅, `ecma-48/reports/da-request-answered#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on WezTerm in an isolated X11 window (test demo)](../media/8d/8dc7679544426d9b924ab6f0d0ecfc87ab9850bc435f7166a95cae29bd367bc1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

## ✅ Going to the start of the next row in one step

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**What you should see:** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Going to the start of the next row in one step on WezTerm in an isolated X11 window (test demo)](../media/dc/dc0f05bcaae059c5832c678a84b9dd7b52d1cfcbd07d6ba7ab8a9f40aba4c4ec.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

<sub>`ecma-48/scroll/nel-moves-to-start-of-next-line` · status verified · tests `ecma-48/scroll/nel-moves-to-start-of-next-line#one-step` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#two-steps` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

## ✅ Stepping the cursor up one row

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**What you should see:** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Stepping the cursor up one row on WezTerm in an isolated X11 window (test demo)](../media/fe/fe98c7a5ac5e2fb9decddb82cf8b51bc484884ab012ab5ee0910eefb3a279ea5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

<sub>`ecma-48/scroll/ri-moves-cursor-up-one-line` · status verified · tests `ecma-48/scroll/ri-moves-cursor-up-one-line#one-step` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#three-steps` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ❔ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on WezTerm in an isolated X11 window (test demo)](../media/7c/7c3173c46a56a49d574a84b087c95b17242a8cb2887d42ac8859b87ad14fc064.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-bold*: the test could not read the screen attributes this check needs
- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ❔, `ecma-48/sgr/sgr-one-selects-bold#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ❔ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on WezTerm in an isolated X11 window (test demo)](../media/dd/ddc74aeabd87a763f876a73e044dcba6194e8ff0f396634e6a920e3fba11ccd7.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-underline*: the test could not read the screen attributes this check needs
- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ❔, `ecma-48/sgr/sgr-four-selects-underline#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ❔ Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Blinking text on WezTerm in an isolated X11 window (test demo)](../media/13/13950b763432ae9465d6f75469f4fef564b3751fb1f538f7f2d67a540b059f09.gif)

*Change seen during 4.0 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-blink*: the test could not read the screen attributes this check needs
- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ❔, `ecma-48/sgr/sgr-five-selects-blink#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ❔ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on WezTerm in an isolated X11 window (test demo)](../media/98/989e8d0392250e1615918a7b05223f6e1ee748c89d45fd98c200486420a351c3.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-negative-image*: the test could not read the screen attributes this check needs
- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ❔, `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ❔ Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Switching all text styles off at once on WezTerm in an isolated X11 window (test demo)](../media/8e/8ea35a8614d51a3a650a20db07df67c289f5048884ad391b968bbfb466af0977.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *zero-parameter*: the test could not read the screen attributes this check needs
- Test *no-parameter*: the test could not read the screen attributes this check needs
- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ❔, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ❔, `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on WezTerm in an isolated X11 window (test demo)](../media/74/74f4a07bce8a7397177aef1abb2a072911aac164dabf3373e05484f5c4586ff0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status verified · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

## ✅ Removing one tab stop

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop on WezTerm in an isolated X11 window (test demo)](../media/9c/9cc44a5a4fa8c97a97b3f0362b54597d5af5fb876e6f30e6ff969dc9f759496d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

<sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor` · status verified · tests `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#zero-parameter` ✅, `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-no-parameter-means-zero"></a>

## ✅ Removing one tab stop with the short form

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop with the short form on WezTerm in an isolated X11 window (test demo)](../media/3b/3bc6a8e2993cda94d6569711b63ebf67b383d6fec33f86a738e4a1c3e4203659.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

<sub>`ecma-48/tabs/tbc-no-parameter-means-zero` · status verified · tests `ecma-48/tabs/tbc-no-parameter-means-zero#no-parameter` ✅, `ecma-48/tabs/tbc-no-parameter-means-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on WezTerm in an isolated X11 window (test demo)](../media/bd/bd580a76b96f5cbefd6ca7b8cb81bd8ee6844f48090059b76b2d6662289d85d8.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status verified · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ❔ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on WezTerm in an isolated X11 window, enlarged (test designate-special-graphics)](../media/e8/e8328e5358c00409224f341d8f66cbfa0cc8d8d152fcf2e5d6c2e94224ef9fd3.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Switching the main character set on WezTerm in an isolated X11 window, enlarged (test designate-ascii-again)](../media/c7/c70b20e7dcfc7510d5ac5bfe1849c9fcdb22aacf4ef39422cb23bfcd644b9a06.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test designate-special-graphics: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/aa/aab034e8ef83f5d44b76e46d16af0e5847d9baebcc659f5db272f0c32921f8ff.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/ec/ec983da670ce68123c8bb79a35d9e45a4f833e073da1c480d9937d8b77745cca.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test designate-ascii-again: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/a9/a92aadfdb07d1d45c49741a872103056b75e8e509cfc96b44ac8ffe3a3d01e1c.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/c4/c410576a391b03a55c4f1b943c7de4215aec1b87abcf471a712dc8c3f726a842.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *designate-special-graphics*: The cells the test wrote are the same picture this terminal draws for ─│, and not the one it draws for qx. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *designate-ascii-again*: The cells the test wrote are the same picture this terminal draws for qx, and not the one it draws for ─│. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ❔, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165056Z-1880`, primary cold run of a paired acquisition, recorded 2026-11-23T16:50:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a1a82458449bddf38f2c764386fe855b9f11995fedb9383936a93ae79c5259ac.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: glyph comparison

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ❔ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on WezTerm in an isolated X11 window, enlarged (test no-effect-before-so)](../media/c7/c70b20e7dcfc7510d5ac5bfe1849c9fcdb22aacf4ef39422cb23bfcd644b9a06.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Loading the second character set does not switch to it on WezTerm in an isolated X11 window, enlarged (test effect-after-so)](../media/e8/e8328e5358c00409224f341d8f66cbfa0cc8d8d152fcf2e5d6c2e94224ef9fd3.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test no-effect-before-so: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/a9/a92aadfdb07d1d45c49741a872103056b75e8e509cfc96b44ac8ffe3a3d01e1c.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/c4/c410576a391b03a55c4f1b943c7de4215aec1b87abcf471a712dc8c3f726a842.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test effect-after-so: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/aa/aab034e8ef83f5d44b76e46d16af0e5847d9baebcc659f5db272f0c32921f8ff.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/ec/ec983da670ce68123c8bb79a35d9e45a4f833e073da1c480d9937d8b77745cca.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *no-effect-before-so*: The cells the test wrote are the same picture this terminal draws for qx, and not the one it draws for ─│. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *effect-after-so*: The cells the test wrote are the same picture this terminal draws for ─│, and not the one it draws for qx. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ❔, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165056Z-1880`, primary cold run of a paired acquisition, recorded 2026-11-23T16:50:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a1a82458449bddf38f2c764386fe855b9f11995fedb9383936a93ae79c5259ac.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: glyph comparison

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ❔ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on WezTerm in an isolated X11 window, enlarged (test so-then-si)](../media/30/309b9f948d717b612811846c68200f028d4eb00f4d65dce4ed8a8e84b9c3e9d5.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Flipping between the two character sets on WezTerm in an isolated X11 window, enlarged (test shift-lasts)](../media/19/19d5baadc66e0fa447ba4cc217f1c75e735ee40f8c8b13d5bfa6ce0f245bb44e.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test so-then-si: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/c8/c839ed369322be53769f394b02810694349c10dd427e9c062755baad2ec921db.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/29/295f8058750182a968bd572258bba8247c222c144b57c778534aaed193db1921.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test shift-lasts: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/a9/a9a5c6f1db09b4c8c0299956e18562138546ee8acb55d038cedc819b5d098c28.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/fb/fb692935e230719a5c4c2b97b9b20fd2c64a6eddb360ab08371011a94fa1e4da.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *so-then-si*: The cells the test wrote are the same picture this terminal draws for ─q, and not the one it draws for qq or ──. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *shift-lasts*: The rows the test wrote are the same picture this terminal draws for ─── / │, and not the one it draws for qqq / x. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ❔, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165056Z-1880`, primary cold run of a paired acquisition, recorded 2026-11-23T16:50:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a1a82458449bddf38f2c764386fe855b9f11995fedb9383936a93ae79c5259ac.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: glyph comparison
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: glyph comparison

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ❔ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on WezTerm in an isolated X11 window, enlarged (test after-several-shifts)](../media/fb/fb80341dfca6167668c6a852e0c67e2de95ce5bc384d272e67dbb053e6d099ef.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Switching sets does not forget what was loaded on WezTerm in an isolated X11 window, enlarged (test until-redesignated)](../media/23/230f1d10c13037098f1c49cadbf78d400636688dc6e893602eddf6b75b1bf04a.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test after-several-shifts: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/de/de5353efcb0ce83e8a91c7ca1c0ea0353a214ab1bda5343917dc1dd26ac3af2a.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/d1/d139ae9b2d89b4047503faa4f9cc8272bf536813f79e1b5f951509bea32e4ed1.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test until-redesignated: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/8f/8f9e31e8a1d38cab450c95d6c70dadce194047925fa3cdf57027c1afa7276812.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/e1/e112573daa9c8d3641966a4d2861678c151daae4f57b2b8634294b823dd57d16.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *after-several-shifts*: The cell the test wrote is the same picture this terminal draws for ─, and not the one it draws for q. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *until-redesignated*: The cell the test wrote is the same picture this terminal draws for q, and not the one it draws for ─. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ❔, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165056Z-1880`, primary cold run of a paired acquisition, recorded 2026-11-23T16:50:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a1a82458449bddf38f2c764386fe855b9f11995fedb9383936a93ae79c5259ac.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: glyph comparison
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❔ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on WezTerm in an isolated X11 window, enlarged (test scored)](../media/f6/f60fd411a3d424c73a1efdbb46a46670f606016a122f861e776bdb209465770a.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/2c/2cf6ccc0ba0eb15a16909f0c5c976c91d04a093d1623ba823052b5142e2290c2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/66/661fc272fdfe2b66eccb73b6f1b6e59608b1e42334f01d617d81b77c52818fc2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ──q was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165056Z-1880`, primary cold run of a paired acquisition, recorded 2026-11-23T16:50:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a1a82458449bddf38f2c764386fe855b9f11995fedb9383936a93ae79c5259ac.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❔ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on WezTerm in an isolated X11 window, enlarged (test scored)](../media/6b/6b8fad8aaaa99fb69d566f50cdb1761ff225669915bd79e44ca5ae40c0861637.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/2c/2cf6ccc0ba0eb15a16909f0c5c976c91d04a093d1623ba823052b5142e2290c2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/a1/a15cc8a929f63fbf3b962a8327241e300919d4c06cb31cc2c5548603eac75bf9.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165056Z-1880`, primary cold run of a paired acquisition, recorded 2026-11-23T16:50:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a1a82458449bddf38f2c764386fe855b9f11995fedb9383936a93ae79c5259ac.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ❔ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on WezTerm in an isolated X11 window, enlarged (test scored)](../media/f6/f60fd411a3d424c73a1efdbb46a46670f606016a122f861e776bdb209465770a.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/2c/2cf6ccc0ba0eb15a16909f0c5c976c91d04a093d1623ba823052b5142e2290c2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/66/661fc272fdfe2b66eccb73b6f1b6e59608b1e42334f01d617d81b77c52818fc2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ──q was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165056Z-1880`, primary cold run of a paired acquisition, recorded 2026-11-23T16:50:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a1a82458449bddf38f2c764386fe855b9f11995fedb9383936a93ae79c5259ac.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ❔ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on WezTerm in an isolated X11 window, enlarged (test scored)](../media/6b/6b8fad8aaaa99fb69d566f50cdb1761ff225669915bd79e44ca5ae40c0861637.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/2c/2cf6ccc0ba0eb15a16909f0c5c976c91d04a093d1623ba823052b5142e2290c2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/a1/a15cc8a929f63fbf3b962a8327241e300919d4c06cb31cc2c5548603eac75bf9.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165056Z-1880`, primary cold run of a paired acquisition, recorded 2026-11-23T16:50:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a1a82458449bddf38f2c764386fe855b9f11995fedb9383936a93ae79c5259ac.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: Readback: glyph comparison

</details>

<a id="dec-vt52-cursor-cursor-moves-stop-at-edges"></a>

## ❌ VT52 arrow commands move one step and stop at the edge

The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. At the edge of the screen the cursor simply stays put, so a program can push it against an edge without wrapping or scrolling.

**What you should see:** A plus sign marks the middle of a small cross; the letters U, D, R and L cover the dots directly above, below, right and left of it, each written after one VT52 move from the plus sign. The letter E covers the dot in the top-right corner of the screen: it was moved up and right three times each from row 2, column 78, more than there was room for. When the moves do nothing, the letters pile up on the plus sign; when they do not stop at the edge, E is missing from its corner.

![VT52 arrow commands move one step and stop at the edge on WezTerm in an isolated X11 window (test demo)](../media/df/dfe4722346b48069b28e6b9802ccb3803e877c27e267ab00cc42dcacb0cfe9a2.png)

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

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#up`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#down`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#right`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#left`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#top-left-edge`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#bottom-right-edge`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#demo`: reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-h-homes-cursor"></a>

## ❌ The VT52 home command

The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. Programs written for it use it before redrawing the screen.

**What you should see:** The letter H covers the dot in the top-left corner: it was written after the VT52 home command, sent with the cursor near the bottom of the screen. When the command is ignored, H appears near the bottom instead and the dot stays visible.

![The VT52 home command on WezTerm in an isolated X11 window (test demo)](../media/18/1827010550100bdb91a9d9539b16cf813b4899d2c82a4a61db9c789626b286be.png)

**What went wrong**

- Test *from-middle*: expected the terminal to report the cursor at row 1, column 1; it reported row 12, column 40
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 20, column 58

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-h-homes-cursor/README.md)

<sub>`dec-vt52/cursor/esc-h-homes-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-h-homes-cursor#from-middle` ❌, `dec-vt52/cursor/esc-h-homes-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#from-middle`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#demo`: reprobed after DECSCL: level 5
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

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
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

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.

</details>

<a id="dec-vt52-cursor-esc-i-moves-cursor-up"></a>

## ❌ The VT52 reverse line feed moves up a row

The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping.

**What you should see:** The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot.

![The VT52 reverse line feed moves up a row on WezTerm in an isolated X11 window (test demo)](../media/37/3771ad69e16482ceee5cf61ee1121970db15b610a0f94fc9323351118f8c4625.png)

**What went wrong**

- Test *one-line*: expected the terminal to report the cursor at row 9, column 10; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 9, column 20; it reported row 10, column 33

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-i-moves-cursor-up/README.md)

<sub>`dec-vt52/cursor/esc-i-moves-cursor-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-i-moves-cursor-up#one-line` ❌, `dec-vt52/cursor/esc-i-moves-cursor-up#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#one-line`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#demo`: reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-j-erases-to-end-of-screen"></a>

## ❌ The VT52 erase to the end of the screen

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

**What you should see:** Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

![The VT52 erase to the end of the screen on WezTerm in an isolated X11 window (test demo)](../media/60/60330e86fbd65d75e2b6862c19a14489b7c217a45e889bbd8070093a77d84a4c.png)

**What went wrong**

- Test *cursor-stays*: expected the terminal to report the cursor at row 5, column 10; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 9, column 40; it reported row 4, column 71

**Why this could not be scored**

- Test *erases*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md)

<sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen` · status draft · tests `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays` ❌, `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases` ❔, `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback); reprobed after DECSCL: level 5
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo`: reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-k-erases-to-end-of-line"></a>

## ❌ The VT52 erase to the end of the line

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

**What you should see:** Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

![The VT52 erase to the end of the line on WezTerm in an isolated X11 window (test demo)](../media/8f/8fc1bcb7a22fd36378acdded2b59fa09e88338ebb2136d352b6964fb8a0296a3.png)

**What went wrong**

- Test *cursor-stays*: expected the terminal to report the cursor at row 5, column 10; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 6, column 40; it reported row 8, column 2

**Why this could not be scored**

- Test *erases*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/erase/esc-k-erases-to-end-of-line/README.md)

<sub>`dec-vt52/erase/esc-k-erases-to-end-of-line` · status draft · tests `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays` ❌, `dec-vt52/erase/esc-k-erases-to-end-of-line#erases` ❔, `dec-vt52/erase/esc-k-erases-to-end-of-line#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#erases`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback); reprobed after DECSCL: level 5
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#demo`: reprobed after DECSCL: level 5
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

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.

</details>

<a id="dec-vt52-reports-esc-z-identifies-as-vt52"></a>

## 🚫 Identifying VT52 compatibility mode

A program can ask whether a terminal is using the older VT52 commands. A VT100 in that compatibility mode answers with a fixed three-character code. A physical VT52 has a different identifier.

**What you should see:** The terminal was switched to VT52 commands and asked to identify itself. The line "Terminal answered:" shows ESC / Z, matching the correct compatibility-mode answer printed above it. "(no answer)" or a different code does not match the VT100's VT52-mode reply.

![Identifying VT52 compatibility mode on WezTerm in an isolated X11 window (test demo)](../media/ed/ed5d589898a18dc0fb474ff302c475e1bf0033c78ae37dd59d13a81254a67028.png)

**What went wrong**

- Test *answered*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/reports/esc-z-identifies-as-vt52/README.md)

<sub>`dec-vt52/reports/esc-z-identifies-as-vt52` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/reports/esc-z-identifies-as-vt52#answered` 🚫, `dec-vt52/reports/esc-z-identifies-as-vt52#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#answered`: no reply before the sentinel; reprobed after DECSCL: level 5
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#demo`: no reply before the sentinel; reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-scroll-esc-i-at-top-scrolls-down"></a>

## ❌ The VT52 reverse line feed scrolls back at the top

On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. Programs use it to scroll back through text.

**What you should see:** The top row is empty except for an S written there after the scroll, and the line "was on row 1" now sits on row 2, "was on row 2" on row 3. When the command does not scroll, the title and those lines stay where they were and S overwrites the title's first letter.

![The VT52 reverse line feed scrolls back at the top on WezTerm in an isolated X11 window (test demo)](../media/f5/f547e31e42b2a9ddc0608d42d24346084c3d93ad80e329348973b6d7dfcda2cb.png)

**What went wrong**

- Test *scrolls*: expected the terminal to report the cursor at row 1, column 1; it reported row 2, column 5
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 4, column 48

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md)

<sub>`dec-vt52/scroll/esc-i-at-top-scrolls-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls` ❌, `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T224841Z-2e71`, primary cold run of a paired acquisition, recorded 2026-12-18T22:48:41Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo`: reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ❔ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on WezTerm in an isolated X11 window, enlarged (test line-pieces)](../media/30/30ce6ca79c4aa49bf563f7d5d603644c930bdeeeb849d85f4ce5988dadc8c558.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Drawing boxes with the line-drawing characters on WezTerm in an isolated X11 window, enlarged (test ascii-unaffected)](../media/17/174252367f81d767501140d5bd15eb92d96c9c293af08fc4117174064c30d44a.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test line-pieces: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/b7/b73fe2cddf25fb9756e36062b190f6b5f3ed0f14e2e947c5fe0b983bc012e5c5.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/7a/7aecfa6219a7f36e44ebe6662e219999ed8e6da8ea09bb2770bb467552bc9964.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test ascii-unaffected: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/e6/e6d021e9da45d3a84020c1edbd5c7793b29d4f86f7c789ee2a0963b3b7bbe594.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/2b/2bcc669c25e7e5a201ec9c6c439ee559581c9cf0cdcb7156056ee4cbb9da07cf.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *line-pieces*: The cells the test wrote are the same picture this terminal draws for ┘┐┌└┼─├┤┴┬│, and not the one it draws for jklmnqtuvwx. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *ascii-unaffected*: The cells the test wrote are the same picture this terminal draws for ABC. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ❔, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165056Z-1880`, primary cold run of a paired acquisition, recorded 2026-11-23T16:50:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a1a82458449bddf38f2c764386fe855b9f11995fedb9383936a93ae79c5259ac.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: Readback: glyph comparison
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: Readback: glyph comparison

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ❔ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![The British character set shows a pound sign for # on WezTerm in an isolated X11 window, enlarged (test pound)](../media/4e/4e52d00b10adbf0685dc3175fd26778fcd5565d4ef77310ca12dbf8a8adc9e09.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![The British character set shows a pound sign for # on WezTerm in an isolated X11 window (test demo)](../media/23/2304e0d9b1dee6e0ae76029cd18a77066318ab4a44d39b1866f03688d2dece98.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![The British character set shows a pound sign for # on WezTerm in an isolated X11 window, enlarged (test demo)](../media/35/35c6e3fe5644a40b373c651351082c6fed31f34c2c21bda69f6e1bca7d8898a9.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test pound: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/3a/3a24f5a0cc1860a90422b8de0dde02bc2b042d4bff263554060a05a8a493d175.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/2f/2f7277ce24fd78b6f68e731b6a5463f2009bc29271643bc1f55e1a6bc57b9de3.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/23/2304e0d9b1dee6e0ae76029cd18a77066318ab4a44d39b1866f03688d2dece98.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/07/078d6bb6ed9af795197b0a30f89712e288841fddb2dc608866dd630c7d49754f.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *pound*: The cells the test wrote are the same picture this terminal draws for £1£, and not the one it draws for #1#. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *demo*: The cells the test wrote are the same picture this terminal draws for £1ABC, and not the one it draws for #1ABC. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status verified-provisional · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ❔, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T141008Z-ef2f`, primary cold run of a paired acquisition, recorded 2026-12-01T14:10:08Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `bff5491505e027923a9441e818704991aac416fb`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment bd1384f4b53bb73fe99789a793e9ade05e0fc1f96d1b8b17a16ab943010e28fe.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: Readback: glyph comparison
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: Readback: glyph comparison

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on WezTerm in an isolated X11 window (test demo)](../media/54/548d8865c47fce46dd5ce4a6e55c98ae1717838fe418f6d443caa1cd2851fcc3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-zero-parameter-means-one"></a>

## ✅ A zero row or column in a cursor jump means 1

DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this.

**What you should see:** On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![A zero row or column in a cursor jump means 1 on WezTerm in an isolated X11 window (test demo)](../media/6a/6ae0225e5f8e7578aef26d551f357452ccfb20f4fc1368e4382b7964a8b9723e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-zero-parameter-means-one/README.md)

<sub>`dec-vt100/cursor/cup-zero-parameter-means-one` · status verified · tests `dec-vt100/cursor/cup-zero-parameter-means-one#both-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#line-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#column-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on WezTerm in an isolated X11 window (test demo)](../media/fd/fd057533eb0a3479d5c05a3a06a206603d64d4f9049a3729276e08ac749f7533.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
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

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/cuu-stops-at-top-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

## ✅ Moving the cursor down stops at the bottom of the scrolling region

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Moving the cursor down stops at the bottom of the scrolling region on WezTerm in an isolated X11 window (test demo)](../media/a0/a04e0e513976858148a71bf3fcea34d3814f31d44eabdda49f0da7f6d40a195b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

<sub>`dec-vt100/cursor/cud-stops-at-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cud-stops-at-bottom-margin#inside-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#screen-bottom` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#below-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/cud-stops-at-bottom-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuf-stops-at-right-margin"></a>

## ✅ Moving the cursor right stops at the right edge

When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. Programs use this to reach the right edge without knowing how wide the screen is.

**What you should see:** The letters A and B sit in the last column of rows 5 and 7, at the far right, each at the end of the arrow that points to its place. A was moved right 200 columns from the start of its row, B 40 columns from column 60. When the cursor wraps instead of stopping, the letters land at the start of rows 6 and 8, under the arrows.

![Moving the cursor right stops at the right edge on WezTerm in an isolated X11 window (test demo)](../media/07/0782eba8fd9034cebf389e43d10f58f20ed98426477ceac317e012ec33d091f9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cuf-stops-at-right-margin/README.md)

<sub>`dec-vt100/cursor/cuf-stops-at-right-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuf-stops-at-right-margin#from-start-of-line` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#near-the-edge` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/cuf-stops-at-right-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cub-stops-at-left-margin"></a>

## ✅ Moving the cursor left stops at the left edge

When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. Programs rely on this to return to the start of a line without counting.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was moved left 99 columns from column 40, B 3 columns from column 2. When the cursor wraps back instead of stopping, a letter lands at the end of the row above and its dot stays visible.

![Moving the cursor left stops at the left edge on WezTerm in an isolated X11 window (test demo)](../media/75/756eed32a246232fb8a4f78ced70f819ef953b6ef9139bb21db2641c5a7b9095.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cub-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/cub-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cub-stops-at-left-margin#far-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#just-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/cub-stops-at-left-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-treat-zero-as-one"></a>

## ✅ A cursor move of zero steps moves one step

DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. Software written for DEC terminals sometimes sends 0, and on a terminal that reads it literally the cursor would not move at all.

**What you should see:** A plus sign marks the middle of a small cross on row 10. The letters U, D, R and L cover the dots directly above, below, right and left of it: each was written after moving the cursor 0 steps from the plus sign. When 0 means no movement, the letters all land on the plus sign itself (only the last, L, stays visible there) and the four dots remain.

![A cursor move of zero steps moves one step on WezTerm in an isolated X11 window (test demo)](../media/5a/5adbf75cdaf016c4b094c5e3e484780cdba60877e21d19e838e8c8629970fd13.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md)

<sub>`dec-vt100/cursor/cursor-moves-treat-zero-as-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuu-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cud-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuf-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cub-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/cursor-moves-treat-zero-as-one#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-never-scroll"></a>

## ❔ Moving the cursor never scrolls the screen

Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. Only line feeds and the index commands scroll; full-screen programs depend on this to move around without disturbing what is drawn.

**What you should see:** The title stays on the top row and the line "bottom row: this text must stay on row 24" stays on the bottom row, with the letters T and B covering the dots that mark where the cursor ended after moving 5 rows up from the top and 5 rows down from the bottom. When cursor movement scrolls, the title or the bottom line moves off its row and a blank row appears.

![Moving the cursor never scrolls the screen on WezTerm in an isolated X11 window (test demo)](../media/36/365c073caae4935c869cc1eccca59846a17f29eb43a4b586b9c949d464475ed9.png)

**Why this could not be scored**

- Test *cud-at-bottom*: the test could not read the screen to check this
- Test *cuu-at-top*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-never-scroll/README.md)

<sub>`dec-vt100/cursor/cursor-moves-never-scroll` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom` ❔, `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top` ❔, `dec-vt100/cursor/cursor-moves-never-scroll#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-bs-stops-at-left-margin"></a>

## ✅ Backspace in the first column stays put

Backspace moves the cursor one place to the left. In the first column there is nowhere to go, so a DEC terminal leaves the cursor where it is instead of jumping to the end of the line above; programs that send extra backspaces to be sure they reached the start of a line depend on it.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was written after five backspaces from column 3, B after three backspaces from column 1. When backspace wraps to the line above, a letter turns up at the end of the row above its dot and the dot stays visible.

![Backspace in the first column stays put on WezTerm in an isolated X11 window (test demo)](../media/fb/fbff45afc9541f2da36fb270b5e5e42b9567238c1ef4977ab7d04d036d4fa60e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/bs-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/bs-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/bs-stops-at-left-margin#at-column-one` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#several-past-the-edge` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/bs-stops-at-left-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-vt-and-ff-act-as-line-feed"></a>

## ✅ Vertical tab and form feed act as a line feed

Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. A DEC terminal simply moves the cursor down one row for each of them, as for an ordinary line feed, so text meant for a printer still comes out readable on the screen.

**What you should see:** The letters V and F cover the dots on rows 6 and 9, column 20: each was written after one vertical tab or form feed sent from the row above, column 20. The legend stays on screen. When form feed clears the screen, everything above F disappears; when either control jumps elsewhere, its letter lands on another row and its dot stays visible.

![Vertical tab and form feed act as a line feed on WezTerm in an isolated X11 window (test demo)](../media/c8/c81ea30567f73e87590c08ecfb8fe86490dd04033ca66524425ed29e3ccdc5d3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md)

<sub>`dec-vt100/cursor/vt-and-ff-act-as-line-feed` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/vt-and-ff-act-as-line-feed#vt` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-cursor-position"></a>

## ✅ Saving and restoring the cursor position

A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly.

**What you should see:** The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write "far away". When restoring fails, A appears right after "far away" in the bottom-right corner, or at the top-left corner, and the dot stays visible.

![Saving and restoring the cursor position on WezTerm in an isolated X11 window (test demo)](../media/fb/fbe9abfc22770cc7607635f8c879284fc48f117b6d0a644df813e30839887f3d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-cursor-position/README.md)

<sub>`dec-vt100/cursor/decsc-saves-cursor-position` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-cursor-position#restores-position` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#after-writing` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/decsc-saves-cursor-position#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ❔ Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

![Saving and restoring the text style on WezTerm in an isolated X11 window (test demo)](../media/70/70f9ba573959966bcf748f20beac362534022376c1727320a86f04d517c2d387.gif)

*Change seen during 4.0 seconds (target region).*

**Why this could not be scored**

- Test *restores-blink*: the test could not read the screen attributes this check needs
- Test *restores-reverse*: the test could not read the screen attributes this check needs
- Test *restores-plain*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink` ❔, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse` ❔, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain` ❔, `dec-vt100/cursor/decsc-saves-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ❔ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on WezTerm in an isolated X11 window, enlarged (test restores-line-drawing)](../media/de/de890236b3a227786348c65433620d82400cb08f7c78cdd196b3025572be82e1.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Saving and restoring the character set on WezTerm in an isolated X11 window, enlarged (test restores-ascii)](../media/0d/0d376853691529db98b7b7835b020fa05336c2fdeabf065e9a01979bb9f0b07e.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test restores-line-drawing: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/de/de5353efcb0ce83e8a91c7ca1c0ea0353a214ab1bda5343917dc1dd26ac3af2a.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/d1/d139ae9b2d89b4047503faa4f9cc8272bf536813f79e1b5f951509bea32e4ed1.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test restores-ascii: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/8f/8f9e31e8a1d38cab450c95d6c70dadce194047925fa3cdf57027c1afa7276812.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/e1/e112573daa9c8d3641966a4d2861678c151daae4f57b2b8634294b823dd57d16.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *restores-line-drawing*: The cell the test wrote is the same picture this terminal draws for ─, and not the one it draws for q. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *restores-ascii*: The cell the test wrote is the same picture this terminal draws for q, and not the one it draws for ─. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ❔, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165056Z-1880`, primary cold run of a paired acquisition, recorded 2026-11-23T16:50:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a1a82458449bddf38f2c764386fe855b9f11995fedb9383936a93ae79c5259ac.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: Readback: glyph comparison
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: Readback: glyph comparison

</details>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ✅ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

![Saving and restoring origin mode on WezTerm in an isolated X11 window (test demo)](../media/a5/a5a647ed0a979d4a74928caede47a0833864299905184ae1ecb80605a61333e6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-leaves-cursor-in-place"></a>

## ✅ Erasing part of the screen leaves the cursor where it is

A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. The cursor does not move, so the program can carry on writing at the same place.

**What you should see:** The rows above row 8 and the start of row 8 were erased, then the letter B was written: it sits right after the arrow on row 8. Rows 9 to 15 still show their x's. Everything after row 16, column 40 was erased, then A was written: it sits right after the arrow on row 16. When an erase moves the cursor, B or A appears somewhere else, often in a corner.

![Erasing part of the screen leaves the cursor where it is on WezTerm in an isolated X11 window (test demo)](../media/e7/e7c853d310f01b9feba8b4f1c2d228239870d43134c77f73a732eaa40b7ec368.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-leaves-cursor-in-place#ed-default` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-zero` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-one` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/erase/ed-leaves-cursor-in-place#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-two-leaves-cursor-in-place"></a>

## ✅ Clearing the whole screen does not move the cursor

Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. Some other terminals (the IBM PC's ANSI.SYS, for one) do move it home, so a program that relies on either behaviour can draw in the wrong place.

**What you should see:** The screen was full of x's and was cleared while the cursor was on row 12, column 40; then the letter A was written. A sits right after the arrow on row 12. When clearing moves the cursor home, A appears in the top-left corner (overwriting the title's first letter) and nothing follows the arrow.

![Clearing the whole screen does not move the cursor on WezTerm in an isolated X11 window (test demo)](../media/9d/9d95737b8b65283aaa439caad5be8dc38e328c9467695d75db3367990785f78a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-two-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-two-leaves-cursor-in-place#mid-screen` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#last-line` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-el-leaves-cursor-in-place"></a>

## ✅ Erasing part of a line leaves the cursor where it is

A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. The cursor stays where it was, so the program can write straight away.

**What you should see:** Rows 6, 8 and 10 were full of x's. On row 6 everything from column 40 on was erased, on row 8 everything up to column 40, and row 10 completely, each time with the cursor on column 40; then A, B and C were written. A follows the remaining x's on row 6; B and C sit right after their arrows on rows 8 and 10. When an erase moves the cursor, the letter appears at the start or end of its row instead.

![Erasing part of a line leaves the cursor where it is on WezTerm in an isolated X11 window (test demo)](../media/b4/b4177483dbe6f8739c537f1ffd461feaf8f4a0a300e0aa4bfbc6e3750454c6e0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/el-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/el-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/el-leaves-cursor-in-place#el-zero` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-one` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-two` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/erase/el-leaves-cursor-in-place#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

## ✅ Arrow keys switch their reports

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Arrow keys switch their reports on WezTerm in an isolated X11 window (test demo)](../media/25/25962afd2e22510436506930154ef175f9a135b7239dc72d9d83acc28b0d66cc.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

<sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding` · status draft · tests `dec-vt100/keyboard/decckm-selects-cursor-encoding#scored` ✅, `dec-vt100/keyboard/decckm-selects-cursor-encoding#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpam-selects-application-keypad"></a>

## ❌ The keypad can send application reports

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. They send short escape reports instead of a number and carriage return.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad can send application reports on WezTerm in an isolated X11 window (test demo)](../media/96/967ec9ef90aea5e5963f9cc5a5221f73541af908b3ffe86299faefae82d47bce.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC O q`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `ESC O q`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/keyboard/deckpam-selects-application-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpam-selects-application-keypad` · status draft · tests `dec-vt100/keyboard/deckpam-selects-application-keypad#scored` ❌, `dec-vt100/keyboard/deckpam-selects-application-keypad#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#scored`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#demo`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpnm-restores-numeric-keypad"></a>

## ❌ The keypad returns to numbers

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad returns to numbers on WezTerm in an isolated X11 window (test demo)](../media/e5/e5fe1cdc327ca595e62b3dc3bc4ab1b3eca029826906c2c728f957b27b6d4d9a.png)

**What went wrong**

- Test *scored*: expected the terminal to send `1`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `1`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpnm-restores-numeric-keypad` · status draft · tests `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored` ❌, `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Exact check for test `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored`: expected `(:INPUT (:BYTES 49))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Exact check for test `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo`: expected `(:INPUT (:BYTES 49))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on WezTerm in an isolated X11 window (test demo)](../media/91/91dbe1ec664f60078ea31c37a4ed946f7c89735717a30e830a82a41858e1fe42.png)

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 60
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

One behaviour on this card relies on this one and was not scored: [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdhl-halves-line-width"></a>

## ❌ Double-height lines hold half as many characters

A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. Each of those rows holds only half as many characters as an ordinary line.

**What you should see:** Rows 5 and 6 together show "BIG" in double-height letters (the top halves on row 5, the bottom halves on row 6), each row ending in half of a big Z at the right edge of the screen. When double height is not supported, "BIG" appears twice in ordinary letters and each Z sits in column 40, the middle of the screen.

![Double-height lines hold half as many characters on WezTerm in an isolated X11 window (test demo)](../media/34/34cfb16c47da3ab11ea2f0974f076f0d120638eb6b4f171360512573cf4ecccc.png)

**What went wrong**

- Test *top-half*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *bottom-half*: expected the terminal to report the cursor at row 6, column 40; it reported row 6, column 80
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdhl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdhl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdhl-halves-line-width#top-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#bottom-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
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

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ❌ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on WezTerm in an isolated X11 window (test demo)](../media/9f/9f6e34808c22fa57697ad49e62a0db3d7196c9ec366095944db710e834bc8c43.png)

**What went wrong**

- Test *set-gives-132*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 7, column 132; it reported row 7, column 80

One behaviour on this card relies on this one and was not scored: [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ❌, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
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

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.

</details>

<a id="dec-vt100-modes-lnm-applies-to-vt-and-ff"></a>

## ✅ New-line mode also applies to vertical tab and form feed

On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. The terminal treats vertical tab and form feed as line feeds, so in this mode they too go to the start of the next line.

**What you should see:** The letters V and F cover the dots at the start of rows 6 and 9: each was written after one vertical tab or form feed sent from column 30 of the row above, with new-line mode on. When new-line mode does not apply to them, the letters land in column 30 of those rows and the dots stay visible.

![New-line mode also applies to vertical tab and form feed on WezTerm in an isolated X11 window (test demo)](../media/9a/9a45d2df812ec12cbb96d3e2bfbdef466867e2f95eae4574d0becdb8bff8667b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md)

<sub>`dec-vt100/modes/lnm-applies-to-vt-and-ff` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/lnm-applies-to-vt-and-ff#vt` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#ff` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/modes/lnm-applies-to-vt-and-ff#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decscnm-is-a-mode"></a>

## ❌ Switching the whole screen to dark-on-light

A DEC terminal can turn its whole screen to dark letters on a light background and back. Programs use it as a visual bell, flashing the screen instead of beeping. This checks that the terminal keeps track of the setting; how the screen actually looks is checked from the pictures.

**What you should see:** The whole screen is light with dark letters, and the text says so. When the screen stays dark with light letters, the setting was ignored.

![Switching the whole screen to dark-on-light on WezTerm in an isolated X11 window (test demo)](../media/84/8453c6995290320e8b1aaaad074aa27fa865eb374e86562201e14bc27cc5c460.png)

**What went wrong**

- Test *set*: expected the terminal to report mode `?5` as set; it said it does not recognise that mode
- Test *reset*: expected the terminal to report mode `?5` as reset; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/decscnm-is-a-mode/README.md)

<sub>`dec-vt100/modes/decscnm-is-a-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/decscnm-is-a-mode#set` ❌, `dec-vt100/modes/decscnm-is-a-mode#reset` ❌, `dec-vt100/modes/decscnm-is-a-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Exact check for test `dec-vt100/modes/decscnm-is-a-mode#set`: expected `(:MODE (:DEC 5) :SET)`; observed `(:MODE (:DEC 5) :NOT-RECOGNISED 0)`
- Exact check for test `dec-vt100/modes/decscnm-is-a-mode#reset`: expected `(:MODE (:DEC 5) :RESET)`; observed `(:MODE (:DEC 5) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decanm-reset-enters-vt52-mode"></a>

## ❌ Switching to the older VT52 command set

A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. After the switch, a VT52 command such as "cursor up" is obeyed; switching back restores the normal commands.

**What you should see:** The letter A covers the dot on row 8, column 20. It was written after the switch to VT52 commands, two VT52 "cursor up" commands from row 10, and the switch back. When the switch is ignored, the VT52 commands do nothing and A lands on row 10, under the dot; stray characters may also appear there.

![Switching to the older VT52 command set on WezTerm in an isolated X11 window (test demo)](../media/8f/8f6399991ec3300231a1334864666fe808008e5859589702c17ee7fa7bcbd882.png)

**What went wrong**

- Test *esc-a-moves-up*: expected the terminal to report the cursor at row 8, column 10; it reported row 10, column 10
- Test *demo*: expected the terminal to report the cursor at row 8, column 20; it reported row 10, column 20

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/decanm-reset-enters-vt52-mode/README.md)

<sub>`dec-vt100/modes/decanm-reset-enters-vt52-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up` ❌, `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up`: reprobed after DECSCL: level 5
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo`: reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decscnm-reverses-screen"></a>

## ❔ Reversing the screen colours

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**What you should see:** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Reversing the screen colours on WezTerm in an isolated X11 window (test scored)](../media/0b/0b6e7f298293922a7d7078129bb4dbe5ab37d4eeb7bf34436f04556e81633b26.png)

![Reversing the screen colours on WezTerm in an isolated X11 window (test demo)](../media/0b/0b6e7f298293922a7d7078129bb4dbe5ab37d4eeb7bf34436f04556e81633b26.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The picture has not been compared with an approved picture for this terminal.
- Test *demo*: The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/rendering/decscnm-reverses-screen/README.md)

<sub>`dec-vt100/rendering/decscnm-reverses-screen` · status draft · tests `dec-vt100/rendering/decscnm-reverses-screen#scored` incomparable, `dec-vt100/rendering/decscnm-reverses-screen#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❔ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

![A line of wider letters on WezTerm in an isolated X11 window (test scored)](../media/76/7678a3087d93ccee60423be03ae81d80225acf8e2ec9b1cf68495bbede501180.png)

![A line of wider letters on WezTerm in an isolated X11 window (test demo)](../media/76/7678a3087d93ccee60423be03ae81d80225acf8e2ec9b1cf68495bbede501180.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The picture has not been compared with an approved picture for this terminal.
- Test *demo*: The picture has not been compared with an approved picture for this terminal.
- Test *glyph*: no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile; not scored.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#scored` incomparable, `dec-vt100/rendering/decdwl-doubles-glyph-width#demo` incomparable, `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ❔ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

![Two rows make one tall line on WezTerm in an isolated X11 window (test scored)](../media/6a/6a77cf60572824bcb1ab3efeb510bfca91d954e077df551bcfe9ebab68656cfe.png)

![Two rows make one tall line on WezTerm in an isolated X11 window (test demo)](../media/6a/6a77cf60572824bcb1ab3efeb510bfca91d954e077df551bcfe9ebab68656cfe.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The picture has not been compared with an approved picture for this terminal.
- Test *demo*: The picture has not been compared with an approved picture for this terminal.
- Test *glyph*: no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile; not scored.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#scored` incomparable, `dec-vt100/rendering/decdhl-draws-two-halves#demo` incomparable, `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on WezTerm in an isolated X11 window (test demo)](../media/92/927b8a659f7efaca9d2de279852a2b7ed58dfe68b6b58c0a7bd36c7057c294ee.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#home-of-region`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT102

Asked what kind of device it is, a VT102 answers with the code for a VT102. Programs use the answer to tell a VT102 from a VT100, and so to know they can use the VT102's extra editing functions: deleting characters, inserting and deleting lines, and insert mode.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 6 c, matching the correct answer printed below it. A VT100-style answer such as ESC \[ ? 1 ; 2 c, or any other code, means the terminal is not identifying as a VT102.

![Identifying as a VT102 on WezTerm in an isolated X11 window (test demo)](../media/98/984fbc79f29982d4c7c55f347e515a3ae1fbb8e197c13b8c7cf69aed9e4a1540.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 6 5 ; 4 ; 6 ; 1 8 ; 2 2 ; 5 2 c`
- Test *demo*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 6 5 ; 4 ; 6 ; 1 8 ; 2 2 ; 5 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt102)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt102 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-reply-timing"></a>

## ✅ How long a full reset keeps the terminal from answering

A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. This check measures that pause. It resets the terminal, asks for the cursor position on a fixed timetable, notes when the first answer comes back and counts every answer. It then waits for a quiet line before reading the screen state once. The same timetable without the reset is the comparison. This is a measurement for the test suite's own use, not a conformance check.

**What you should see:** The top rows explain the check: rows 5 to 10 were a scrolling region with origin mode on, then the terminal was fully reset and left alone for ten seconds before it was asked three times where its cursor was. Row 15 is empty: a line written there before the reset was erased by it. The bottom row starts with the letter A, written after a jump to row 99, and after a gap reads "&lt;- A belongs here". If an answer is missing or the jump does not reach the bottom row, the check stops before the picture is taken and reports why, including how long the terminal stayed silent.

![How long a full reset keeps the terminal from answering on WezTerm in an isolated X11 window (test demo)](../media/d6/d65cf4d1ba2fdf623e71fb8793e3181cb8397aaa36e808574382c94eaf2eeee4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-reply-timing/README.md)

<sub>`dec-vt100/reset/ris-reply-timing` · status draft · tests `dec-vt100/reset/ris-reply-timing#immediate-control` ✅, `dec-vt100/reset/ris-reply-timing#immediate` ✅, `dec-vt100/reset/ris-reply-timing#delayed-control` ✅, `dec-vt100/reset/ris-reply-timing#delayed` ✅, `dec-vt100/reset/ris-reply-timing#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-resets-margins-and-origin-mode"></a>

## ✅ A full reset removes the scrolling region

The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. Settings the user chose in the terminal's setup screen (such as automatic wrapping and tab stops) come back from that setup, so they are not checked here.

**What you should see:** The screen was reset with a scrolling region (rows 5 to 10) and origin mode on; afterwards this explanation was drawn and the letter A written after a jump to row 99. A covers the dot at the start of the bottom row. When the region or origin mode survives the reset, A lands on row 10 or is mixed into the explanation, and the dot stays visible.

![A full reset removes the scrolling region on WezTerm in an isolated X11 window (test demo)](../media/f5/f5f6c7dfade991c2cbe70c87a7692504084990c3ab7fce8afdb6cf765001c7d1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/ris-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-fills-screen-with-e"></a>

## ❔ The screen-alignment test pattern

DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. Terminal test suites use the same command to fill the screen quickly, so emulators are expected to support it.

**What you should see:** The whole screen is filled with the letter E, except for a box in the middle holding this explanation. A star sits in the top-left corner: it was written right after the pattern was drawn, so the cursor was at home. When the pattern is not supported, the screen is empty around the box; when the cursor stays where it was, the star is elsewhere.

![The screen-alignment test pattern on WezTerm in an isolated X11 window (test demo)](../media/25/25cc047669b8c2fd7af00a709d39c997fcd506702b72541e4e450503cb2086bf.png)

**Why this could not be scored**

- Test *fills*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reset/decaln-fills-screen-with-e/README.md)

<sub>`dec-vt100/reset/decaln-fills-screen-with-e` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/decaln-fills-screen-with-e#homes` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#fills` ❔, `dec-vt100/reset/decaln-fills-screen-with-e#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/reset/decaln-fills-screen-with-e#fills`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/reset/decaln-fills-screen-with-e#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-resets-margins-and-origin-mode"></a>

## ✅ The test pattern also removes the scrolling region

Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. Test programs use the pattern as a quick way to start from a known screen, so the cursor rules afterwards must be the ordinary ones.

**What you should see:** The screen is full of E's except a box in the middle holding this explanation. The bottom-left corner shows the letter A instead of an E: before the pattern, rows 5 to 10 were a scrolling region with origin mode on, and A was written after a jump to row 99 once the pattern had been drawn. When the region or origin mode survives, A replaces an E at the start of row 10 instead and the bottom-left corner shows E.

![The test pattern also removes the scrolling region on WezTerm in an isolated X11 window (test demo)](../media/a0/a06eb321f893c14a1de28ae46c8595411c954f97e4a6e339a3cf73468dc59b49.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/decaln-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reset/decaln-resets-margins-and-origin-mode#origin-mode-reset` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#margins-removed` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/reset/decaln-resets-margins-and-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on WezTerm in an isolated X11 window (test demo)](../media/bc/bcd7fbf3af867df4c6b38a3f39e69f9788f2f5d918f2285351678bcd9db3b0f9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ✅ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Setting a scrolling region with origin mode on sends the cursor to the top of the region on WezTerm in an isolated X11 window (test demo)](../media/b7/b7442104128faa926b0adee5a45953240770dc1ac8dcbe54c807cdea61662757.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ✅, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T233856Z-ae5a`, primary cold run of a paired acquisition, recorded 2026-12-18T23:38:56Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

## ✅ A scrolling region must be at least two rows

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

![A scrolling region must be at least two rows on WezTerm in an isolated X11 window (test demo)](../media/14/149148d267c38a7d160df29c24412205ad18b93bde61449a9c87e1943a3b1d13.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

<sub>`dec-vt100/scroll/decstbm-rejects-single-line-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-rejects-single-line-region#one-line` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#bottom-above-top` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/scroll/decstbm-rejects-single-line-region#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-defaults-to-full-screen"></a>

## ✅ Leaving out the region's limits means the whole screen

When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. Sending it with no numbers at all is how programs switch the region off again before they exit.

**What you should see:** The letters A and B cover the dots on the bottom row and C covers the dot on row 10. Each was written after moving the cursor down 99 rows: after a region was cleared with no limits (A), after a region with only a top row, 5 (B), and after a region with only a bottom row, 10 (C). When a missing limit is not taken as the edge of the screen, a letter stops on an earlier row and its dot stays visible.

![Leaving out the region's limits means the whole screen on WezTerm in an isolated X11 window (test demo)](../media/5f/5f88d1abe2d9ff31598b2920efa9a613a0304638321b623b340d4b5c515e7aa2.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md)

<sub>`dec-vt100/scroll/decstbm-defaults-to-full-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-defaults-to-full-screen#no-parameters` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#top-only` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#bottom-only` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/scroll/decstbm-defaults-to-full-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-moves-down-one-line"></a>

## ✅ Index: moving down one row

With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. Later DEC terminals keep that column even with the setting on, but the VT100 is documented as an exception, so this check uses the setting off.

**What you should see:** The letters A and B cover the dots on rows 6 and 10, column 20: A was written after one index from row 5, B after two from row 8. When index does not move the cursor, the letters land on rows 5 and 8; when it also returns to the first column, they land at the start of the row.

![Index: moving down one row on WezTerm in an isolated X11 window (test demo)](../media/67/67690aeeed86f6df4c7c890636a40078c55673d6555a5cc02bbad22908813f48.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-moves-down-one-line/README.md)

<sub>`dec-vt100/scroll/ind-moves-down-one-line` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-moves-down-one-line#one-step` ✅, `dec-vt100/scroll/ind-moves-down-one-line#two-steps` ✅, `dec-vt100/scroll/ind-moves-down-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/scroll/ind-moves-down-one-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-stays-on-bottom-margin"></a>

## ✅ Moving down at the bottom of the region keeps the cursor there

When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. This is how a terminal keeps showing new output at the bottom of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region, ending with 3 on row 10, the region's last row: each digit was written after an index at the bottom row, so the earlier ones moved up with the scroll. Nothing is below the lower bar. When the cursor leaves the region, the digits land below the lower bar.

![Moving down at the bottom of the region keeps the cursor there on WezTerm in an isolated X11 window (test demo)](../media/28/281e65751ebc86222f3dd0202bcfe2fcb5c6bd63b602f2bf209e52fa83a0f845.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-stays-on-bottom-margin/README.md)

<sub>`dec-vt100/scroll/ind-stays-on-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-stays-on-bottom-margin#ind` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#nel` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#lf` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#screen-bottom` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/scroll/ind-stays-on-bottom-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-scrolls-only-the-region"></a>

## ❔ Scrolling up moves only the rows of the scrolling region

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

![Scrolling up moves only the rows of the scrolling region on WezTerm in an isolated X11 window (test demo)](../media/7d/7daf654236447f9e66ffd834cc46f206c520cbcac3b5d388b29405ad6559248e.png)

**Why this could not be scored**

- Test *ind*: the test could not read the screen to check this
- Test *nel*: the test could not read the screen to check this
- Test *lf*: the test could not read the screen to check this
- Test *whole-screen*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ind-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ind-scrolls-only-the-region#ind` ❔, `dec-vt100/scroll/ind-scrolls-only-the-region#nel` ❔, `dec-vt100/scroll/ind-scrolls-only-the-region#lf` ❔, `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen` ❔, `dec-vt100/scroll/ind-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#ind`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#nel`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#lf`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-stays-on-top-margin"></a>

## ✅ Moving up at the top of the region keeps the cursor there

Reverse index moves the cursor up one row. When the cursor is already on the first row of the scrolling region, the region's text scrolls down instead and the cursor stays on that first row, which is how programs insert a line at the top of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region going up to 3 on row 5, the region's first row: each was written after a reverse index on that row, so the earlier ones moved down with the scroll. Nothing is above the upper bar. When the cursor leaves the region, the digits land above the upper bar.

![Moving up at the top of the region keeps the cursor there on WezTerm in an isolated X11 window (test demo)](../media/88/888d721f25e10bfbd94d874cb28fad9f16788575beec7dde86b8250d82a99bab.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ri-stays-on-top-margin/README.md)

<sub>`dec-vt100/scroll/ri-stays-on-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ri-stays-on-top-margin#at-top-margin` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#screen-top` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/scroll/ri-stays-on-top-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-scrolls-only-the-region"></a>

## ❔ Scrolling down moves only the rows of the scrolling region

Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. Editors use it to scroll a window backwards while keeping their header and status line fixed.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them rows 5 and 6 are empty and "region row 5" to "region row 8" now sit on rows 7 to 10, because the region scrolled down twice. When the whole screen scrolls instead, the outside lines move down too; when nothing scrolls, the region still starts with "region row 5" on row 5.

![Scrolling down moves only the rows of the scrolling region on WezTerm in an isolated X11 window (test demo)](../media/7b/7b63fb6762b21d469b68196e76104ed449a9d89ad94011ae7da34e24f09966fd.png)

**Why this could not be scored**

- Test *inside-region*: the test could not read the screen to check this
- Test *whole-screen*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/scroll/ri-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ri-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region` ❔, `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen` ❔, `dec-vt100/scroll/ri-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-index-outside-region-never-scrolls"></a>

## ✅ Outside the scrolling region nothing scrolls

Once a scrolling region is set, only the region scrolls. If the cursor has been placed on a row outside the region, for example on a status line at the bottom, line feeds and reverse index move it but never scroll anything: at the edge of the screen the cursor simply stays put.

**What you should see:** The title stays on the top row and the line "bottom row: must stay on row 24" stays on the bottom row. The letter L covers the dot at the end of the bottom row (written after a line feed there) and R covers the dot at the end of the top row (written after a reverse index there). Two bars of = mark the region, rows 5 to 10, which must be unchanged. When the screen scrolls, the title or the bottom line moves and a letter lands one row away from its dot.

![Outside the scrolling region nothing scrolls on WezTerm in an isolated X11 window (test demo)](../media/e1/e1b099046650eee87cb27b372b7f6eb490b54ec0f6938c5c1158f871d9eafdf6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/index-outside-region-never-scrolls/README.md)

<sub>`dec-vt100/scroll/index-outside-region-never-scrolls` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/index-outside-region-never-scrolls#lf-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ind-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ri-above-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/scroll/index-outside-region-never-scrolls#lf-below-region`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/index-outside-region-never-scrolls#ri-above-region`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/index-outside-region-never-scrolls#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ❔ Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

![Text styles add up on WezTerm in an isolated X11 window (test demo)](../media/f9/f97bca422da1a61752b85bde1c59b10fae6c8c4978f1411cbfaf645727b6552f.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

- Test *one-sgr*: the test could not read the screen attributes this check needs
- Test *separate-sgrs*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status verified-provisional · tests `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ❔, `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ❔, `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#one-sgr`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/sgr-attributes-combine#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ❔ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![A text style stays on when the cursor moves on WezTerm in an isolated X11 window (test demo)](../media/6f/6ff06f31e5d5daa69924e16f5407885f833db27abc562f98b53bed36898447d2.png)

**Why this could not be scored**

- Test *after-cup*: the test could not read the screen attributes this check needs
- Test *after-cr-lf*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status verified-provisional · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ❔, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ❔, `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ❔ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on WezTerm in an isolated X11 window (test demo)](../media/c2/c2dd7c25505a670b7f022ce56d285f04d88e14fb9b8b742937854fa4c08268d1.png)

**Why this could not be scored**

- Test *el*: the test could not read the screen attributes this check needs
- Test *ed*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status verified-provisional · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-tabs-ht-stops-at-last-column"></a>

## ✅ A tab past the last tab stop stops at the right edge

A tab moves the cursor to the next tab stop. When there are no more stops on the line, a DEC terminal moves the cursor to the last column and keeps it there, even with automatic wrapping on; it never continues onto the next line. Programs that line up columns with tabs depend on a tab never breaking a line.

**What you should see:** On row 6, with tab stops only at columns 20 and 40, the digits 1, 2 and 3 cover the dots at columns 20, 40 and 80 (the far right): each was written after one tab. On row 8 the digit 4 covers the dot at the far right: it was written after three tabs from column 75. Row 9 stays empty. When a tab past the last stop wraps, 3 or 4 turns up at the start of the next row.

![A tab past the last tab stop stops at the right edge on WezTerm in an isolated X11 window (test demo)](../media/27/27d062f8becedd22d2d892de7ab229da144ba99db42f9b32368bb166ab5dae03.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/tabs/ht-stops-at-last-column/README.md)

<sub>`dec-vt100/tabs/ht-stops-at-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/tabs/ht-stops-at-last-column#no-stops` ✅, `dec-vt100/tabs/ht-stops-at-last-column#past-last-stop` ✅, `dec-vt100/tabs/ht-stops-at-last-column#never-wraps` ✅, `dec-vt100/tabs/ht-stops-at-last-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/tabs/ht-stops-at-last-column#never-wraps`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/tabs/ht-stops-at-last-column#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on WezTerm in an isolated X11 window (test demo)](../media/da/da1f00a6fb79f5dd6637e1559eead6a4254f5e3f54447728c9dafdd4ded9fec9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/wrap/decawm-pending-wrap#advance`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/wrap/decawm-pending-wrap#mid-screen`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/wrap/decawm-pending-wrap#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion"></a>

## ✅ Moving the cursor away cancels a waiting wrap

After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line.

**What you should see:** Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with "YX": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead.

![Moving the cursor away cancels a waiting wrap on WezTerm in an isolated X11 window (test demo)](../media/8b/8bdb41d1232836e39f34123ead73802b13f2b0f057b0a8611b362d39994bd854.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md)

<sub>`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cr` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cub` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cup-elsewhere` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cr`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cub`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cup-elsewhere`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-survives-sgr"></a>

## ✅ Changing the text style keeps a waiting wrap

Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. Programs that write coloured text right up to the edge of the screen depend on the next character still starting the next line.

**What you should see:** Row 5 ends with X in the last column and row 6 starts with Y, covering the dot there: the style was switched between X and Y. When changing the style cancels the wrap, Y replaces X at the end of row 5 and the dot on row 6 stays visible.

![Changing the text style keeps a waiting wrap on WezTerm in an isolated X11 window (test demo)](../media/a3/a3fd727c030d1184468b0ac2cc89dbc43b42ec4283f5135103acf2c593f9ca9b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-survives-sgr/README.md)

<sub>`dec-vt100/wrap/pending-wrap-survives-sgr` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-zero` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-on-and-off` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-zero`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/wrap/pending-wrap-survives-sgr#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-reset-overwrites-last-column"></a>

## ✅ With wrapping off, the last column is overwritten

With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. Programs switch wrapping off to write a long line without disturbing the rows below it.

**What you should see:** Row 5 ends with the letter Z in the last column: "XYZ" was written starting in that column with wrapping off, so Y replaced X and Z replaced Y. Row 6 starts with a dot that nothing covers. When the terminal wraps anyway, Y and Z appear at the start of row 6.

![With wrapping off, the last column is overwritten on WezTerm in an isolated X11 window (test demo)](../media/fc/fc25b5a2af8679d1e5dbb0bfc1a5dce96af2723bba9ad9da2faf14278f61800c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md)

<sub>`dec-vt100/wrap/decawm-reset-overwrites-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-reset-overwrites-last-column#overwrites` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#long-line` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T231430Z-716e`, primary cold run of a paired acquisition, recorded 2026-12-18T23:14:30Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt100/wrap/decawm-reset-overwrites-last-column#overwrites`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/wrap/decawm-reset-overwrites-last-column#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-clamps-at-line-end"></a>

## ❔ Deleting more characters than the line has left

A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. When it asks for more characters than the line still holds, the terminal deletes only up to the end of the line, leaving the rest of that line blank. Editors rely on this to clear the tail of a line with one large delete without disturbing the line below.

**What you should see:** Row 6 first held ABCD followed by a long run of x's reaching the right edge. The cursor went to the first x and the terminal was told to delete 99 characters, more than the row had left. Row 6 now reads only ABCD, every x is gone, and row 7 underneath is unchanged. A terminal that ignores an oversized count leaves the x's in place; one that carries the deletion onto the next row eats the start of row 7.

![Deleting more characters than the line has left on WezTerm in an isolated X11 window (test demo)](../media/e8/e8f48e6e307b68352a79d3f59910cd93d36fa94d4e070a4d322ee32c991ebfae.png)

**Why this could not be scored**

- Test *past-line-end*: the test could not read the screen to check this
- Test *near-right-edge*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/dch-clamps-at-line-end/README.md)

<sub>`dec-vt102/edit/dch-clamps-at-line-end` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dch-clamps-at-line-end#past-line-end` ❔, `dec-vt102/edit/dch-clamps-at-line-end#near-right-edge` ❔, `dec-vt102/edit/dch-clamps-at-line-end#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#past-line-end`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#near-right-edge`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-leaves-cursor-in-place"></a>

## ✅ Deleting characters leaves the cursor where it was

When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. Editors depend on this: after deleting a word they type the replacement at the same spot without moving the cursor again.

**What you should see:** Row 8 first read "Hello, XXXXworld". The cursor went to the first X, the terminal deleted four characters, and a capital W was then written wherever the cursor had stopped. Row 8 now reads "Hello, World", and the line "Terminal answered:" matches "Correct answer: row 8, column 8" above it. A terminal that moves the cursor while deleting puts the W somewhere else on the row and answers a different position.

![Deleting characters leaves the cursor where it was on WezTerm in an isolated X11 window (test demo)](../media/bd/bdcf3c0c1e5fb645c2adf417f9d2d8c3b433be9dbdf611d89cf830f49e3f1ac3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dch-leaves-cursor-in-place/README.md)

<sub>`dec-vt102/edit/dch-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dch-leaves-cursor-in-place#mid-line` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#past-line-end` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#last-column` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/edit/dch-leaves-cursor-in-place#mid-line`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-il-dl-zero-means-one"></a>

## ❔ A count of zero deletes or inserts one

Commands that delete characters, insert lines or delete lines take a count. DEC terminals read a count of 0 the same as 1, so the command always does something. Programs that compute the count and send 0 for "just one" rely on this; a terminal that treats 0 as "do nothing" leaves their screens out of date.

**What you should see:** Each edit below was sent with a count of 0. On row 5 the X has been deleted, so the digits read 1234 without a gap. Under "Insert one blank line above B" a blank row now separates A from B, and C follows B. Under "Delete the X line" the X line is gone, so E sits directly under D. A terminal that treats 0 as "nothing" still shows 12X34, no blank row between A and B, and the X line between D and E.

![A count of zero deletes or inserts one on WezTerm in an isolated X11 window (test demo)](../media/38/38411860680919b80e09f151fc4a8cabba85a513f0428551c2e0e58eff4ec3f4.png)

**Why this could not be scored**

- Test *dch*: the test could not read the screen to check this
- Test *il*: the test could not read the screen to check this
- Test *dl*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/dch-il-dl-zero-means-one/README.md)

<sub>`dec-vt102/edit/dch-il-dl-zero-means-one` · status draft · tests `dec-vt102/edit/dch-il-dl-zero-means-one#dch` ❔, `dec-vt102/edit/dch-il-dl-zero-means-one#il` ❔, `dec-vt102/edit/dch-il-dl-zero-means-one#dl` ❔, `dec-vt102/edit/dch-il-dl-zero-means-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#dch`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#il`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#dl`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-dl-move-cursor-to-column-one"></a>

## ❌ Inserting or deleting a line sends the cursor to the start of the line

When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. A program that assumes this, and writes straight after inserting a line, puts its text in the wrong place on a terminal that leaves the cursor where it was.

**What you should see:** The cursor was placed in column 40 of row 18 and a blank line was inserted there; the letter I and its label were then written wherever the cursor stood, so they start in column 1 of row 18. Then a line was deleted from column 40 of row 21, and the letter D with its label starts in column 1 of row 21. Both "Terminal answered:" lines match the "Correct answer:" lines above them. A terminal that leaves the cursor in column 40 answers column 40 and writes the I and D lines halfway across the screen.

![Inserting or deleting a line sends the cursor to the start of the line on WezTerm in an isolated X11 window (test demo)](../media/b8/b82348e055c8a2f7282ef9d46d5a1b2b7136573ddf32f21bf263c25987420ee3.png)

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

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-stays-inside-scrolling-region"></a>

## ❔ Inserting lines inside a scrolling region

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**What you should see:** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

![Inserting lines inside a scrolling region on WezTerm in an isolated X11 window (test demo)](../media/0c/0cdbe0e06529fd6d8d5e30f844dbaf6871c39dd7b2a298579e10c78b87cae326.png)

**Why this could not be scored**

- Test *two-lines*: the test could not read the screen to check this
- Test *count-past-bottom-margin*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines` ❔, `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin` ❔, `dec-vt102/edit/il-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

## ❔ Deleting lines inside a scrolling region

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**What you should see:** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

![Deleting lines inside a scrolling region on WezTerm in an isolated X11 window (test demo)](../media/74/7461a22a2bf7902f3d6516eb366f08dc7d2f90c2abc6fc675a56db2c02146f4c.png)

**Why this could not be scored**

- Test *two-lines*: the test could not read the screen to check this
- Test *count-past-bottom-margin*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/dl-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines` ❔, `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin` ❔, `dec-vt102/edit/dl-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-dl-ignored-outside-scrolling-region"></a>

## ✅ Inserting or deleting lines outside the scrolling region does nothing

When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. Asking to insert or delete lines while the cursor is on one of those fixed rows is ignored, so the fixed rows can never be shifted by accident.

**What you should see:** Rows 6 to 9 formed a scrolling region and the cursor was on row 12, below it, in column 30. The terminal was told to insert one line and then to delete two. Rows 12, 13 and 14 still say they are on rows 12, 13 and 14, and the line "Terminal answered:" matches "Correct answer: row 12, column 30". A terminal that carries out the commands anyway moves or removes those lines and usually answers column 1.

![Inserting or deleting lines outside the scrolling region does nothing on WezTerm in an isolated X11 window (test demo)](../media/d7/d7f8fd5fc9d918b0f341439c494fc697168b8c6aa5fb3bf4f13d685f70f3ed0e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-dl-ignored-outside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-dl-ignored-outside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-below` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-below` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-above` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-above` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-below`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-below`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-above`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-above`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-irm-drops-characters-past-right-edge"></a>

## ❔ Insert mode drops what is pushed off the right edge

In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it. Whatever is pushed past the right edge of the screen is thrown away; it does not reappear on the next line. Programs that insert text in the middle of a line count on the line below staying as it was.

**What you should see:** Row 7 ended in ABCDEFGH at the right edge of the screen. In insert mode, 1234 was written just before the A: the letters slid right, so row 7 now ends in 1234ABCD at the right edge, and EFGH were dropped. Row 8 is unchanged. A terminal without insert mode writes over the letters and shows 1234EFGH; one that wraps the pushed letters shows EFGH at the start of row 8.

![Insert mode drops what is pushed off the right edge on WezTerm in an isolated X11 window (test demo)](../media/a6/a66b02375158586e0d668a4bd6b171a48cb794d5268b521d69f74572ecd8ee21.png)

**Why this could not be scored**

- Test *at-right-edge*: the test could not read the screen to check this
- Test *full-line*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/irm-drops-characters-past-right-edge/README.md)

<sub>`dec-vt102/edit/irm-drops-characters-past-right-edge` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/irm-drops-characters-past-right-edge#at-right-edge` ❔, `dec-vt102/edit/irm-drops-characters-past-right-edge#full-line` ❔, `dec-vt102/edit/irm-drops-characters-past-right-edge#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#at-right-edge`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#full-line`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-irm-cursor-advances-as-in-replace"></a>

## ✅ Insert mode moves the cursor along as it writes

In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. Programs rely on this to know where the cursor is after inserting a word, so they can carry on writing without asking.

**What you should see:** Row 8 read "In insert mode: \[\] &lt;- ..." and the cursor went to the \] before the word "inserted" was written in insert mode. The word now sits between the brackets, the \] and the rest of the sentence moved right, and the line "Terminal answered:" matches "Correct answer: row 8, column 26", the column of the \]. A terminal that does not move the cursor while inserting answers column 18; one without insert mode writes over the \] and the text after it.

![Insert mode moves the cursor along as it writes on WezTerm in an isolated X11 window (test demo)](../media/41/4172500b2650fd709e564ff795f5cc31494c7df0a11e98c8cf88e997eb5d9651.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/irm-cursor-advances-as-in-replace/README.md)

<sub>`dec-vt102/edit/irm-cursor-advances-as-in-replace` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/irm-cursor-advances-as-in-replace#advance` ✅, `dec-vt102/edit/irm-cursor-advances-as-in-replace#last-column` ✅, `dec-vt102/edit/irm-cursor-advances-as-in-replace#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/edit/irm-cursor-advances-as-in-replace#advance`: Readback: cursor position report (CPR)
- Note from test `dec-vt102/edit/irm-cursor-advances-as-in-replace#last-column`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-zero-prints-screen"></a>

## ❔ Printing the displayed page

The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings.

**What you should see:** SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows what the xterm sink received: a single-width line marker and an attribute reset, SCREEN, another attribute reset and a carriage return with line feed, then a bare carriage return and line feed for each of the 23 empty rows. On a terminal whose print carries plain text only, the expected bytes are SCREEN, a carriage return and a line feed, then a carriage return and line feed for each empty row; a terminal that ends its lines with a line feed alone shows only line feeds there.

![Printing the displayed page on WezTerm in an isolated X11 window (test demo)](../media/9e/9e77dc5cd6bf266c2dd47babc8c9bd6d4bbbf771898e37ebc08a6acba02d95ed.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the bytes sent to the printer
- Test *demo*: the test could not read the bytes sent to the printer

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-zero-prints-screen/README.md)

<sub>`dec-vt102/printer/mc-zero-prints-screen` · status draft · tests `dec-vt102/printer/mc-zero-prints-screen#scored` ❔, `dec-vt102/printer/mc-zero-prints-screen#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/printer/mc-zero-prints-screen#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/mc-zero-prints-screen#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-five-routes-to-printer"></a>

## ❔ Sending raw text to the printer

Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.

**What you should see:** The printer sink line shows RAW then 0x0D 0x0A, not just a line feed. The explanatory text is drawn only after printer-controller mode is turned off.

![Sending raw text to the printer on WezTerm in an isolated X11 window (test demo)](../media/0d/0d895c1e56b3154a95ad418410da441045f641904d8f127750a52a3bb52a384b.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the bytes sent to the printer
- Test *demo*: the test could not read the bytes sent to the printer

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-five-routes-to-printer/README.md)

<sub>`dec-vt102/printer/mc-five-routes-to-printer` · status draft · tests `dec-vt102/printer/mc-five-routes-to-printer#scored` ❔, `dec-vt102/printer/mc-five-routes-to-printer#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/printer/mc-five-routes-to-printer#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/mc-five-routes-to-printer#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-four-resumes-display"></a>

## ❔ Returning from the printer to the screen

The screen starts with EARLIER. Printer-controller mode sends RAW to the printer without changing that line. After printer-controller mode is turned off, DISPLAY replaces EARLIER on screen and does not go to the printer.

**What you should see:** DISPLAY replaces EARLIER at the top left. The observed printer bytes contain RAW and its carriage-return/line-feed pair, with no DISPLAY text.

![Returning from the printer to the screen on WezTerm in an isolated X11 window (test demo)](../media/c8/c8c082db396f8af8c23f72751205ad38d0e08537e8c26690086bf5478f6ed1ae.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-four-resumes-display/README.md)

<sub>`dec-vt102/printer/mc-four-resumes-display` · status draft · tests `dec-vt102/printer/mc-four-resumes-display#scored` ❔, `dec-vt102/printer/mc-four-resumes-display#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/printer/mc-four-resumes-display#scored`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/printer/mc-four-resumes-display#demo`: no route: needs one of :grid, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpex-selects-print-extent"></a>

## ❔ Printing the margin region or the whole page

OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page.

**What you should see:** OUT and IN remain on rows 1 and 2. The final sink observation contains both words for the full-page print; the separately scored first print contains only IN.

![Printing the margin region or the whole page on WezTerm in an isolated X11 window (test demo)](../media/2b/2b4380935030d8a03e5896daa9b8eded86f050686df398f96a51ae465462c201.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the bytes sent to the printer
- Test *demo*: the test could not read the bytes sent to the printer

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/decpex-selects-print-extent/README.md)

<sub>`dec-vt102/printer/decpex-selects-print-extent` · status draft · tests `dec-vt102/printer/decpex-selects-print-extent#scored` ❔, `dec-vt102/printer/decpex-selects-print-extent#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/printer/decpex-selects-print-extent#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/decpex-selects-print-extent#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpff-controls-form-feed"></a>

## ❔ Ending a printed page with form feed

The same page is printed twice. Form-feed mode is off for the first print and on for the second. Only the second print should end with byte 12.

**What you should see:** FORM remains at the top of the screen. The final printer observation ends in 0x0C after the carriage-return and line-feed pairs; the earlier scored print has no 0x0C.

![Ending a printed page with form feed on WezTerm in an isolated X11 window (test demo)](../media/1e/1e1ce1c0dd1935c3cb593c599c815878e727ae86ddadf7204338b831fde6bb45.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the bytes sent to the printer
- Test *demo*: the test could not read the bytes sent to the printer

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/decpff-controls-form-feed/README.md)

<sub>`dec-vt102/printer/decpff-controls-form-feed` · status draft · tests `dec-vt102/printer/decpff-controls-form-feed#scored` ❔, `dec-vt102/printer/decpff-controls-form-feed#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/printer/decpff-controls-form-feed#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/decpff-controls-form-feed#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-reset-ris-resets-insert-mode"></a>

## ✅ A full reset turns insert mode off

A full reset puts the terminal back to how it was when it was switched on. Insert mode cannot be chosen in the VT102's set-up screen, so after a reset it is always off and new characters type over old ones. A program that resets the terminal before it starts relies on this; if insert mode survived, everything it wrote over old text would push that text along instead.

**What you should see:** Insert mode was switched on, the terminal was fully reset (which also clears the screen), and then this explanation was drawn. Row 8 first read "XXXXX &lt;- HELLO must replace these five X's"; then HELLO was written at the start of row 8. Row 8 now reads "HELLO &lt;- HELLO must replace these five X's" with no X left. If insert mode survived the reset, the X's are pushed right and row 8 reads "HELLOXXXXX &lt;- ...".

![A full reset turns insert mode off on WezTerm in an isolated X11 window (test demo)](../media/04/042704fa438fc2c5c81eafdd56eca46c3ec54077676c6f4233d396c15f0ec9e1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/reset/ris-resets-insert-mode/README.md)

<sub>`dec-vt102/reset/ris-resets-insert-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/reset/ris-resets-insert-mode#replace-after-reset` ✅, `dec-vt102/reset/ris-resets-insert-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T000432Z-715d`, primary cold run of a paired acquisition, recorded 2026-12-19T00:04:32Z.
- Terminal `wezterm 0-unstable-2026-11-08` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7f78fe98be3d4d9d5ab2d124eacf64aa8b3cc090`
- Capture: WEZTERM; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c9efd85c38c71f54b58b376b4fb7b5006ffc8f442b292ba7de1270bea7633850.
- Note from test `dec-vt102/reset/ris-resets-insert-mode#replace-after-reset`: Readback: mode report (DECRQM)
- Note from test `dec-vt102/reset/ris-resets-insert-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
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
| dec-vt102 | 77.6% (59/76) | 59.8% (76/127) | 127 | 59 | 16 | 0 | 1 | 51 | 0 | 0 |
| dec-vt102 (own) | — (4/6, n<10) | 37.5% (6/16) | 16 | 4 | 2 | 0 | 0 | 10 | 0 | 0 |
| dec-vt100 (own) | 82.9% (34/41) | 71.9% (41/57) | 57 | 34 | 7 | 0 | 0 | 16 | 0 | 0 |
| ecma-48 (own) | 100% (21/21) | 58.3% (21/36) | 36 | 21 | 0 | 0 | 0 | 15 | 0 | 0 |
| ecma-35 (own) | — | 0% (0/8) | 8 | 0 | 0 | 0 | 0 | 8 | 0 | 0 |
| dec-vt52 (own) | — (0/8, n<10) | 80% (8/10) | 10 | 0 | 7 | 0 | 1 | 2 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 77.6% (59/76) | 59.8% (76/127) | 127 | 59 | 16 | 0 | 1 | 51 | 0 | 0 |
| cumulative L1 | 77.6% (59/76) | 59.8% (76/127) | 127 | 59 | 16 | 0 | 1 | 51 | 0 | 0 |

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

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-12-19T000432Z-715d`: primary cold run of a paired acquisition · no level limit · 31 behaviours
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
- Run `2026-12-18T233856Z-ae5a`: primary cold run of a paired acquisition · no level limit · 26 behaviours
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
- Run `2026-12-18T231430Z-716e`: primary cold run of a paired acquisition · no level limit · 25 behaviours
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
- Run `2026-12-18T224841Z-2e71`: primary cold run of a paired acquisition · no level limit · 34 behaviours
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
- Run `2026-12-01T141008Z-ef2f`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. These pictures have not been independently verified, so the comparisons are not scored.
- Run `2026-11-23T165056Z-1880`: primary cold run of a paired acquisition · no level limit · 10 behaviours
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
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. These pictures have not been independently verified, so the comparisons are not scored.

</details>
