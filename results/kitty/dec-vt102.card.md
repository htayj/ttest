# How kitty in an isolated X11 window did against DEC VT102 (DEC Level 1)

kitty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 127 behaviours: 59 pass, 18 fail, 1 unsupported, 49 unobservable. Of the unobservable ones: 7 blocked by another check, 42 not checked yet.

<sub>Verification of the rules themselves: 23 verified; 8 verified-provisional; 75 awaiting re-verification; 21 draft.</sub>

<sub>ttest scorecard · terminal `kitty` 0.50.0 · standard `dec-vt102`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 127 of the 129 behaviours in [DEC VT102 (DEC Level 1)](../../library/README.md#dec-vt102). The other 2 have not been run on kitty in an isolated X11 window for this card.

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
| ❌ fail | [Bold text](#ecma-48-sgr-sgr-one-selects-bold) | A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. |
| ✅ pass | [Underlined text](#ecma-48-sgr-sgr-four-selects-underline) | A program can switch on underlining for whatever it writes next, until it switches it off again. |
| ✅ pass (animation not verified) | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again. |
| ✅ pass | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back. |
| ✅ pass (animation not verified) | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. |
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
| ❌ fail | [Backspace in the first column stays put](#dec-vt100-cursor-bs-stops-at-left-margin) | Backspace moves the cursor one place to the left. |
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
| ✅ pass | [Switching the whole screen to dark-on-light](#dec-vt100-modes-decscnm-is-a-mode) | A DEC terminal can turn its whole screen to dark letters on a light background and back. |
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
| ❌ fail | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ⏸️ blocked by another check | [Moving the cursor away cancels a waiting wrap](#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion), [Changing the text style keeps a waiting wrap](#dec-vt100-wrap-pending-wrap-survives-sgr), [Insert mode moves the cursor along as it writes](#dec-vt102-edit-irm-cursor-advances-as-in-replace) | Not scored: they rely on [“Writing in the last column waits before wrapping”](#dec-vt100-wrap-decawm-pending-wrap), which came out fail on this terminal. |
| ❌ fail | [With wrapping off, the last column is overwritten](#dec-vt100-wrap-decawm-reset-overwrites-last-column) | With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. |
| ❔ not checked yet | [Deleting more characters than the line has left](#dec-vt102-edit-dch-clamps-at-line-end) | A program can ask the terminal to delete characters at the cursor and pull the rest of the line left.<br>*The test could not read the screen to check this.* |
| ✅ pass | [Deleting characters leaves the cursor where it was](#dec-vt102-edit-dch-leaves-cursor-in-place) | When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. |
| ❔ not checked yet | [A count of zero deletes or inserts one](#dec-vt102-edit-dch-il-dl-zero-means-one) | Commands that delete characters, insert lines or delete lines take a count.<br>*The test could not read the screen to check this.* |
| ✅ pass | [Inserting or deleting a line sends the cursor to the start of the line](#dec-vt102-edit-il-dl-move-cursor-to-column-one) | When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. |
| ❔ not checked yet | [Inserting lines inside a scrolling region](#dec-vt102-edit-il-stays-inside-scrolling-region) | A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Deleting lines inside a scrolling region](#dec-vt102-edit-dl-stays-inside-scrolling-region) | Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band.<br>*The test could not read the screen to check this.* |
| ✅ pass | [Inserting or deleting lines outside the scrolling region does nothing](#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) | When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. |
| ❔ not checked yet | [Insert mode drops what is pushed off the right edge](#dec-vt102-edit-irm-drops-characters-past-right-edge) | In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it.<br>*The test could not read the screen to check this.* |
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

![Moving back one character on kitty in an isolated X11 window (test demo)](../media/a0/a009b0a41fd14ea37058aa6fd2021a3ea473de811cf8cb141f6bcd4d85bf16ee.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/bs-moves-back-one-position/README.md)

<sub>`ecma-48/controls/bs-moves-back-one-position` · status verified · tests `ecma-48/controls/bs-moves-back-one-position#interior` ✅, `ecma-48/controls/bs-moves-back-one-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-cr-moves-to-line-home"></a>

## ✅ Returning to the start of a line

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**What you should see:** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

![Returning to the start of a line on kitty in an isolated X11 window (test demo)](../media/14/141b7281307628184e9ec63afeecd2f3cab768a72324c0866065cdaf89e4ac25.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/cr-moves-to-line-home/README.md)

<sub>`ecma-48/controls/cr-moves-to-line-home` · status verified · tests `ecma-48/controls/cr-moves-to-line-home#interior` ✅, `ecma-48/controls/cr-moves-to-line-home#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-lf-moves-to-following-line"></a>

## ✅ Moving down without returning left

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**What you should see:** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

![Moving down without returning left on kitty in an isolated X11 window (test demo)](../media/fb/fbc289a38303b3cea65445b762aed851bde3c8f4b82e3727238acde6b9e05bdf.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/lf-moves-to-following-line/README.md)

<sub>`ecma-48/controls/lf-moves-to-following-line` · status verified · tests `ecma-48/controls/lf-moves-to-following-line#interior` ✅, `ecma-48/controls/lf-moves-to-following-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-vt-preserves-character-position"></a>

## ✅ Keeping the column during a vertical tab

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a vertical tab on kitty in an isolated X11 window (test demo)](../media/db/db07403c61b6a9d31766025dc9e3e39d25e81d8264f56b38c0a46271f345a169.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/vt-preserves-character-position/README.md)

<sub>`ecma-48/controls/vt-preserves-character-position` · status verified · tests `ecma-48/controls/vt-preserves-character-position#column` ✅, `ecma-48/controls/vt-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-ff-preserves-character-position"></a>

## ✅ Keeping the column during a form feed

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a form feed on kitty in an isolated X11 window (test demo)](../media/52/521d457998ea68e5ed6cf908d5738847ba0c8f175db2b927bc32ed5f4fecfbed.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/ff-preserves-character-position/README.md)

<sub>`ecma-48/controls/ff-preserves-character-position` · status verified · tests `ecma-48/controls/ff-preserves-character-position#column` ✅, `ecma-48/controls/ff-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on kitty in an isolated X11 window (test demo)](../media/0b/0b11bb38481afe7164331f5be003e333d182d9c19913e5334c56b8ba023532f6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup-default-parameters"></a>

## ✅ Leaving out the row or column of a cursor jump

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**What you should see:** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Leaving out the row or column of a cursor jump on kitty in an isolated X11 window (test demo)](../media/4c/4c11792ebb3151ffa91ff6ce6e9c2f50fb5d4d23ec6f79c0edbe185e955516fa.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup-default-parameters/README.md)

<sub>`ecma-48/cursor/cup-default-parameters` · status verified · tests `ecma-48/cursor/cup-default-parameters#no-parameters` ✅, `ecma-48/cursor/cup-default-parameters#empty-line` ✅, `ecma-48/cursor/cup-default-parameters#empty-column` ✅, `ecma-48/cursor/cup-default-parameters#trailing-column-omitted` ✅, `ecma-48/cursor/cup-default-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuu-moves-cursor-up"></a>

## ✅ Moving the cursor up

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**What you should see:** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor up on kitty in an isolated X11 window (test demo)](../media/1a/1a2b195ecae8bc12f9dddeb5d222b00fbccf01b6a79df2bec6313b4fd689e5ce.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuu-moves-cursor-up/README.md)

<sub>`ecma-48/cursor/cuu-moves-cursor-up` · status verified · tests `ecma-48/cursor/cuu-moves-cursor-up#by-count` ✅, `ecma-48/cursor/cuu-moves-cursor-up#no-parameter` ✅, `ecma-48/cursor/cuu-moves-cursor-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cud-moves-cursor-down"></a>

## ✅ Moving the cursor down

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**What you should see:** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor down on kitty in an isolated X11 window (test demo)](../media/c3/c32dcdf707732abe68038619cf579a0016b73f9af9354798c8aa124bc6407c7b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cud-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/cud-moves-cursor-down` · status verified · tests `ecma-48/cursor/cud-moves-cursor-down#by-count` ✅, `ecma-48/cursor/cud-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/cud-moves-cursor-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuf-moves-cursor-right"></a>

## ✅ Moving the cursor right

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**What you should see:** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right on kitty in an isolated X11 window (test demo)](../media/fc/fccdc3f19f3f9052a6613fb38ee741ff471bc64060a4014c47462746bc41b532.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuf-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/cuf-moves-cursor-right` · status verified · tests `ecma-48/cursor/cuf-moves-cursor-right#by-count` ✅, `ecma-48/cursor/cuf-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/cuf-moves-cursor-right#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cub-moves-cursor-left"></a>

## ✅ Moving the cursor left

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**What you should see:** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor left on kitty in an isolated X11 window (test demo)](../media/65/65a6b75af8a3d36aa417e4ee8b8045e601e417a2b24171e1b56b8f692fadfd88.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cub-moves-cursor-left/README.md)

<sub>`ecma-48/cursor/cub-moves-cursor-left` · status verified · tests `ecma-48/cursor/cub-moves-cursor-left#by-count` ✅, `ecma-48/cursor/cub-moves-cursor-left#no-parameter` ✅, `ecma-48/cursor/cub-moves-cursor-left#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

## ✅ Jumping the cursor to a row and column (second form)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**What you should see:** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Jumping the cursor to a row and column (second form) on kitty in an isolated X11 window (test demo)](../media/49/4913aa1cd74b4522168b18a3a86e92bd9348dc6a9cb332e34877b806b0f801b2.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

<sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column` · status verified · tests `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#positions` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#no-parameters` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#empty-line` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#column-omitted` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ❔ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Deleting characters from a row on kitty in an isolated X11 window (test demo)](../media/9a/9aa41f4cbaf3aca8d77db343211534a97ccfde4654d9ac374ce07e8deeb89585.png)

**Why this could not be scored**

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dch-deletes-characters#by-count` ❔, `ecma-48/edit/dch-deletes-characters#no-parameter` ❔, `ecma-48/edit/dch-deletes-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/edit/dch-deletes-characters#by-count`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/dch-deletes-characters#no-parameter`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/dch-deletes-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-il-inserts-blank-lines"></a>

## ❔ Inserting blank rows

A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below.

**What you should see:** Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height.

![Inserting blank rows on kitty in an isolated X11 window (test demo)](../media/c8/c87f9b14f20201c9540651e8f5c37fb7727dfac05ba960d39fc02abe4986d067.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/il-inserts-blank-lines/README.md)

<sub>`ecma-48/edit/il-inserts-blank-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/il-inserts-blank-lines#by-count` ❔, `ecma-48/edit/il-inserts-blank-lines#no-parameter` ❔, `ecma-48/edit/il-inserts-blank-lines#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/edit/il-inserts-blank-lines#by-count`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/il-inserts-blank-lines#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/il-inserts-blank-lines#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dl-deletes-lines"></a>

## ❔ Deleting rows

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**What you should see:** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Deleting rows on kitty in an isolated X11 window (test demo)](../media/81/8126799ba702f78320fc70e2262119ae13a931cbe1374bb64534aa0d7e83ce70.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/dl-deletes-lines/README.md)

<sub>`ecma-48/edit/dl-deletes-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dl-deletes-lines#by-count` ❔, `ecma-48/edit/dl-deletes-lines#no-parameter` ❔, `ecma-48/edit/dl-deletes-lines#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/edit/dl-deletes-lines#by-count`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/dl-deletes-lines#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/dl-deletes-lines#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ❔ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Typing in insert mode on kitty in an isolated X11 window (test demo)](../media/c8/c8e0a1292a70454b1f7772ca7eab295859a512a343f1adba1ada2b5a31a2b755.png)

**Why this could not be scored**

- Test *insert*: the test could not read the screen to check this
- Test *reset-replaces*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/irm-inserts-written-characters#insert` ❔, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ❔, `ecma-48/edit/irm-inserts-written-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/edit/irm-inserts-written-characters#insert`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/irm-inserts-written-characters#reset-replaces`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/irm-inserts-written-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

## ❔ Erasing from the cursor to the end of the screen

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Erasing from the cursor to the end of the screen on kitty in an isolated X11 window (test demo)](../media/ed/ed20bfe82433eb6c2be915aa2a076ad537e8f199babbe667328b0132a6e0ae3f.png)

**Why this could not be scored**

- Test *no-parameter*: the test could not read the screen to check this
- Test *zero-parameter*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

<sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter` ❔, `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter` ❔, `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

## ❔ Erasing from the top of the screen to the cursor

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Erasing from the top of the screen to the cursor on kitty in an isolated X11 window (test demo)](../media/41/4157f6812eba356b0de5885ca5f5ba4b5797afee265b4399666ff7330592bc2f.png)

**Why this could not be scored**

- Test *erases-before*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

<sub>`ecma-48/erase/ed-one-erases-from-start-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before` ❔, `ecma-48/erase/ed-one-erases-from-start-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-two-erases-whole-screen"></a>

## ❔ Clearing the whole screen

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Clearing the whole screen on kitty in an isolated X11 window (test demo)](../media/8d/8d4c501fa892d7ee8ee3a585f75715841ce5117b9a1c7f9ba529c0473d4079bf.png)

**Why this could not be scored**

- Test *erases-all*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ed-two-erases-whole-screen/README.md)

<sub>`ecma-48/erase/ed-two-erases-whole-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-two-erases-whole-screen#erases-all` ❔, `ecma-48/erase/ed-two-erases-whole-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#erases-all`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-zero-erases-to-end-of-line"></a>

## ❔ Erasing from the cursor to the end of the row

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Erasing from the cursor to the end of the row on kitty in an isolated X11 window (test demo)](../media/85/855a01123849fb0aa66af5dffa4af3763f33ce2d21801dbe5029132b217b8d06.png)

**Why this could not be scored**

- Test *no-parameter*: the test could not read the screen to check this
- Test *zero-parameter*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

<sub>`ecma-48/erase/el-zero-erases-to-end-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter` ❔, `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter` ❔, `ecma-48/erase/el-zero-erases-to-end-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-one-erases-from-start-of-line"></a>

## ❔ Erasing from the start of the row to the cursor

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Erasing from the start of the row to the cursor on kitty in an isolated X11 window (test demo)](../media/8c/8c784fe31c78433c4e0d370fb7b007e7868499f05a437bf162aece93f3116bc2.png)

**Why this could not be scored**

- Test *erases-before*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/el-one-erases-from-start-of-line/README.md)

<sub>`ecma-48/erase/el-one-erases-from-start-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-one-erases-from-start-of-line#erases-before` ❔, `ecma-48/erase/el-one-erases-from-start-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#erases-before`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-two-erases-whole-line"></a>

## ❔ Erasing the whole row

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Erasing the whole row on kitty in an isolated X11 window (test demo)](../media/51/519bc01fe664124db55be80ce2fbb1de277a292de9f744b20863f93e11feef20.png)

**Why this could not be scored**

- Test *erases-line*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/el-two-erases-whole-line/README.md)

<sub>`ecma-48/erase/el-two-erases-whole-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-two-erases-whole-line#erases-line` ❔, `ecma-48/erase/el-two-erases-whole-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/erase/el-two-erases-whole-line#erases-line`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-two-erases-whole-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on kitty in an isolated X11 window (test demo)](../media/97/97263c476846e689fe20ebbc309dcc62930511dabfe3be82a2f73773a8ada677.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-da-request-answered"></a>

## ✅ Asking the terminal what kind of device it is

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**What you should see:** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Asking the terminal what kind of device it is on kitty in an isolated X11 window (test demo)](../media/7e/7e891d4b4abfd46f368877ebd6b70071f6bb153d58b378e822623d2c2ae1f408.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/da-request-answered/README.md)

<sub>`ecma-48/reports/da-request-answered` · status verified · tests `ecma-48/reports/da-request-answered#no-parameter` ✅, `ecma-48/reports/da-request-answered#zero-parameter` ✅, `ecma-48/reports/da-request-answered#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on kitty in an isolated X11 window (test demo)](../media/ea/ea97d2357f6dfc3b0ef8d143aa40cb7fe1411ef9ec5127d406e27f59983a0159.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

## ✅ Going to the start of the next row in one step

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**What you should see:** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Going to the start of the next row in one step on kitty in an isolated X11 window (test demo)](../media/e9/e90747d2c862347eff1552456a13b2700cc097d81d47d23e4feddf3fe0d16149.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

<sub>`ecma-48/scroll/nel-moves-to-start-of-next-line` · status verified · tests `ecma-48/scroll/nel-moves-to-start-of-next-line#one-step` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#two-steps` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

## ✅ Stepping the cursor up one row

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**What you should see:** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Stepping the cursor up one row on kitty in an isolated X11 window (test demo)](../media/c4/c4cc2512adc407c132d1d18aba7f9da2daf343462ba6ad6f4cebf3b9fe58ec11.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

<sub>`ecma-48/scroll/ri-moves-cursor-up-one-line` · status verified · tests `ecma-48/scroll/ri-moves-cursor-up-one-line#one-step` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#three-steps` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ❌ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on kitty in an isolated X11 window (test demo)](../media/44/446626134f59da1046d114644c5a75ba74fc87157405001e35b64815d525db68.png)

**What went wrong**

- Test *sets-bold*: expected the terminal to report its `m` setting as `ESC [ 1 m, in any order`; it reported `ESC [ 0 ; 2 2 ; 1 m`
- Test *demo*: expected the terminal to report its `m` setting as `ESC [ 1 m, in any order`; it reported `ESC [ 0 ; 2 2 ; 1 m`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ❌, `ecma-48/sgr/sgr-one-selects-bold#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: Readback: setting report (DECRQSS)
- Exact check for test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: expected `(:STATUS "m" :PARAMS (:SGR-SET 1))`; observed `(:STATUS "m" "0;22;1m" (:VALIDITY 1))`
- Exact check for test `ecma-48/sgr/sgr-one-selects-bold#demo`: expected `(:STATUS "m" :PARAMS (:SGR-SET 1))`; observed `(:STATUS "m" "0;22;1m" (:VALIDITY 1))`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ✅ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on kitty in an isolated X11 window (test demo)](../media/96/969b70bc2dfb0f514f09a255689fcb96cbffe732b3096075255aa31196539278.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ✅, `ecma-48/sgr/sgr-four-selects-underline#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ✅ (animation not verified) Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Blinking text on kitty in an isolated X11 window (test demo)](../media/d9/d98e74c9baae0d832a8467ca704d4c7945f69fa30ebf339b4de785ae25537faa.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ✅, `ecma-48/sgr/sgr-five-selects-blink#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ✅ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on kitty in an isolated X11 window (test demo)](../media/dd/ddb0d8665ce9e00650ccffa2220e155cfd671cc2c796852e1435e0b03150d463.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ✅, `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ✅ (animation not verified) Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Switching all text styles off at once on kitty in an isolated X11 window (test demo)](../media/c8/c85775bbd0dd85b2c42e91640f701bb97b4c5c103a6be196e9e5660f0cb09ede.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on kitty in an isolated X11 window (test demo)](../media/63/634db3a38814cbf4cfb9971823597ac92b2f5a39fb90f1e784bfdaf16bbee6d1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status verified · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

## ✅ Removing one tab stop

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop on kitty in an isolated X11 window (test demo)](../media/1d/1dff0c0a0c670425adabad8cb1c7d4591a1ebe460dcd6e1ee7404d38f5715129.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

<sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor` · status verified · tests `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#zero-parameter` ✅, `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-no-parameter-means-zero"></a>

## ✅ Removing one tab stop with the short form

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop with the short form on kitty in an isolated X11 window (test demo)](../media/c4/c45828db121eb19ba2cebda6ab3a2cd1fc2bcee3f7540813575b013e2e9ea94c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

<sub>`ecma-48/tabs/tbc-no-parameter-means-zero` · status verified · tests `ecma-48/tabs/tbc-no-parameter-means-zero#no-parameter` ✅, `ecma-48/tabs/tbc-no-parameter-means-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on kitty in an isolated X11 window (test demo)](../media/68/688cf4fa3d2f8cc8c67be213524d306a07a06b92dace9fc96448dd2e1d569ef6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status verified · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ❔ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on kitty in an isolated X11 window, enlarged (test designate-special-graphics)](../media/ec/ec3d89fa2d9c14977e320b8c9b21682788f2df466dfe3af1cef50cb2f2407165.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Switching the main character set on kitty in an isolated X11 window, enlarged (test designate-ascii-again)](../media/c7/c776617aa90d4a99aa535cda7a100f49ffac9a52b304e030d390c62ac54a5faa.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test designate-special-graphics: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/be/befea0a790d7b80003eaee902e87ed110b4add69a85c3647a5121dcdd5f3cc11.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/d2/d2daa473f4f4b1e6ebed27edd4616a9983b3c8179d616d8fce62a1bccd7343b4.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test designate-ascii-again: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/0b/0b5712f280fe005a679c3cd9c1a51ed05c00e1faed73c4a0ff31447855975183.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/97/97275c4eb248bc2ce8476c928173de75ef600d4b2bbb8fd649822f3fdcc69d1f.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *designate-special-graphics*: The cells the test wrote are the same picture this terminal draws for ─│, and not the one it draws for qx. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *designate-ascii-again*: The cells the test wrote are the same picture this terminal draws for qx, and not the one it draws for ─│. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ❔, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165740Z-d89c`, primary cold run of a paired acquisition, recorded 2026-11-23T16:57:40Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 26b73128c14254fb2e26610b01b7d023c42c074826dd38179527be127f6c9c68.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: glyph comparison

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ❔ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on kitty in an isolated X11 window, enlarged (test no-effect-before-so)](../media/c7/c776617aa90d4a99aa535cda7a100f49ffac9a52b304e030d390c62ac54a5faa.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Loading the second character set does not switch to it on kitty in an isolated X11 window, enlarged (test effect-after-so)](../media/ec/ec3d89fa2d9c14977e320b8c9b21682788f2df466dfe3af1cef50cb2f2407165.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test no-effect-before-so: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/0b/0b5712f280fe005a679c3cd9c1a51ed05c00e1faed73c4a0ff31447855975183.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/97/97275c4eb248bc2ce8476c928173de75ef600d4b2bbb8fd649822f3fdcc69d1f.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test effect-after-so: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/be/befea0a790d7b80003eaee902e87ed110b4add69a85c3647a5121dcdd5f3cc11.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/d2/d2daa473f4f4b1e6ebed27edd4616a9983b3c8179d616d8fce62a1bccd7343b4.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *no-effect-before-so*: The cells the test wrote are the same picture this terminal draws for qx, and not the one it draws for ─│. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *effect-after-so*: The cells the test wrote are the same picture this terminal draws for ─│, and not the one it draws for qx. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ❔, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165740Z-d89c`, primary cold run of a paired acquisition, recorded 2026-11-23T16:57:40Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 26b73128c14254fb2e26610b01b7d023c42c074826dd38179527be127f6c9c68.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: glyph comparison

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ❔ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on kitty in an isolated X11 window, enlarged (test so-then-si)](../media/80/80ec705259d3a80079e62e6afcbce0154c115472d43fbae7517fabba25c06581.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Flipping between the two character sets on kitty in an isolated X11 window, enlarged (test shift-lasts)](../media/75/756ebb048d249297e8d1d1edf3901931bb0e11674f85abf93905ebcadee09ea8.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test so-then-si: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/b8/b86ca90512aa65c9e4cd245755bb62d345d2f4064961a8dc1fa27796ea27d987.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/93/9363e8b958e2330fdb1868245b949f5fdc5048d09c4ccc1e150f30fceb1e7553.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test shift-lasts: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/d4/d44e36771b0cd57c3106a8af6367196c9bf0bb292b5e4691a275aa197245fc60.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/df/dfc95cd56fd65eb3b3e581bface3d1c1c9e2ba32a4b1290cfb5b6b9ebe833801.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *so-then-si*: The cells the test wrote are the same picture this terminal draws for ─q, and not the one it draws for qq or ──. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *shift-lasts*: The rows the test wrote are the same picture this terminal draws for ─── / │, and not the one it draws for qqq / x. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ❔, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165740Z-d89c`, primary cold run of a paired acquisition, recorded 2026-11-23T16:57:40Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 26b73128c14254fb2e26610b01b7d023c42c074826dd38179527be127f6c9c68.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: glyph comparison
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: glyph comparison

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ❔ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on kitty in an isolated X11 window, enlarged (test after-several-shifts)](../media/72/72d89bc72291ba82a8b51b14382c37af980f0d2ebab8a16ccd572141e7799386.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Switching sets does not forget what was loaded on kitty in an isolated X11 window, enlarged (test until-redesignated)](../media/55/5506112f1888d94a1d8eb882b8bd560a29dac086a4f4b5e20b053651817d403f.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test after-several-shifts: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/38/3837ec42b6801f60ba2ad0067d72ebb94e9c5970fd396d04c1f3fd348084aefc.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/63/631bf4f59eba63893b235951588d92377336936d8d4c6e905a04dbc031ccacec.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test until-redesignated: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/c5/c5a32629078a8b2d4b3a39f9d4b3ee7ce640a151d425dc9b3fbf5e451514ef28.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/9f/9fa41925fa325ad0e1c095d3737496f18db79e68354c366b4275d89759218c08.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *after-several-shifts*: The cell the test wrote is the same picture this terminal draws for ─, and not the one it draws for q. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *until-redesignated*: The cell the test wrote is the same picture this terminal draws for q, and not the one it draws for ─. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ❔, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165740Z-d89c`, primary cold run of a paired acquisition, recorded 2026-11-23T16:57:40Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 26b73128c14254fb2e26610b01b7d023c42c074826dd38179527be127f6c9c68.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: glyph comparison
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❔ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on kitty in an isolated X11 window, enlarged (test scored)](../media/5f/5f3c1ea11797cb138e836e47a948a514b4a637a19b31c8f6063d863ea52107f5.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/98/98285b69e2d174150abbab3e77c722033694297c34426320168129900f5d45ea.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/25/2511256b765a3c0c5d4b7b591b0b00082582b80eeb4ca2fb4597383c5eaefaad.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ──q was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165740Z-d89c`, primary cold run of a paired acquisition, recorded 2026-11-23T16:57:40Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 26b73128c14254fb2e26610b01b7d023c42c074826dd38179527be127f6c9c68.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❔ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on kitty in an isolated X11 window, enlarged (test scored)](../media/e6/e6fddeb4fbad11c28db5d83416c10df5f296559a50b258cb1ff3cbe9f290f109.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/98/98285b69e2d174150abbab3e77c722033694297c34426320168129900f5d45ea.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/57/579f0a1d21dc8b5505451145d04c2816579c3c9e77c9b4fbd59caafcd1489ace.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165740Z-d89c`, primary cold run of a paired acquisition, recorded 2026-11-23T16:57:40Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 26b73128c14254fb2e26610b01b7d023c42c074826dd38179527be127f6c9c68.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ❔ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on kitty in an isolated X11 window, enlarged (test scored)](../media/5f/5f3c1ea11797cb138e836e47a948a514b4a637a19b31c8f6063d863ea52107f5.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/98/98285b69e2d174150abbab3e77c722033694297c34426320168129900f5d45ea.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/25/2511256b765a3c0c5d4b7b591b0b00082582b80eeb4ca2fb4597383c5eaefaad.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ──q was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165740Z-d89c`, primary cold run of a paired acquisition, recorded 2026-11-23T16:57:40Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 26b73128c14254fb2e26610b01b7d023c42c074826dd38179527be127f6c9c68.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ❔ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on kitty in an isolated X11 window, enlarged (test scored)](../media/e6/e6fddeb4fbad11c28db5d83416c10df5f296559a50b258cb1ff3cbe9f290f109.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/98/98285b69e2d174150abbab3e77c722033694297c34426320168129900f5d45ea.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/57/579f0a1d21dc8b5505451145d04c2816579c3c9e77c9b4fbd59caafcd1489ace.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The cells show the same picture this terminal draws for qqq, where ─qq was expected. It is not scored because this terminal's pictures have not been reviewed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165740Z-d89c`, primary cold run of a paired acquisition, recorded 2026-11-23T16:57:40Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 26b73128c14254fb2e26610b01b7d023c42c074826dd38179527be127f6c9c68.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: Readback: glyph comparison

</details>

<a id="dec-vt52-cursor-cursor-moves-stop-at-edges"></a>

## ❌ VT52 arrow commands move one step and stop at the edge

The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. At the edge of the screen the cursor simply stays put, so a program can push it against an edge without wrapping or scrolling.

**What you should see:** A plus sign marks the middle of a small cross; the letters U, D, R and L cover the dots directly above, below, right and left of it, each written after one VT52 move from the plus sign. The letter E covers the dot in the top-right corner of the screen: it was moved up and right three times each from row 2, column 78, more than there was room for. When the moves do nothing, the letters pile up on the plus sign; when they do not stop at the edge, E is missing from its corner.

![VT52 arrow commands move one step and stop at the edge on kitty in an isolated X11 window (test demo)](../media/f3/f3b1bf6454b1c9f1783b1219c6004530a69cfb25e7afec6e105a7f48cc8e2399.png)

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

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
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

![The VT52 home command on kitty in an isolated X11 window (test demo)](../media/df/dfa5714963b2468d7a36aa26f296b1cabc949eb46282ed41617090f64fc467d1.png)

**What went wrong**

- Test *from-middle*: expected the terminal to report the cursor at row 1, column 1; it reported row 12, column 40
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 20, column 58

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-h-homes-cursor/README.md)

<sub>`dec-vt52/cursor/esc-h-homes-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-h-homes-cursor#from-middle` ❌, `dec-vt52/cursor/esc-h-homes-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#from-middle`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ❌ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on kitty in an isolated X11 window (test demo)](../media/9a/9a9c5332404405ad48c55df2addfa1c4ed754b74a7aa76dd29218af43f383a07.png)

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

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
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

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.

</details>

<a id="dec-vt52-cursor-esc-i-moves-cursor-up"></a>

## ❌ The VT52 reverse line feed moves up a row

The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping.

**What you should see:** The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot.

![The VT52 reverse line feed moves up a row on kitty in an isolated X11 window (test demo)](../media/45/45567242c8fe1f0af788412d1d1ad0c6f57a07328057af58264aa6bdd96cf2fe.png)

**What went wrong**

- Test *one-line*: expected the terminal to report the cursor at row 9, column 10; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 9, column 20; it reported row 10, column 33

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-i-moves-cursor-up/README.md)

<sub>`dec-vt52/cursor/esc-i-moves-cursor-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-i-moves-cursor-up#one-line` ❌, `dec-vt52/cursor/esc-i-moves-cursor-up#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#one-line`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-j-erases-to-end-of-screen"></a>

## ❌ The VT52 erase to the end of the screen

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

**What you should see:** Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

![The VT52 erase to the end of the screen on kitty in an isolated X11 window (test demo)](../media/17/1716c7189b952542f2641ae0b83ab976bf23c3e9fb3eab07449a258e2f0b69dd.png)

**What went wrong**

- Test *cursor-stays*: expected the terminal to report the cursor at row 5, column 10; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 9, column 40; it reported row 4, column 71

**Why this could not be scored**

- Test *erases*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md)

<sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen` · status draft · tests `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays` ❌, `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases` ❔, `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback); reprobed after DECSCL: level 2
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-k-erases-to-end-of-line"></a>

## ❌ The VT52 erase to the end of the line

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

**What you should see:** Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

![The VT52 erase to the end of the line on kitty in an isolated X11 window (test demo)](../media/06/06e7660f7ce645ea02c1eea5bb9100364a03d3822f872739c6bd65f1c610147a.png)

**What went wrong**

- Test *cursor-stays*: expected the terminal to report the cursor at row 5, column 10; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 6, column 40; it reported row 8, column 2

**Why this could not be scored**

- Test *erases*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/erase/esc-k-erases-to-end-of-line/README.md)

<sub>`dec-vt52/erase/esc-k-erases-to-end-of-line` · status draft · tests `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays` ❌, `dec-vt52/erase/esc-k-erases-to-end-of-line#erases` ❔, `dec-vt52/erase/esc-k-erases-to-end-of-line#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#erases`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback); reprobed after DECSCL: level 2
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

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.

</details>

<a id="dec-vt52-reports-esc-z-identifies-as-vt52"></a>

## 🚫 Identifying VT52 compatibility mode

A program can ask whether a terminal is using the older VT52 commands. A VT100 in that compatibility mode answers with a fixed three-character code. A physical VT52 has a different identifier.

**What you should see:** The terminal was switched to VT52 commands and asked to identify itself. The line "Terminal answered:" shows ESC / Z, matching the correct compatibility-mode answer printed above it. "(no answer)" or a different code does not match the VT100's VT52-mode reply.

![Identifying VT52 compatibility mode on kitty in an isolated X11 window (test demo)](../media/87/87bed3560d3d7da15f3b1dc994f8f43cf7125bcd0365ad9c477ae54bcf46b1eb.png)

**What went wrong**

- Test *answered*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/reports/esc-z-identifies-as-vt52/README.md)

<sub>`dec-vt52/reports/esc-z-identifies-as-vt52` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/reports/esc-z-identifies-as-vt52#answered` 🚫, `dec-vt52/reports/esc-z-identifies-as-vt52#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#answered`: no reply before the sentinel; reprobed after DECSCL: level 2
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#demo`: no reply before the sentinel; reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-scroll-esc-i-at-top-scrolls-down"></a>

## ❌ The VT52 reverse line feed scrolls back at the top

On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. Programs use it to scroll back through text.

**What you should see:** The top row is empty except for an S written there after the scroll, and the line "was on row 1" now sits on row 2, "was on row 2" on row 3. When the command does not scroll, the title and those lines stay where they were and S overwrites the title's first letter.

![The VT52 reverse line feed scrolls back at the top on kitty in an isolated X11 window (test demo)](../media/52/52ba4b7b5a5ce6eceb0015e79ad6033e63e8743fb8864df9734180a9c891f253.png)

**What went wrong**

- Test *scrolls*: expected the terminal to report the cursor at row 1, column 1; it reported row 2, column 5
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 4, column 48

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md)

<sub>`dec-vt52/scroll/esc-i-at-top-scrolls-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls` ❌, `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T084046Z-4981`, primary cold run of a paired acquisition, recorded 2026-12-18T08:40:46Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ❔ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on kitty in an isolated X11 window, enlarged (test line-pieces)](../media/49/49778a088e74344195349f4a9401d60c669ea63d212bffba62239262b75cbf8b.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Drawing boxes with the line-drawing characters on kitty in an isolated X11 window, enlarged (test ascii-unaffected)](../media/2c/2c2b1448148748524d7fd09d31e1ae3c2dd6258b1ade5eb13d4db562ebbb9119.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test line-pieces: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/8e/8e4ee7a62556a244960ac32b2d870e2d9421d2fe945dbc08b9aff94bbdf8593b.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/6a/6aa7484516dcfced9d4b3036a61038dcd2a918dba709320662ce92c1567e1412.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test ascii-unaffected: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/f9/f9ef2490309c623636530d2fa6c828081c695a80621a849b877b344301ca306f.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/11/1135368e982e9b57e166a6d5025b20f51633c10b8c00d3669ffadb55f1b8c83d.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *line-pieces*: The cells the test wrote are the same picture this terminal draws for ┘┐┌└┼─├┤┴┬│, and not the one it draws for jklmnqtuvwx. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *ascii-unaffected*: The cells the test wrote are the same picture this terminal draws for ABC. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ❔, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165740Z-d89c`, primary cold run of a paired acquisition, recorded 2026-11-23T16:57:40Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 26b73128c14254fb2e26610b01b7d023c42c074826dd38179527be127f6c9c68.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: Readback: glyph comparison
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: Readback: glyph comparison

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ❔ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![The British character set shows a pound sign for # on kitty in an isolated X11 window, enlarged (test pound)](../media/3e/3ebab871fcf4772e7ec9fd6e3de43717d5a694b0e7f9d3f4ba383525b489c934.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![The British character set shows a pound sign for # on kitty in an isolated X11 window (test demo)](../media/6c/6ce9aa6aeae1c9f0e87cf3aaabe3f52f20b28e2ebf01eea69e0da643e9f03398.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![The British character set shows a pound sign for # on kitty in an isolated X11 window, enlarged (test demo)](../media/a6/a6d3b162721a0927c3ae3ab74c12d5c1c6b1189a5140971c125c690a1212281c.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test pound: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/a7/a7519bf2ed8d0a489c55667bb2f94dbe1f37b25d453d01dad93f9613fb0a4022.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/db/dbb60836cfd1fcbec6eccc10f89273069e46990fcb4d1ff4a21cac1fe40f374b.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/6c/6ce9aa6aeae1c9f0e87cf3aaabe3f52f20b28e2ebf01eea69e0da643e9f03398.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/36/36038966ffb1668d73fd6a6051dd8ea68c5cde1667c104c987ef749e00ce8062.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *pound*: The cells the test wrote are the same picture this terminal draws for £1£, and not the one it draws for #1#. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *demo*: The cells the test wrote are the same picture this terminal draws for £1ABC, and not the one it draws for #1ABC. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status verified-provisional · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ❔, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T140725Z-144d`, primary cold run of a paired acquisition, recorded 2026-12-01T14:07:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `bff5491505e027923a9441e818704991aac416fb`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 34a33fc9421defade7cac5e732dadcd01d86acf826ca4327e8290dd6bc568805.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: Readback: glyph comparison
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: Readback: glyph comparison

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on kitty in an isolated X11 window (test demo)](../media/74/745563af6d5aa7221decca6245836c37378ba96541305ecba6a46d53ae97c99e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-zero-parameter-means-one"></a>

## ✅ A zero row or column in a cursor jump means 1

DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this.

**What you should see:** On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![A zero row or column in a cursor jump means 1 on kitty in an isolated X11 window (test demo)](../media/43/437354a9f2ddb23dbf9ff4290125136552977533960cb999b008ac7efe3b43dd.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-zero-parameter-means-one/README.md)

<sub>`dec-vt100/cursor/cup-zero-parameter-means-one` · status verified · tests `dec-vt100/cursor/cup-zero-parameter-means-one#both-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#line-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#column-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on kitty in an isolated X11 window (test demo)](../media/08/08caed1589d09c7b7a2c3ceaffb5970c37ef72097352633251b07f5e8cdd14e0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuu-stops-at-top-margin"></a>

## ✅ Moving the cursor up stops at the top of the scrolling region

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Moving the cursor up stops at the top of the scrolling region on kitty in an isolated X11 window (test demo)](../media/50/505a73b70ff4e23f8111b16fd379e0dd9bbf6c4ffe3eff01b28d4a59f3535808.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

<sub>`dec-vt100/cursor/cuu-stops-at-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuu-stops-at-top-margin#inside-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#screen-top` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#above-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/cursor/cuu-stops-at-top-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

## ✅ Moving the cursor down stops at the bottom of the scrolling region

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Moving the cursor down stops at the bottom of the scrolling region on kitty in an isolated X11 window (test demo)](../media/60/601e454ee25978bd8ade60c47a570a69bc57c8abbe8019c7f692972942f07a67.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

<sub>`dec-vt100/cursor/cud-stops-at-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cud-stops-at-bottom-margin#inside-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#screen-bottom` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#below-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/cursor/cud-stops-at-bottom-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuf-stops-at-right-margin"></a>

## ✅ Moving the cursor right stops at the right edge

When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. Programs use this to reach the right edge without knowing how wide the screen is.

**What you should see:** The letters A and B sit in the last column of rows 5 and 7, at the far right, each at the end of the arrow that points to its place. A was moved right 200 columns from the start of its row, B 40 columns from column 60. When the cursor wraps instead of stopping, the letters land at the start of rows 6 and 8, under the arrows.

![Moving the cursor right stops at the right edge on kitty in an isolated X11 window (test demo)](../media/44/44490037e1732dd4d9089a1381473377181b379364a49c1de8b5d28c81d35c1b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cuf-stops-at-right-margin/README.md)

<sub>`dec-vt100/cursor/cuf-stops-at-right-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuf-stops-at-right-margin#from-start-of-line` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#near-the-edge` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/cursor/cuf-stops-at-right-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cub-stops-at-left-margin"></a>

## ✅ Moving the cursor left stops at the left edge

When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. Programs rely on this to return to the start of a line without counting.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was moved left 99 columns from column 40, B 3 columns from column 2. When the cursor wraps back instead of stopping, a letter lands at the end of the row above and its dot stays visible.

![Moving the cursor left stops at the left edge on kitty in an isolated X11 window (test demo)](../media/16/16506579ea3d242ea97e588298f64578a535d22979f410825c78255176b49ce1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cub-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/cub-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cub-stops-at-left-margin#far-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#just-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/cursor/cub-stops-at-left-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-treat-zero-as-one"></a>

## ✅ A cursor move of zero steps moves one step

DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. Software written for DEC terminals sometimes sends 0, and on a terminal that reads it literally the cursor would not move at all.

**What you should see:** A plus sign marks the middle of a small cross on row 10. The letters U, D, R and L cover the dots directly above, below, right and left of it: each was written after moving the cursor 0 steps from the plus sign. When 0 means no movement, the letters all land on the plus sign itself (only the last, L, stays visible there) and the four dots remain.

![A cursor move of zero steps moves one step on kitty in an isolated X11 window (test demo)](../media/15/151b9eeefa31605e38dfdd35561c55a7887cf72bdfffe53b341472a41cd84a5d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md)

<sub>`dec-vt100/cursor/cursor-moves-treat-zero-as-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuu-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cud-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuf-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cub-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/cursor/cursor-moves-treat-zero-as-one#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-never-scroll"></a>

## ❔ Moving the cursor never scrolls the screen

Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. Only line feeds and the index commands scroll; full-screen programs depend on this to move around without disturbing what is drawn.

**What you should see:** The title stays on the top row and the line "bottom row: this text must stay on row 24" stays on the bottom row, with the letters T and B covering the dots that mark where the cursor ended after moving 5 rows up from the top and 5 rows down from the bottom. When cursor movement scrolls, the title or the bottom line moves off its row and a blank row appears.

![Moving the cursor never scrolls the screen on kitty in an isolated X11 window (test demo)](../media/9e/9ed8e2dc520c19349737ac5a4832201767f4a4fb6d568fd57b6a77fc35becb55.png)

**Why this could not be scored**

- Test *cud-at-bottom*: the test could not read the screen to check this
- Test *cuu-at-top*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-never-scroll/README.md)

<sub>`dec-vt100/cursor/cursor-moves-never-scroll` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom` ❔, `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top` ❔, `dec-vt100/cursor/cursor-moves-never-scroll#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-bs-stops-at-left-margin"></a>

## ❌ Backspace in the first column stays put

Backspace moves the cursor one place to the left. In the first column there is nowhere to go, so a DEC terminal leaves the cursor where it is instead of jumping to the end of the line above; programs that send extra backspaces to be sure they reached the start of a line depend on it.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was written after five backspaces from column 3, B after three backspaces from column 1. When backspace wraps to the line above, a letter turns up at the end of the row above its dot and the dot stays visible.

![Backspace in the first column stays put on kitty in an isolated X11 window (test demo)](../media/fb/fb0acbda495cc5aba68b3a63770d20a340abdfa715d3020b7424fc4c9af1b29f.png)

**What went wrong**

- Test *at-column-one*: expected the terminal to report the cursor at row 4, column 1; it reported row 3, column 80
- Test *several-past-the-edge*: expected the terminal to report the cursor at row 4, column 1; it reported row 3, column 78
- Test *demo*: expected the terminal to report the cursor at row 5, column 1; it reported row 4, column 78

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/bs-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/bs-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/bs-stops-at-left-margin#at-column-one` ❌, `dec-vt100/cursor/bs-stops-at-left-margin#several-past-the-edge` ❌, `dec-vt100/cursor/bs-stops-at-left-margin#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-vt-and-ff-act-as-line-feed"></a>

## ✅ Vertical tab and form feed act as a line feed

Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. A DEC terminal simply moves the cursor down one row for each of them, as for an ordinary line feed, so text meant for a printer still comes out readable on the screen.

**What you should see:** The letters V and F cover the dots on rows 6 and 9, column 20: each was written after one vertical tab or form feed sent from the row above, column 20. The legend stays on screen. When form feed clears the screen, everything above F disappears; when either control jumps elsewhere, its letter lands on another row and its dot stays visible.

![Vertical tab and form feed act as a line feed on kitty in an isolated X11 window (test demo)](../media/a7/a70f2608248d12ac7989e65032fa3480edd1cd66efde853de2a35a1f3dd743e8.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md)

<sub>`dec-vt100/cursor/vt-and-ff-act-as-line-feed` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/vt-and-ff-act-as-line-feed#vt` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-cursor-position"></a>

## ✅ Saving and restoring the cursor position

A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly.

**What you should see:** The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write "far away". When restoring fails, A appears right after "far away" in the bottom-right corner, or at the top-left corner, and the dot stays visible.

![Saving and restoring the cursor position on kitty in an isolated X11 window (test demo)](../media/0f/0f81f369fec6754915d263525e1bae2f5f1a706f74ea77a8d0325afc02403ee0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-cursor-position/README.md)

<sub>`dec-vt100/cursor/decsc-saves-cursor-position` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-cursor-position#restores-position` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#after-writing` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/cursor/decsc-saves-cursor-position#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ❔ Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

![Saving and restoring the text style on kitty in an isolated X11 window (test demo)](../media/32/32120ccb548b60027b5a712c189ef7cae4c7ebef0bf37362749e20459e6b0272.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

- Test *restores-blink*: the test could not read the screen attributes this check needs
- Test *restores-reverse*: the test could not read the screen attributes this check needs
- Test *restores-plain*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink` ❔, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse` ❔, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain` ❔, `dec-vt100/cursor/decsc-saves-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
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

![Saving and restoring the character set on kitty in an isolated X11 window, enlarged (test restores-line-drawing)](../media/28/28b99442161073392759ffb77a679c1cd5f319f080001f89c6084c6eb0ca2764.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

![Saving and restoring the character set on kitty in an isolated X11 window, enlarged (test restores-ascii)](../media/56/568f9e05d4ecb64989eaa82ca4e14d11bf0857254e1367b998f690135139bc32.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot.*

Whole-screen captures for test restores-line-drawing: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/38/3837ec42b6801f60ba2ad0067d72ebb94e9c5970fd396d04c1f3fd348084aefc.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/63/631bf4f59eba63893b235951588d92377336936d8d4c6e905a04dbc031ccacec.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test restores-ascii: before the test <img src="../media/12/12bfab804d605b8a1b225dd364519ab07aa6bfdd845af495723a976ac8daeb81.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/c5/c5a32629078a8b2d4b3a39f9d4b3ee7ce640a151d425dc9b3fbf5e451514ef28.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/9f/9fa41925fa325ad0e1c095d3737496f18db79e68354c366b4275d89759218c08.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *restores-line-drawing*: The cell the test wrote is the same picture this terminal draws for ─, and not the one it draws for q. Whether that picture has the intended shape has not been reviewed. It is not scored.
- Test *restores-ascii*: The cell the test wrote is the same picture this terminal draws for q, and not the one it draws for ─. Whether that picture has the intended shape has not been reviewed. It is not scored.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ❔, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-23T165740Z-d89c`, primary cold run of a paired acquisition, recorded 2026-11-23T16:57:40Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `370d640182dd50dfd052307f05c95febaf87c83e`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 26b73128c14254fb2e26610b01b7d023c42c074826dd38179527be127f6c9c68.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: Readback: glyph comparison
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: Readback: glyph comparison

</details>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ✅ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

![Saving and restoring origin mode on kitty in an isolated X11 window (test demo)](../media/7f/7fd40bee90607c061f90d47312d5a01ad8a453f70f64d9c817fcd151e1befce2.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-leaves-cursor-in-place"></a>

## ✅ Erasing part of the screen leaves the cursor where it is

A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. The cursor does not move, so the program can carry on writing at the same place.

**What you should see:** The rows above row 8 and the start of row 8 were erased, then the letter B was written: it sits right after the arrow on row 8. Rows 9 to 15 still show their x's. Everything after row 16, column 40 was erased, then A was written: it sits right after the arrow on row 16. When an erase moves the cursor, B or A appears somewhere else, often in a corner.

![Erasing part of the screen leaves the cursor where it is on kitty in an isolated X11 window (test demo)](../media/f5/f5d864dc8a5a68acb78cc243f820e0afb0dcb0ab64a276ce623d3f9d9847d6b3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-leaves-cursor-in-place#ed-default` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-zero` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-one` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/erase/ed-leaves-cursor-in-place#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-two-leaves-cursor-in-place"></a>

## ✅ Clearing the whole screen does not move the cursor

Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. Some other terminals (the IBM PC's ANSI.SYS, for one) do move it home, so a program that relies on either behaviour can draw in the wrong place.

**What you should see:** The screen was full of x's and was cleared while the cursor was on row 12, column 40; then the letter A was written. A sits right after the arrow on row 12. When clearing moves the cursor home, A appears in the top-left corner (overwriting the title's first letter) and nothing follows the arrow.

![Clearing the whole screen does not move the cursor on kitty in an isolated X11 window (test demo)](../media/aa/aaf2b85ba1ed3b1a4098c0108a1e019ffa7b9f0c0c7f22969d371127c6c46d04.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-two-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-two-leaves-cursor-in-place#mid-screen` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#last-line` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-el-leaves-cursor-in-place"></a>

## ✅ Erasing part of a line leaves the cursor where it is

A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. The cursor stays where it was, so the program can write straight away.

**What you should see:** Rows 6, 8 and 10 were full of x's. On row 6 everything from column 40 on was erased, on row 8 everything up to column 40, and row 10 completely, each time with the cursor on column 40; then A, B and C were written. A follows the remaining x's on row 6; B and C sit right after their arrows on rows 8 and 10. When an erase moves the cursor, the letter appears at the start or end of its row instead.

![Erasing part of a line leaves the cursor where it is on kitty in an isolated X11 window (test demo)](../media/ff/ff3d5091dd51f65bd33d2a44406aa5ac04ec9c690352c954509d36eadd1da9b3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/el-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/el-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/el-leaves-cursor-in-place#el-zero` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-one` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-two` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/erase/el-leaves-cursor-in-place#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

## ✅ Arrow keys switch their reports

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Arrow keys switch their reports on kitty in an isolated X11 window (test demo)](../media/47/477fb8d20806e2d2b60ab3a28c6828d98c10f588643e51ad6b4146c1f4f95a14.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

<sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding` · status draft · tests `dec-vt100/keyboard/decckm-selects-cursor-encoding#scored` ✅, `dec-vt100/keyboard/decckm-selects-cursor-encoding#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpam-selects-application-keypad"></a>

## ❌ The keypad can send application reports

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. They send short escape reports instead of a number and carriage return.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad can send application reports on kitty in an isolated X11 window (test demo)](../media/e1/e153b152ef570629c3ea072d973715e8c717df45a2d7f98c8a43eac96b78b419.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC O q`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `ESC O q`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/keyboard/deckpam-selects-application-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpam-selects-application-keypad` · status draft · tests `dec-vt100/keyboard/deckpam-selects-application-keypad#scored` ❌, `dec-vt100/keyboard/deckpam-selects-application-keypad#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#scored`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#demo`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpnm-restores-numeric-keypad"></a>

## ❌ The keypad returns to numbers

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad returns to numbers on kitty in an isolated X11 window (test demo)](../media/aa/aa6f936eee62c68dbedfd6729019ce6c9c49dcded0afe5c742a85c3b2598ae71.png)

**What went wrong**

- Test *scored*: expected the terminal to send `1`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `1`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpnm-restores-numeric-keypad` · status draft · tests `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored` ❌, `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Exact check for test `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored`: expected `(:INPUT (:BYTES 49))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Exact check for test `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo`: expected `(:INPUT (:BYTES 49))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on kitty in an isolated X11 window (test demo)](../media/63/63afff03ed5d9461a0a80fd957b83e8329932a1f84ea00a571c58102c2aa3f0a.png)

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 60
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

One behaviour on this card relies on this one and was not scored: [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdhl-halves-line-width"></a>

## ❌ Double-height lines hold half as many characters

A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. Each of those rows holds only half as many characters as an ordinary line.

**What you should see:** Rows 5 and 6 together show "BIG" in double-height letters (the top halves on row 5, the bottom halves on row 6), each row ending in half of a big Z at the right edge of the screen. When double height is not supported, "BIG" appears twice in ordinary letters and each Z sits in column 40, the middle of the screen.

![Double-height lines hold half as many characters on kitty in an isolated X11 window (test demo)](../media/19/1982476df3c78e8ff2ff821e60a7b4a81acaa192c885970c4510124126381fd9.png)

**What went wrong**

- Test *top-half*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *bottom-half*: expected the terminal to report the cursor at row 6, column 40; it reported row 6, column 80
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdhl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdhl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdhl-halves-line-width#top-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#bottom-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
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

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ❌ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on kitty in an isolated X11 window (test demo)](../media/c1/c1bc8563892dc1bcab960ac16ac8558c3a69d582faa353701ae726802525b32c.png)

**What went wrong**

- Test *set-gives-132*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 7, column 132; it reported row 7, column 80

One behaviour on this card relies on this one and was not scored: [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ❌, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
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

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.

</details>

<a id="dec-vt100-modes-lnm-applies-to-vt-and-ff"></a>

## ✅ New-line mode also applies to vertical tab and form feed

On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. The terminal treats vertical tab and form feed as line feeds, so in this mode they too go to the start of the next line.

**What you should see:** The letters V and F cover the dots at the start of rows 6 and 9: each was written after one vertical tab or form feed sent from column 30 of the row above, with new-line mode on. When new-line mode does not apply to them, the letters land in column 30 of those rows and the dots stay visible.

![New-line mode also applies to vertical tab and form feed on kitty in an isolated X11 window (test demo)](../media/4a/4ad5a6e2cbb4ff11d3d5845dc8e7ea3cca2d4eba24a3d0e36405088c1c73720b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md)

<sub>`dec-vt100/modes/lnm-applies-to-vt-and-ff` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/lnm-applies-to-vt-and-ff#vt` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#ff` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/modes/lnm-applies-to-vt-and-ff#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decscnm-is-a-mode"></a>

## ✅ Switching the whole screen to dark-on-light

A DEC terminal can turn its whole screen to dark letters on a light background and back. Programs use it as a visual bell, flashing the screen instead of beeping. This checks that the terminal keeps track of the setting; how the screen actually looks is checked from the pictures.

**What you should see:** The whole screen is light with dark letters, and the text says so. When the screen stays dark with light letters, the setting was ignored.

![Switching the whole screen to dark-on-light on kitty in an isolated X11 window (test demo)](../media/38/385806c3987012abb701f18c1888653fd4049a9b3893131a936c37cd33d57e54.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/decscnm-is-a-mode/README.md)

<sub>`dec-vt100/modes/decscnm-is-a-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/decscnm-is-a-mode#set` ✅, `dec-vt100/modes/decscnm-is-a-mode#reset` ✅, `dec-vt100/modes/decscnm-is-a-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decanm-reset-enters-vt52-mode"></a>

## ❌ Switching to the older VT52 command set

A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. After the switch, a VT52 command such as "cursor up" is obeyed; switching back restores the normal commands.

**What you should see:** The letter A covers the dot on row 8, column 20. It was written after the switch to VT52 commands, two VT52 "cursor up" commands from row 10, and the switch back. When the switch is ignored, the VT52 commands do nothing and A lands on row 10, under the dot; stray characters may also appear there.

![Switching to the older VT52 command set on kitty in an isolated X11 window (test demo)](../media/dc/dca09f9145ab4543f1217723ca97cd1fd7c1646c2d87e203d11558c9e7e4fa13.png)

**What went wrong**

- Test *esc-a-moves-up*: expected the terminal to report the cursor at row 8, column 10; it reported row 10, column 10
- Test *demo*: expected the terminal to report the cursor at row 8, column 20; it reported row 10, column 20

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/decanm-reset-enters-vt52-mode/README.md)

<sub>`dec-vt100/modes/decanm-reset-enters-vt52-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up` ❌, `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up`: reprobed after DECSCL: level 2
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decscnm-reverses-screen"></a>

## ❔ Reversing the screen colours

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**What you should see:** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Reversing the screen colours on kitty in an isolated X11 window (test scored)](../media/4d/4ddd855b0de314ec8ac3edada0626afd09adee06f2b752726effc7e951fa3014.png)

![Reversing the screen colours on kitty in an isolated X11 window (test demo)](../media/4d/4ddd855b0de314ec8ac3edada0626afd09adee06f2b752726effc7e951fa3014.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The picture has not been compared with an approved picture for this terminal.
- Test *demo*: The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/rendering/decscnm-reverses-screen/README.md)

<sub>`dec-vt100/rendering/decscnm-reverses-screen` · status draft · tests `dec-vt100/rendering/decscnm-reverses-screen#scored` incomparable, `dec-vt100/rendering/decscnm-reverses-screen#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❔ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

![A line of wider letters on kitty in an isolated X11 window (test scored)](../media/6b/6b53d0dabac171c11041427348b61ef043a1de7aaa926ff778c5b641b3d7baaf.png)

![A line of wider letters on kitty in an isolated X11 window (test demo)](../media/6b/6b53d0dabac171c11041427348b61ef043a1de7aaa926ff778c5b641b3d7baaf.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The picture has not been compared with an approved picture for this terminal.
- Test *demo*: The picture has not been compared with an approved picture for this terminal.
- Test *glyph*: no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile; not scored.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#scored` incomparable, `dec-vt100/rendering/decdwl-doubles-glyph-width#demo` incomparable, `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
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

![Two rows make one tall line on kitty in an isolated X11 window (test scored)](../media/78/786da14186a1f9f40d1b23e598406fda8331a9db1c5abc4dc800ceecbd2ede11.png)

![Two rows make one tall line on kitty in an isolated X11 window (test demo)](../media/78/786da14186a1f9f40d1b23e598406fda8331a9db1c5abc4dc800ceecbd2ede11.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The picture has not been compared with an approved picture for this terminal.
- Test *demo*: The picture has not been compared with an approved picture for this terminal.
- Test *glyph*: no route: :glyph-scaled needs an integral UTF-8 m4-glyph capture profile; not scored.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#scored` incomparable, `dec-vt100/rendering/decdhl-draws-two-halves#demo` incomparable, `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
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

![Cursor reports inside a scrolling region (origin mode) on kitty in an isolated X11 window (test demo)](../media/3a/3ac00e5e462d639c7a7474896c4863999d9d701eae831f89fb8efd94468ba050.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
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

![Identifying as a VT102 on kitty in an isolated X11 window (test demo)](../media/93/93824995b8fc36a1d6004bdeaa0ffd447e1bd2e9a8639023ee6ade1df79226e2.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 6 2 ; 5 2 ; c`
- Test *demo*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 6 2 ; 5 2 ; c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt102)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt102 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-reply-timing"></a>

## ✅ How long a full reset keeps the terminal from answering

A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. This check measures that pause. It resets the terminal, asks for the cursor position on a fixed timetable, notes when the first answer comes back and counts every answer. It then waits for a quiet line before reading the screen state once. The same timetable without the reset is the comparison. This is a measurement for the test suite's own use, not a conformance check.

**What you should see:** The top rows explain the check: rows 5 to 10 were a scrolling region with origin mode on, then the terminal was fully reset and left alone for ten seconds before it was asked three times where its cursor was. Row 15 is empty: a line written there before the reset was erased by it. The bottom row starts with the letter A, written after a jump to row 99, and after a gap reads "&lt;- A belongs here". If an answer is missing or the jump does not reach the bottom row, the check stops before the picture is taken and reports why, including how long the terminal stayed silent.

![How long a full reset keeps the terminal from answering on kitty in an isolated X11 window (test demo)](../media/93/93f6bc0150641fd3118de36d055851d3f793b8c19efa03a4e85edfe2e960b50f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-reply-timing/README.md)

<sub>`dec-vt100/reset/ris-reply-timing` · status draft · tests `dec-vt100/reset/ris-reply-timing#immediate-control` ✅, `dec-vt100/reset/ris-reply-timing#immediate` ✅, `dec-vt100/reset/ris-reply-timing#delayed-control` ✅, `dec-vt100/reset/ris-reply-timing#delayed` ✅, `dec-vt100/reset/ris-reply-timing#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-resets-margins-and-origin-mode"></a>

## ✅ A full reset removes the scrolling region

The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. Settings the user chose in the terminal's setup screen (such as automatic wrapping and tab stops) come back from that setup, so they are not checked here.

**What you should see:** The screen was reset with a scrolling region (rows 5 to 10) and origin mode on; afterwards this explanation was drawn and the letter A written after a jump to row 99. A covers the dot at the start of the bottom row. When the region or origin mode survives the reset, A lands on row 10 or is mixed into the explanation, and the dot stays visible.

![A full reset removes the scrolling region on kitty in an isolated X11 window (test demo)](../media/6a/6a62ea4b101ad6dacc03664b392d01aab7f695ea97dc843e6453f690ef18a906.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/ris-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-fills-screen-with-e"></a>

## ❔ The screen-alignment test pattern

DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. Terminal test suites use the same command to fill the screen quickly, so emulators are expected to support it.

**What you should see:** The whole screen is filled with the letter E, except for a box in the middle holding this explanation. A star sits in the top-left corner: it was written right after the pattern was drawn, so the cursor was at home. When the pattern is not supported, the screen is empty around the box; when the cursor stays where it was, the star is elsewhere.

![The screen-alignment test pattern on kitty in an isolated X11 window (test demo)](../media/5e/5e89d63b05ad25323822263d749b9fce2037f19f72c5e40f012a25b4b0c14e43.png)

**Why this could not be scored**

- Test *fills*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reset/decaln-fills-screen-with-e/README.md)

<sub>`dec-vt100/reset/decaln-fills-screen-with-e` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/decaln-fills-screen-with-e#homes` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#fills` ❔, `dec-vt100/reset/decaln-fills-screen-with-e#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/reset/decaln-fills-screen-with-e#fills`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/reset/decaln-fills-screen-with-e#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-resets-margins-and-origin-mode"></a>

## ✅ The test pattern also removes the scrolling region

Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. Test programs use the pattern as a quick way to start from a known screen, so the cursor rules afterwards must be the ordinary ones.

**What you should see:** The screen is full of E's except a box in the middle holding this explanation. The bottom-left corner shows the letter A instead of an E: before the pattern, rows 5 to 10 were a scrolling region with origin mode on, and A was written after a jump to row 99 once the pattern had been drawn. When the region or origin mode survives, A replaces an E at the start of row 10 instead and the bottom-left corner shows E.

![The test pattern also removes the scrolling region on kitty in an isolated X11 window (test demo)](../media/bd/bd601e76c4fec8b59d43368ec7ed4ffe42d8be773633efee4a9f88c496b0af15.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/decaln-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reset/decaln-resets-margins-and-origin-mode#origin-mode-reset` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#margins-removed` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/reset/decaln-resets-margins-and-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on kitty in an isolated X11 window (test demo)](../media/4c/4c58a1ffecb608da86910306dbe3f7edd4f533dcda66ce06f4fba98d0fed5130.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ✅ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Setting a scrolling region with origin mode on sends the cursor to the top of the region on kitty in an isolated X11 window (test demo)](../media/d2/d27fe83fcbe3faebc15fbb5a96a15e7d463415be883f5646c8ff437b421768e2.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ✅, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T093311Z-b0eb`, primary cold run of a paired acquisition, recorded 2026-12-18T09:33:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

## ✅ A scrolling region must be at least two rows

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

![A scrolling region must be at least two rows on kitty in an isolated X11 window (test demo)](../media/b9/b94181d6022cf6a1fb5d786208a7fc43fbe81b8967c1aa18a98e13a504314166.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

<sub>`dec-vt100/scroll/decstbm-rejects-single-line-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-rejects-single-line-region#one-line` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#bottom-above-top` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/scroll/decstbm-rejects-single-line-region#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-defaults-to-full-screen"></a>

## ✅ Leaving out the region's limits means the whole screen

When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. Sending it with no numbers at all is how programs switch the region off again before they exit.

**What you should see:** The letters A and B cover the dots on the bottom row and C covers the dot on row 10. Each was written after moving the cursor down 99 rows: after a region was cleared with no limits (A), after a region with only a top row, 5 (B), and after a region with only a bottom row, 10 (C). When a missing limit is not taken as the edge of the screen, a letter stops on an earlier row and its dot stays visible.

![Leaving out the region's limits means the whole screen on kitty in an isolated X11 window (test demo)](../media/36/36f61cebb9e123b8acaf4d39ffc69acb207ba62925fe23ce475239849206d20d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md)

<sub>`dec-vt100/scroll/decstbm-defaults-to-full-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-defaults-to-full-screen#no-parameters` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#top-only` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#bottom-only` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/scroll/decstbm-defaults-to-full-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-moves-down-one-line"></a>

## ✅ Index: moving down one row

With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. Later DEC terminals keep that column even with the setting on, but the VT100 is documented as an exception, so this check uses the setting off.

**What you should see:** The letters A and B cover the dots on rows 6 and 10, column 20: A was written after one index from row 5, B after two from row 8. When index does not move the cursor, the letters land on rows 5 and 8; when it also returns to the first column, they land at the start of the row.

![Index: moving down one row on kitty in an isolated X11 window (test demo)](../media/90/90ca4db1ab78812762a978f7a48f4fa3361d82874e1167383f7c2dc9d412b22c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-moves-down-one-line/README.md)

<sub>`dec-vt100/scroll/ind-moves-down-one-line` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-moves-down-one-line#one-step` ✅, `dec-vt100/scroll/ind-moves-down-one-line#two-steps` ✅, `dec-vt100/scroll/ind-moves-down-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/scroll/ind-moves-down-one-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-stays-on-bottom-margin"></a>

## ✅ Moving down at the bottom of the region keeps the cursor there

When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. This is how a terminal keeps showing new output at the bottom of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region, ending with 3 on row 10, the region's last row: each digit was written after an index at the bottom row, so the earlier ones moved up with the scroll. Nothing is below the lower bar. When the cursor leaves the region, the digits land below the lower bar.

![Moving down at the bottom of the region keeps the cursor there on kitty in an isolated X11 window (test demo)](../media/54/54d04b57e614229c4f9bd144ad35f476affe2df5dc81705f0263e7160f4337ea.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-stays-on-bottom-margin/README.md)

<sub>`dec-vt100/scroll/ind-stays-on-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-stays-on-bottom-margin#ind` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#nel` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#lf` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#screen-bottom` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/scroll/ind-stays-on-bottom-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-scrolls-only-the-region"></a>

## ❔ Scrolling up moves only the rows of the scrolling region

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

![Scrolling up moves only the rows of the scrolling region on kitty in an isolated X11 window (test demo)](../media/d1/d1e8c6b6274f7ee4058f6f0623370fb3687e3bea787f11b8b9a10e97bfc95153.png)

**Why this could not be scored**

- Test *ind*: the test could not read the screen to check this
- Test *nel*: the test could not read the screen to check this
- Test *lf*: the test could not read the screen to check this
- Test *whole-screen*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ind-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ind-scrolls-only-the-region#ind` ❔, `dec-vt100/scroll/ind-scrolls-only-the-region#nel` ❔, `dec-vt100/scroll/ind-scrolls-only-the-region#lf` ❔, `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen` ❔, `dec-vt100/scroll/ind-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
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

![Moving up at the top of the region keeps the cursor there on kitty in an isolated X11 window (test demo)](../media/37/37088816a3f4fb3a9877d01d52bdd57b788e1a6e7a8133081db37b7c0c7f111f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ri-stays-on-top-margin/README.md)

<sub>`dec-vt100/scroll/ri-stays-on-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ri-stays-on-top-margin#at-top-margin` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#screen-top` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/scroll/ri-stays-on-top-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-scrolls-only-the-region"></a>

## ❔ Scrolling down moves only the rows of the scrolling region

Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. Editors use it to scroll a window backwards while keeping their header and status line fixed.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them rows 5 and 6 are empty and "region row 5" to "region row 8" now sit on rows 7 to 10, because the region scrolled down twice. When the whole screen scrolls instead, the outside lines move down too; when nothing scrolls, the region still starts with "region row 5" on row 5.

![Scrolling down moves only the rows of the scrolling region on kitty in an isolated X11 window (test demo)](../media/2e/2e4cd7a542181deaeca3093522c4d639c672e8e5e9883ab496067fca0c8aa176.png)

**Why this could not be scored**

- Test *inside-region*: the test could not read the screen to check this
- Test *whole-screen*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/scroll/ri-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ri-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region` ❔, `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen` ❔, `dec-vt100/scroll/ri-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-index-outside-region-never-scrolls"></a>

## ✅ Outside the scrolling region nothing scrolls

Once a scrolling region is set, only the region scrolls. If the cursor has been placed on a row outside the region, for example on a status line at the bottom, line feeds and reverse index move it but never scroll anything: at the edge of the screen the cursor simply stays put.

**What you should see:** The title stays on the top row and the line "bottom row: must stay on row 24" stays on the bottom row. The letter L covers the dot at the end of the bottom row (written after a line feed there) and R covers the dot at the end of the top row (written after a reverse index there). Two bars of = mark the region, rows 5 to 10, which must be unchanged. When the screen scrolls, the title or the bottom line moves and a letter lands one row away from its dot.

![Outside the scrolling region nothing scrolls on kitty in an isolated X11 window (test demo)](../media/fa/fa7cf19147f9aa2d0d74f794167bd9f052076e2223f739ff6296a0d88295e5d9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/index-outside-region-never-scrolls/README.md)

<sub>`dec-vt100/scroll/index-outside-region-never-scrolls` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/index-outside-region-never-scrolls#lf-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ind-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ri-above-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/scroll/index-outside-region-never-scrolls#lf-below-region`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/index-outside-region-never-scrolls#ri-above-region`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/index-outside-region-never-scrolls#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ❔ Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

![Text styles add up on kitty in an isolated X11 window (test demo)](../media/7c/7c6a783a292fdfbccb0e5ee6af45a704a3ff07c3d2f59000582a48f5b414a569.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

- Test *one-sgr*: the test could not read the screen attributes this check needs
- Test *separate-sgrs*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status verified-provisional · tests `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ❔, `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ❔, `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#one-sgr`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/sgr-attributes-combine#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ❔ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![A text style stays on when the cursor moves on kitty in an isolated X11 window (test demo)](../media/4e/4ead7b9d9726a0eaead839cdb42fa548cf6dbdb268a30617c54d7356e7715923.png)

**Why this could not be scored**

- Test *after-cup*: the test could not read the screen attributes this check needs
- Test *after-cr-lf*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status verified-provisional · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ❔, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ❔, `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ❔ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on kitty in an isolated X11 window (test demo)](../media/ae/aeeae36e4e102c4a2edc64b1e86dd9ec28e5f624e88a5fe2a052e1e66dd5fab9.png)

**Why this could not be scored**

- Test *el*: the test could not read the screen attributes this check needs
- Test *ed*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status verified-provisional · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: no route: needs one of :checksum, :grid-attributes
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-tabs-ht-stops-at-last-column"></a>

## ✅ A tab past the last tab stop stops at the right edge

A tab moves the cursor to the next tab stop. When there are no more stops on the line, a DEC terminal moves the cursor to the last column and keeps it there, even with automatic wrapping on; it never continues onto the next line. Programs that line up columns with tabs depend on a tab never breaking a line.

**What you should see:** On row 6, with tab stops only at columns 20 and 40, the digits 1, 2 and 3 cover the dots at columns 20, 40 and 80 (the far right): each was written after one tab. On row 8 the digit 4 covers the dot at the far right: it was written after three tabs from column 75. Row 9 stays empty. When a tab past the last stop wraps, 3 or 4 turns up at the start of the next row.

![A tab past the last tab stop stops at the right edge on kitty in an isolated X11 window (test demo)](../media/75/753d11544bcc4a7015d6e9e5902e405e996741157ac598bd879d4fdc26776bc4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/tabs/ht-stops-at-last-column/README.md)

<sub>`dec-vt100/tabs/ht-stops-at-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/tabs/ht-stops-at-last-column#no-stops` ✅, `dec-vt100/tabs/ht-stops-at-last-column#past-last-stop` ✅, `dec-vt100/tabs/ht-stops-at-last-column#never-wraps` ✅, `dec-vt100/tabs/ht-stops-at-last-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt100/tabs/ht-stops-at-last-column#never-wraps`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/tabs/ht-stops-at-last-column#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ❌ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on kitty in an isolated X11 window (test demo)](../media/ae/ae2a8270185041a3408d872a267c3de9bd37c9de46c2af62209d7bffe31b5fe5.png)

**What went wrong**

- Test *advance*: expected the terminal to report the cursor at row 1, column 80; it reported row 2, column 1
- Test *mid-screen*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 1
- Test *demo*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 1

3 behaviours on this card rely on this one and were not scored: [Moving the cursor away cancels a waiting wrap](#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion), [Changing the text style keeps a waiting wrap](#dec-vt100-wrap-pending-wrap-survives-sgr), [Insert mode moves the cursor along as it writes](#dec-vt102-edit-irm-cursor-advances-as-in-replace).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ❌, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ❌, `dec-vt100/wrap/decawm-pending-wrap#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion"></a>

## ⏸️ Moving the cursor away cancels a waiting wrap

After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line.

**What you should see:** Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with "YX": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Writing in the last column waits before wrapping”](#dec-vt100-wrap-decawm-pending-wrap), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md)

<sub>`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cr` ⏸️, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cub` ⏸️, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cup-elsewhere` ⏸️, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.

</details>

<a id="dec-vt100-wrap-pending-wrap-survives-sgr"></a>

## ⏸️ Changing the text style keeps a waiting wrap

Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. Programs that write coloured text right up to the edge of the screen depend on the next character still starting the next line.

**What you should see:** Row 5 ends with X in the last column and row 6 starts with Y, covering the dot there: the style was switched between X and Y. When changing the style cancels the wrap, Y replaces X at the end of row 5 and the dot on row 6 stays visible.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Writing in the last column waits before wrapping”](#dec-vt100-wrap-decawm-pending-wrap), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-survives-sgr/README.md)

<sub>`dec-vt100/wrap/pending-wrap-survives-sgr` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-zero` ⏸️, `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-on-and-off` ⏸️, `dec-vt100/wrap/pending-wrap-survives-sgr#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.

</details>

<a id="dec-vt100-wrap-decawm-reset-overwrites-last-column"></a>

## ❌ With wrapping off, the last column is overwritten

With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. Programs switch wrapping off to write a long line without disturbing the rows below it.

**What you should see:** Row 5 ends with the letter Z in the last column: "XYZ" was written starting in that column with wrapping off, so Y replaced X and Z replaced Y. Row 6 starts with a dot that nothing covers. When the terminal wraps anyway, Y and Z appear at the start of row 6.

![With wrapping off, the last column is overwritten on kitty in an isolated X11 window (test demo)](../media/1b/1b3b7dde6890151568f11ae2f6cbb82c7796cea0336cdd86b09275f485b3d16e.png)

**What went wrong**

- Test *overwrites*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 1
- Test *long-line*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 1
- Test *demo*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md)

<sub>`dec-vt100/wrap/decawm-reset-overwrites-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-reset-overwrites-last-column#overwrites` ❌, `dec-vt100/wrap/decawm-reset-overwrites-last-column#long-line` ❌, `dec-vt100/wrap/decawm-reset-overwrites-last-column#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T090825Z-ea09`, primary cold run of a paired acquisition, recorded 2026-12-18T09:08:25Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-clamps-at-line-end"></a>

## ❔ Deleting more characters than the line has left

A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. When it asks for more characters than the line still holds, the terminal deletes only up to the end of the line, leaving the rest of that line blank. Editors rely on this to clear the tail of a line with one large delete without disturbing the line below.

**What you should see:** Row 6 first held ABCD followed by a long run of x's reaching the right edge. The cursor went to the first x and the terminal was told to delete 99 characters, more than the row had left. Row 6 now reads only ABCD, every x is gone, and row 7 underneath is unchanged. A terminal that ignores an oversized count leaves the x's in place; one that carries the deletion onto the next row eats the start of row 7.

![Deleting more characters than the line has left on kitty in an isolated X11 window (test demo)](../media/a5/a5225e91b9961a6ec4c18f9474239bc2407f7e0e121a681eaee8af195b8eb508.png)

**Why this could not be scored**

- Test *past-line-end*: the test could not read the screen to check this
- Test *near-right-edge*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/dch-clamps-at-line-end/README.md)

<sub>`dec-vt102/edit/dch-clamps-at-line-end` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dch-clamps-at-line-end#past-line-end` ❔, `dec-vt102/edit/dch-clamps-at-line-end#near-right-edge` ❔, `dec-vt102/edit/dch-clamps-at-line-end#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#past-line-end`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#near-right-edge`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-leaves-cursor-in-place"></a>

## ✅ Deleting characters leaves the cursor where it was

When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. Editors depend on this: after deleting a word they type the replacement at the same spot without moving the cursor again.

**What you should see:** Row 8 first read "Hello, XXXXworld". The cursor went to the first X, the terminal deleted four characters, and a capital W was then written wherever the cursor had stopped. Row 8 now reads "Hello, World", and the line "Terminal answered:" matches "Correct answer: row 8, column 8" above it. A terminal that moves the cursor while deleting puts the W somewhere else on the row and answers a different position.

![Deleting characters leaves the cursor where it was on kitty in an isolated X11 window (test demo)](../media/89/89705fc9f0466ad79a9944432d6695360d72579cc3f5961e28f27f7e9582f348.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dch-leaves-cursor-in-place/README.md)

<sub>`dec-vt102/edit/dch-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dch-leaves-cursor-in-place#mid-line` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#past-line-end` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#last-column` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/edit/dch-leaves-cursor-in-place#mid-line`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-il-dl-zero-means-one"></a>

## ❔ A count of zero deletes or inserts one

Commands that delete characters, insert lines or delete lines take a count. DEC terminals read a count of 0 the same as 1, so the command always does something. Programs that compute the count and send 0 for "just one" rely on this; a terminal that treats 0 as "do nothing" leaves their screens out of date.

**What you should see:** Each edit below was sent with a count of 0. On row 5 the X has been deleted, so the digits read 1234 without a gap. Under "Insert one blank line above B" a blank row now separates A from B, and C follows B. Under "Delete the X line" the X line is gone, so E sits directly under D. A terminal that treats 0 as "nothing" still shows 12X34, no blank row between A and B, and the X line between D and E.

![A count of zero deletes or inserts one on kitty in an isolated X11 window (test demo)](../media/b0/b04b8708f6cd635db65b6f4d5d1f2b39adcb0370b5abf1e1a9f282fe24948016.png)

**Why this could not be scored**

- Test *dch*: the test could not read the screen to check this
- Test *il*: the test could not read the screen to check this
- Test *dl*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/dch-il-dl-zero-means-one/README.md)

<sub>`dec-vt102/edit/dch-il-dl-zero-means-one` · status draft · tests `dec-vt102/edit/dch-il-dl-zero-means-one#dch` ❔, `dec-vt102/edit/dch-il-dl-zero-means-one#il` ❔, `dec-vt102/edit/dch-il-dl-zero-means-one#dl` ❔, `dec-vt102/edit/dch-il-dl-zero-means-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#dch`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#il`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#dl`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-dl-move-cursor-to-column-one"></a>

## ✅ Inserting or deleting a line sends the cursor to the start of the line

When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. A program that assumes this, and writes straight after inserting a line, puts its text in the wrong place on a terminal that leaves the cursor where it was.

**What you should see:** The cursor was placed in column 40 of row 18 and a blank line was inserted there; the letter I and its label were then written wherever the cursor stood, so they start in column 1 of row 18. Then a line was deleted from column 40 of row 21, and the letter D with its label starts in column 1 of row 21. Both "Terminal answered:" lines match the "Correct answer:" lines above them. A terminal that leaves the cursor in column 40 answers column 40 and writes the I and D lines halfway across the screen.

![Inserting or deleting a line sends the cursor to the start of the line on kitty in an isolated X11 window (test demo)](../media/75/751a37a53d1f82967c14ffc35089dc797b602a55705d2bba99c08ec72bedf5cd.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-dl-move-cursor-to-column-one/README.md)

<sub>`dec-vt102/edit/il-dl-move-cursor-to-column-one` · status draft · tests `dec-vt102/edit/il-dl-move-cursor-to-column-one#il` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#dl` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#il-inside-region` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#dl-inside-region` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/edit/il-dl-move-cursor-to-column-one#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-stays-inside-scrolling-region"></a>

## ❔ Inserting lines inside a scrolling region

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**What you should see:** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

![Inserting lines inside a scrolling region on kitty in an isolated X11 window (test demo)](../media/0d/0d9cba00c278549215e9445e9ec6deeb4054e41df1a45d6ddda5b90e0021f70f.png)

**Why this could not be scored**

- Test *two-lines*: the test could not read the screen to check this
- Test *count-past-bottom-margin*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines` ❔, `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin` ❔, `dec-vt102/edit/il-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/il-stays-inside-scrolling-region#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

## ❔ Deleting lines inside a scrolling region

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**What you should see:** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

![Deleting lines inside a scrolling region on kitty in an isolated X11 window (test demo)](../media/77/77183c825533756cb054d7bd7a565600b79e385138ef5413f8d3d5762c12590a.png)

**Why this could not be scored**

- Test *two-lines*: the test could not read the screen to check this
- Test *count-past-bottom-margin*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/dl-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines` ❔, `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin` ❔, `dec-vt102/edit/dl-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt102/edit/dl-stays-inside-scrolling-region#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-dl-ignored-outside-scrolling-region"></a>

## ✅ Inserting or deleting lines outside the scrolling region does nothing

When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. Asking to insert or delete lines while the cursor is on one of those fixed rows is ignored, so the fixed rows can never be shifted by accident.

**What you should see:** Rows 6 to 9 formed a scrolling region and the cursor was on row 12, below it, in column 30. The terminal was told to insert one line and then to delete two. Rows 12, 13 and 14 still say they are on rows 12, 13 and 14, and the line "Terminal answered:" matches "Correct answer: row 12, column 30". A terminal that carries out the commands anyway moves or removes those lines and usually answers column 1.

![Inserting or deleting lines outside the scrolling region does nothing on kitty in an isolated X11 window (test demo)](../media/fe/fe92bc7e9a854fd7ffa3730172535df4f5fa1baa9147e7d2a3b93195ce35923f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-dl-ignored-outside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-dl-ignored-outside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-below` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-below` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-above` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-above` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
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

![Insert mode drops what is pushed off the right edge on kitty in an isolated X11 window (test demo)](../media/ce/ce0a1f332fc784ccd90fcbb8dc1c36268844122505597bdaeac53b9d9f862e11.png)

**Why this could not be scored**

- Test *at-right-edge*: the test could not read the screen to check this
- Test *full-line*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/irm-drops-characters-past-right-edge/README.md)

<sub>`dec-vt102/edit/irm-drops-characters-past-right-edge` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/irm-drops-characters-past-right-edge#at-right-edge` ❔, `dec-vt102/edit/irm-drops-characters-past-right-edge#full-line` ❔, `dec-vt102/edit/irm-drops-characters-past-right-edge#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#at-right-edge`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#full-line`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-irm-cursor-advances-as-in-replace"></a>

## ⏸️ Insert mode moves the cursor along as it writes

In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. Programs rely on this to know where the cursor is after inserting a word, so they can carry on writing without asking.

**What you should see:** Row 8 read "In insert mode: \[\] &lt;- ..." and the cursor went to the \] before the word "inserted" was written in insert mode. The word now sits between the brackets, the \] and the rest of the sentence moved right, and the line "Terminal answered:" matches "Correct answer: row 8, column 26", the column of the \]. A terminal that does not move the cursor while inserting answers column 18; one without insert mode writes over the \] and the text after it.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Writing in the last column waits before wrapping”](#dec-vt100-wrap-decawm-pending-wrap), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt102/edit/irm-cursor-advances-as-in-replace/README.md)

<sub>`dec-vt102/edit/irm-cursor-advances-as-in-replace` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/irm-cursor-advances-as-in-replace#advance` ⏸️, `dec-vt102/edit/irm-cursor-advances-as-in-replace#last-column` ⏸️, `dec-vt102/edit/irm-cursor-advances-as-in-replace#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.

</details>

<a id="dec-vt102-printer-mc-zero-prints-screen"></a>

## ❔ Printing the displayed page

The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings.

**What you should see:** SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows what the xterm sink received: a single-width line marker and an attribute reset, SCREEN, another attribute reset and a carriage return with line feed, then a bare carriage return and line feed for each of the 23 empty rows. On a terminal whose print carries plain text only, the expected bytes are SCREEN, a carriage return and a line feed, then a carriage return and line feed for each empty row; a terminal that ends its lines with a line feed alone shows only line feeds there.

![Printing the displayed page on kitty in an isolated X11 window (test demo)](../media/75/750b0c06dafc1b65300ff3da6d3f2fba4ac56a8fad93d0e770835035c60f7b2d.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the bytes sent to the printer
- Test *demo*: the test could not read the bytes sent to the printer

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-zero-prints-screen/README.md)

<sub>`dec-vt102/printer/mc-zero-prints-screen` · status draft · tests `dec-vt102/printer/mc-zero-prints-screen#scored` ❔, `dec-vt102/printer/mc-zero-prints-screen#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/printer/mc-zero-prints-screen#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/mc-zero-prints-screen#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-five-routes-to-printer"></a>

## ❔ Sending raw text to the printer

Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.

**What you should see:** The printer sink line shows RAW then 0x0D 0x0A, not just a line feed. The explanatory text is drawn only after printer-controller mode is turned off.

![Sending raw text to the printer on kitty in an isolated X11 window (test demo)](../media/78/78a5c5a786ca6627de01f94c491f4206276f3d4fd52c8a1924dbe4eade696d5e.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the bytes sent to the printer
- Test *demo*: the test could not read the bytes sent to the printer

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-five-routes-to-printer/README.md)

<sub>`dec-vt102/printer/mc-five-routes-to-printer` · status draft · tests `dec-vt102/printer/mc-five-routes-to-printer#scored` ❔, `dec-vt102/printer/mc-five-routes-to-printer#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/printer/mc-five-routes-to-printer#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/mc-five-routes-to-printer#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-four-resumes-display"></a>

## ❔ Returning from the printer to the screen

The screen starts with EARLIER. Printer-controller mode sends RAW to the printer without changing that line. After printer-controller mode is turned off, DISPLAY replaces EARLIER on screen and does not go to the printer.

**What you should see:** DISPLAY replaces EARLIER at the top left. The observed printer bytes contain RAW and its carriage-return/line-feed pair, with no DISPLAY text.

![Returning from the printer to the screen on kitty in an isolated X11 window (test demo)](../media/ba/ba4e14340954d544f84355b157136a3241dff131eef69b29b41cefa913829268.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-four-resumes-display/README.md)

<sub>`dec-vt102/printer/mc-four-resumes-display` · status draft · tests `dec-vt102/printer/mc-four-resumes-display#scored` ❔, `dec-vt102/printer/mc-four-resumes-display#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/printer/mc-four-resumes-display#scored`: no route: needs one of :grid, :checksum
- Note from test `dec-vt102/printer/mc-four-resumes-display#demo`: no route: needs one of :grid, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpex-selects-print-extent"></a>

## ❔ Printing the margin region or the whole page

OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page.

**What you should see:** OUT and IN remain on rows 1 and 2. The final sink observation contains both words for the full-page print; the separately scored first print contains only IN.

![Printing the margin region or the whole page on kitty in an isolated X11 window (test demo)](../media/a8/a834840e54bd22985bcb9eb4db96186ae8b2bdc9c0beac86680833534b997a0d.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the bytes sent to the printer
- Test *demo*: the test could not read the bytes sent to the printer

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/decpex-selects-print-extent/README.md)

<sub>`dec-vt102/printer/decpex-selects-print-extent` · status draft · tests `dec-vt102/printer/decpex-selects-print-extent#scored` ❔, `dec-vt102/printer/decpex-selects-print-extent#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/printer/decpex-selects-print-extent#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/decpex-selects-print-extent#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpff-controls-form-feed"></a>

## ❔ Ending a printed page with form feed

The same page is printed twice. Form-feed mode is off for the first print and on for the second. Only the second print should end with byte 12.

**What you should see:** FORM remains at the top of the screen. The final printer observation ends in 0x0C after the carriage-return and line-feed pairs; the earlier scored print has no 0x0C.

![Ending a printed page with form feed on kitty in an isolated X11 window (test demo)](../media/dd/dd4935893e0a0da17a25a12b2397ef53712e44b5027cae3b0d55f6014c3e49ef.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: the test could not read the bytes sent to the printer
- Test *demo*: the test could not read the bytes sent to the printer

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/decpff-controls-form-feed/README.md)

<sub>`dec-vt102/printer/decpff-controls-form-feed` · status draft · tests `dec-vt102/printer/decpff-controls-form-feed#scored` ❔, `dec-vt102/printer/decpff-controls-form-feed#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
- Note from test `dec-vt102/printer/decpff-controls-form-feed#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/decpff-controls-form-feed#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-reset-ris-resets-insert-mode"></a>

## ✅ A full reset turns insert mode off

A full reset puts the terminal back to how it was when it was switched on. Insert mode cannot be chosen in the VT102's set-up screen, so after a reset it is always off and new characters type over old ones. A program that resets the terminal before it starts relies on this; if insert mode survived, everything it wrote over old text would push that text along instead.

**What you should see:** Insert mode was switched on, the terminal was fully reset (which also clears the screen), and then this explanation was drawn. Row 8 first read "XXXXX &lt;- HELLO must replace these five X's"; then HELLO was written at the start of row 8. Row 8 now reads "HELLO &lt;- HELLO must replace these five X's" with no X left. If insert mode survived the reset, the X's are pushed right and row 8 reads "HELLOXXXXX &lt;- ...".

![A full reset turns insert mode off on kitty in an isolated X11 window (test demo)](../media/59/5957e72c661588723c1189c4609dab1de4fb2399df23c97cbff3b8220912e9b5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/reset/ris-resets-insert-mode/README.md)

<sub>`dec-vt102/reset/ris-resets-insert-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/reset/ris-resets-insert-mode#replace-after-reset` ✅, `dec-vt102/reset/ris-resets-insert-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-18T100211Z-abc1`, primary cold run of a paired acquisition, recorded 2026-12-18T10:02:11Z.
- Terminal `kitty 0.50.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a75ee2605c7d94906ccf19060dd2e545ab080757`
- Capture: KITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d1021adbfcc081cf8fc087559cc5baa19c9d087884b8ad09c952467542ca8834.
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

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 2; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt102 | 75.6% (59/78) | 61.4% (78/127) | 127 | 59 | 18 | 0 | 1 | 49 | 0 | 0 |
| dec-vt102 (own) | — (4/5, n<10) | 31.3% (5/16) | 16 | 4 | 1 | 0 | 0 | 11 | 0 | 0 |
| dec-vt100 (own) | 76.9% (30/39) | 68.4% (39/57) | 57 | 30 | 9 | 0 | 0 | 18 | 0 | 0 |
| ecma-48 (own) | 96.2% (25/26) | 72.2% (26/36) | 36 | 25 | 1 | 0 | 0 | 10 | 0 | 0 |
| ecma-35 (own) | — | 0% (0/8) | 8 | 0 | 0 | 0 | 0 | 8 | 0 | 0 |
| dec-vt52 (own) | — (0/8, n<10) | 80% (8/10) | 10 | 0 | 7 | 0 | 1 | 2 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 75.6% (59/78) | 61.4% (78/127) | 127 | 59 | 18 | 0 | 1 | 49 | 0 | 0 |
| cumulative L1 | 75.6% (59/78) | 61.4% (78/127) | 127 | 59 | 18 | 0 | 1 | 49 | 0 | 0 |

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

- Run `2026-12-18T100211Z-abc1`: primary cold run of a paired acquisition · no level limit · 31 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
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
- Run `2026-12-18T093311Z-b0eb`: primary cold run of a paired acquisition · no level limit · 26 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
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
- Run `2026-12-18T090825Z-ea09`: primary cold run of a paired acquisition · no level limit · 25 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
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
- Run `2026-12-18T084046Z-4981`: primary cold run of a paired acquisition · no level limit · 34 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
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
- Run `2026-12-01T140725Z-144d`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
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
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. These pictures have not been independently verified, so the comparisons are not scored.
- Run `2026-11-23T165740Z-d89c`: primary cold run of a paired acquisition · no level limit · 10 behaviours
- device attributes (DA1): `?62;52;c`
- secondary device attributes (DA2): `>1;4000;50c`
- version (XTVERSION): `kitty(0.50.0)`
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
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. These pictures have not been independently verified, so the comparisons are not scored.

</details>
