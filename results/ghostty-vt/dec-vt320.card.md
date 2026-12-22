# How libghostty-vt, Ghostty's terminal library (no window) did against DEC VT320 (DEC Level 3)

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

The newest results counted 184 behaviours: 117 pass, 30 fail, 14 unsupported, 22 unobservable, 1 not-applicable. 1 more rests on a rule that is disputed or unsettled and is not counted. Of the unobservable ones: 7 cannot be checked here, 11 blocked by another check, 4 not checked yet.

<sub>Verification of the rules themselves: 23 verified; 9 verified-provisional; 117 awaiting re-verification; 35 draft; 1 disputed.</sub>

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `dec-vt320`</sub>

This card covers all 184 behaviours in [DEC VT320 (DEC Level 3)](../../library/README.md#dec-vt320) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored.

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
| ✅ pass | [Opening a gap in a row](#ecma-48-edit-ich-inserts-blank-characters) | A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. |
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
| ✅ pass | [Blanking out a few characters](#ecma-48-erase-ech-erases-characters-at-cursor) | A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Asking the terminal what kind of device it is](#ecma-48-reports-da-request-answered) | A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. |
| ✅ pass | [Asking the terminal whether it is working](#ecma-48-reports-dsr-five-answered-with-status) | A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". |
| ✅ pass | [Going to the start of the next row in one step](#ecma-48-scroll-nel-moves-to-start-of-next-line) | A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. |
| ✅ pass | [Stepping the cursor up one row](#ecma-48-scroll-ri-moves-cursor-up-one-line) | A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. |
| ✅ pass | [Bold text](#ecma-48-sgr-sgr-one-selects-bold) | A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. |
| ✅ pass | [Underlined text](#ecma-48-sgr-sgr-four-selects-underline) | A program can switch on underlining for whatever it writes next, until it switches it off again. |
| ✅ pass | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again. |
| ✅ pass | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back. |
| ✅ pass | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. |
| ✅ pass | [Switching one text style off](#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | A program can switch off just one style, such as underline, while keeping the others, such as bold. |
| ✅ pass | [Setting a tab stop](#ecma-48-tabs-hts-sets-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. |
| ✅ pass | [Removing one tab stop](#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. |
| ❌ fail | [Removing one tab stop with the short form](#ecma-48-tabs-tbc-no-parameter-means-zero) | When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. |
| ✅ pass | [Removing all tab stops](#ecma-48-tabs-tbc-three-clears-all-stops) | A program can remove every tab stop at once, so it can then set exactly the stops it wants. |
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. |
| ✅ pass | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ❌ fail | [VT52 arrow commands move one step and stop at the edge](#dec-vt52-cursor-cursor-moves-stop-at-edges) | The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. |
| ❌ fail | [The VT52 home command](#dec-vt52-cursor-esc-h-homes-cursor) | The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. |
| ❌ fail | [The VT52 jump to a row and column](#dec-vt52-cursor-esc-y-addresses-line-and-column) | The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. |
| ⏸️ blocked by another check | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values), [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | Not scored: they rely on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal. |
| ❌ fail | [The VT52 reverse line feed moves up a row](#dec-vt52-cursor-esc-i-moves-cursor-up) | The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping. |
| ❌ fail | [The VT52 erase to the end of the screen](#dec-vt52-erase-esc-j-erases-to-end-of-screen) | The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. |
| ❌ fail | [The VT52 erase to the end of the line](#dec-vt52-erase-esc-k-erases-to-end-of-line) | The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. |
| ❌ fail | [Identifying VT52 compatibility mode](#dec-vt52-reports-esc-z-identifies-as-vt52) | A program can ask whether a terminal is using the older VT52 commands. |
| ❌ fail | [The VT52 reverse line feed scrolls back at the top](#dec-vt52-scroll-esc-i-at-top-scrolls-down) | On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. |
| ✅ pass | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set. |
| ✅ pass | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [A zero row or column in a cursor jump means 1](#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ✅ pass | [Moving the cursor up stops at the top of the scrolling region](#dec-vt100-cursor-cuu-stops-at-top-margin) | When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. |
| ✅ pass | [Moving the cursor down stops at the bottom of the scrolling region](#dec-vt100-cursor-cud-stops-at-bottom-margin) | When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. |
| ✅ pass | [Moving the cursor right stops at the right edge](#dec-vt100-cursor-cuf-stops-at-right-margin) | When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. |
| ✅ pass | [Moving the cursor left stops at the left edge](#dec-vt100-cursor-cub-stops-at-left-margin) | When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. |
| ✅ pass | [A cursor move of zero steps moves one step](#dec-vt100-cursor-cursor-moves-treat-zero-as-one) | DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. |
| ✅ pass | [Moving the cursor never scrolls the screen](#dec-vt100-cursor-cursor-moves-never-scroll) | Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. |
| ✅ pass | [Backspace in the first column stays put](#dec-vt100-cursor-bs-stops-at-left-margin) | Backspace moves the cursor one place to the left. |
| ✅ pass | [Vertical tab and form feed act as a line feed](#dec-vt100-cursor-vt-and-ff-act-as-line-feed) | Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. |
| ✅ pass | [Saving and restoring the cursor position](#dec-vt100-cursor-decsc-saves-cursor-position) | A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. |
| ✅ pass | [Saving and restoring the text style](#dec-vt100-cursor-decsc-saves-graphic-rendition) | Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. |
| ✅ pass | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |
| ✅ pass | [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode) | When origin mode is on, cursor jumps count from the top of the scrolling region. |
| ✅ pass | [Erasing part of the screen leaves the cursor where it is](#dec-vt100-erase-ed-leaves-cursor-in-place) | A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. |
| ✅ pass | [Clearing the whole screen does not move the cursor](#dec-vt100-erase-ed-two-leaves-cursor-in-place) | Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. |
| ✅ pass | [Erasing part of a line leaves the cursor where it is](#dec-vt100-erase-el-leaves-cursor-in-place) | A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. |
| ✅ pass | [Arrow keys switch their reports](#dec-vt100-keyboard-decckm-selects-cursor-encoding) | The four arrow keys send cursor movements in normal mode and application reports in application mode. |
| ❌ fail | [The keypad can send application reports](#dec-vt100-keyboard-deckpam-selects-application-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. |
| ✅ pass | [The keypad returns to numbers](#dec-vt100-keyboard-deckpnm-restores-numeric-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ⏸️ blocked by another check | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | Not scored: it relies on [“Double-width lines hold half as many characters”](#dec-vt100-lines-decdwl-halves-line-width), which came out fail on this terminal. |
| ❌ fail | [Double-height lines hold half as many characters](#dec-vt100-lines-decdhl-halves-line-width) | A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. |
| ❌ fail | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ⏸️ blocked by another check | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Not scored: it relies on [“Switching between 80 and 132 columns”](#dec-vt100-modes-deccolm-selects-column-count), which came out fail on this terminal. |
| ✅ pass | [New-line mode also applies to vertical tab and form feed](#dec-vt100-modes-lnm-applies-to-vt-and-ff) | On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. |
| ✅ pass | [Switching the whole screen to dark-on-light](#dec-vt100-modes-decscnm-is-a-mode) | A DEC terminal can turn its whole screen to dark letters on a light background and back. |
| ❌ fail | [Switching to the older VT52 command set](#dec-vt100-modes-decanm-reset-enters-vt52-mode) | A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. |
| – cannot be checked here | [Reversing the screen colours](#dec-vt100-rendering-decscnm-reverses-screen) | Screen reversal exchanges the foreground and background for the whole page.<br>*This library does not render the terminal display.* |
| ❔ not checked yet | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows.<br>*This library does not render the terminal display. The picture has not been compared with an approved picture for this terminal.* |
| ❔ not checked yet | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows.<br>*This library does not render the terminal display. The picture has not been compared with an approved picture for this terminal.* |
| ❔ not checked yet | [A wide line drawn at normal width again](#dec-vt100-rendering-decswl-draws-single-width-again) | Row 5 is first made double width and BIG is written on it.<br>*The picture has not been compared with an approved picture for this terminal. This library does not render the terminal display.* |
| ❔ not checked yet | [An erased wide line drawn at normal width again](#dec-vt100-rendering-erase-draws-single-width-again) | Row 5 is first made double width and WIDE is written on it.<br>*The picture has not been compared with an approved picture for this terminal. This library does not render the terminal display.* |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ❌ fail | [Identifying as a VT300-series terminal](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT320 answers 63, the code for a Level 3 (VT300-series) terminal, followed by numbers for its optional features. |
| ✅ pass | [How long a full reset keeps the terminal from answering](#dec-vt100-reset-ris-reply-timing) | A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. |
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
| ✅ pass | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. |
| ✅ pass | [A text style stays on when the cursor moves](#dec-vt100-sgr-sgr-persists-across-cursor-moves) | Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. |
| ✅ pass | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. |
| ✅ pass | [A tab past the last tab stop stops at the right edge](#dec-vt100-tabs-ht-stops-at-last-column) | A tab moves the cursor to the next tab stop. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Moving the cursor away cancels a waiting wrap](#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | After a character lands in the last column, the terminal waits to wrap until the next character arrives. |
| ✅ pass | [Changing the text style keeps a waiting wrap](#dec-vt100-wrap-pending-wrap-survives-sgr) | Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. |
| ✅ pass | [With wrapping off, the last column is overwritten](#dec-vt100-wrap-decawm-reset-overwrites-last-column) | With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. |
| ✅ pass | [Deleting more characters than the line has left](#dec-vt102-edit-dch-clamps-at-line-end) | A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. |
| ✅ pass | [Deleting characters leaves the cursor where it was](#dec-vt102-edit-dch-leaves-cursor-in-place) | When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. |
| ❌ fail | [A count of zero deletes or inserts one](#dec-vt102-edit-dch-il-dl-zero-means-one) | Commands that delete characters, insert lines or delete lines take a count. |
| ✅ pass | [Inserting or deleting a line sends the cursor to the start of the line](#dec-vt102-edit-il-dl-move-cursor-to-column-one) | When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. |
| ✅ pass | [Inserting lines inside a scrolling region](#dec-vt102-edit-il-stays-inside-scrolling-region) | A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. |
| ✅ pass | [Deleting lines inside a scrolling region](#dec-vt102-edit-dl-stays-inside-scrolling-region) | Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. |
| ✅ pass | [Inserting or deleting lines outside the scrolling region does nothing](#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) | When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. |
| ✅ pass | [Insert mode drops what is pushed off the right edge](#dec-vt102-edit-irm-drops-characters-past-right-edge) | In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it. |
| ✅ pass | [Insert mode moves the cursor along as it writes](#dec-vt102-edit-irm-cursor-advances-as-in-replace) | In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. |
| – cannot be checked here | [Printing the displayed page](#dec-vt102-printer-mc-zero-prints-screen) | The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print.<br>*This library does not expose a printer or implement Media Copy.* |
| – cannot be checked here | [Sending raw text to the printer](#dec-vt102-printer-mc-five-routes-to-printer) | Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.<br>*This library does not expose a printer or implement Media Copy.* |
| ❌ fail | [Returning from the printer to the screen](#dec-vt102-printer-mc-four-resumes-display) | The screen starts with EARLIER. |
| – cannot be checked here | [Printing the margin region or the whole page](#dec-vt102-printer-decpex-selects-print-extent) | OUT is outside a two-row margin region and IN is inside.<br>*This library does not expose a printer or implement Media Copy.* |
| – cannot be checked here | [Ending a printed page with form feed](#dec-vt102-printer-decpff-controls-form-feed) | The same page is printed twice.<br>*This library does not expose a printer or implement Media Copy.* |
| ✅ pass | [A full reset turns insert mode off](#dec-vt102-reset-ris-resets-insert-mode) | A full reset puts the terminal back to how it was when it was switched on. |
| ✅ pass | [Making room for characters leaves the cursor where it is](#dec-vt220-edit-ich-leaves-cursor-in-place) | A program can open a gap of blank spaces at the cursor, pushing the rest of the line to the right, and then type into the gap. |
| ✅ pass | [Making room for "zero" characters makes room for one](#dec-vt220-edit-ich-zero-parameter-inserts-one) | When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. |
| ✅ pass | [Selective erase of the screen spares protected text](#dec-vt220-erase-decsed-skips-protected-cells) | A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. |
| ✅ pass | [Selective erase of a line spares protected text](#dec-vt220-erase-decsel-skips-protected-cells) | Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. |
| ✅ pass | [Ordinary erasing removes protected text too](#dec-vt220-erase-ed-and-el-ignore-protection) | Protecting text only shields it from the special "selective" erase. |
| ✅ pass | [Saving the cursor also saves whether new text is protected](#dec-vt220-erase-decsc-saves-protection-state) | When a program saves the cursor, the terminal also remembers whether text written next should be protected from selective erasing. |
| ✅ pass | [Selective erasing leaves the cursor where it is](#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards. |
| ✅ pass | [Erasing a few characters leaves the cursor where it is](#dec-vt220-erase-ech-leaves-cursor-in-place) | A program can blank out a few characters starting at the cursor, for example to clear the old contents of a short field before typing new ones. |
| ✅ pass | [Erasing "zero" characters erases one](#dec-vt220-erase-ech-zero-parameter-erases-one) | When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. |
| ❌ fail | [A loaded Shift-function key sends its text](#dec-vt220-keyboard-decudk-invokes-loaded-string) | The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. |
| ❌ fail | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ⏸️ blocked by another check | [Asking for a compatibility level that does not exist changes nothing](#dec-vt220-level-decscl-ignores-unsupported-level), [In VT100 mode the soft reset is ignored](#dec-vt220-level-decstr-ignored-at-level-one), [Imitating a VT100 does not change what the terminal says it is](#dec-vt320-level-da1-keeps-level-three-after-decscl), [In VT100 mode the newer questions go unanswered](#dec-vt320-level-decscl-sixty-one-drops-vt300-reports), [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level) | Not scored: they rely on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal. |
| ➖ not-applicable | [The one-byte form of the command prefix works](#dec-vt220-level-c1-csi-byte-starts-control-sequence) | Most terminal commands start with the two characters ESC and \[. |
| ❌ fail | [Eight-bit replies use a one-byte command prefix](#dec-vt220-level-s8c1t-selects-eight-bit-replies) | A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. |
| ⏸️ blocked by another check | [Seven-bit replies use a two-byte command prefix](#dec-vt220-level-s7c1t-selects-seven-bit-replies) | Not scored: it relies on [“Eight-bit replies use a one-byte command prefix”](#dec-vt220-level-s8c1t-selects-eight-bit-replies), which came out fail on this terminal. |
| ❌ fail | [The compatibility command chooses the reply prefix](#dec-vt220-level-decscl-pc-selects-reply-form) | A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. |
| ✅ pass | [Hiding and showing the cursor](#dec-vt220-modes-dectcem-is-a-mode) | Programs that draw animations, progress bars or full-screen pictures often hide the blinking cursor so it does not flicker around the screen, and show it again when they are done. |
| ❌ fail | [Switching between national and international alphabets](#dec-vt220-modes-decnrcm-is-a-mode) | VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. |
| – cannot be checked here | [Hiding the text cursor](#dec-vt220-rendering-dectcem-hides-cursor) | The cursor is positioned between two square brackets and switched off.<br>*This library does not render the terminal display.* |
| – cannot be checked here | [Drawing a small downloaded hollow box](#dec-vt220-rendering-decdld-loads-custom-glyph) | A program can supply its own tiny letter shapes.<br>*This library does not render the terminal display.* |
| ✅ pass | [Asking the terminal for its model number and version](#dec-vt220-reports-da2-reply-shape) | Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. |
| 🚫 unsupported | [Asking whether a printer is attached](#dec-vt220-reports-dsr-printer-status-answered) | A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. |
| 🚫 unsupported | [Asking whether the programmable keys are locked](#dec-vt220-reports-dsr-udk-status-answered) | On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. |
| 🚫 unsupported | [Asking which keyboard language is set](#dec-vt220-reports-dsr-keyboard-language-answered) | DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. |
| ❌ fail | [A soft reset undoes a scrolling region and relative addressing](#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. |
| ⏸️ blocked by another check | [A soft reset does not move the cursor](#dec-vt220-reset-decstr-keeps-cursor-position) | Not scored: it relies on [“A soft reset undoes a scrolling region and relative addressing”](#dec-vt220-reset-decstr-resets-origin-mode-and-margins), which came out fail on this terminal. |
| ❌ fail | [A soft reset turns automatic wrapping off](#dec-vt220-reset-decstr-turns-autowrap-off) | With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. |
| ❌ fail | [A soft reset switches typing over back on](#dec-vt220-reset-decstr-resets-insert-mode) | In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. |
| ❌ fail | [A soft reset makes new text plain and erasable again](#dec-vt220-reset-decstr-resets-character-attributes) | Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. |
| ❌ fail | [A soft reset forgets a saved cursor position](#dec-vt220-reset-decstr-resets-saved-cursor) | A program can save the cursor position and later jump back to it. |
| ❌ fail | [A soft reset brings back ordinary letters](#dec-vt220-reset-decstr-resets-character-sets) | Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. |
| ❌ fail | [Two ways to switch the keypad](#dec-vt320-keyboard-decnkm-selects-keypad-encoding) | The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. |
| 🚫 unsupported | [Asking whether a standard switch is on or off](#dec-vt320-reports-decrqm-ansi-mode-reports-set-or-reset) | Terminals have on/off switches called modes; insert mode, for example, makes new text push the rest of the line to the right instead of writing over it. |
| ✅ pass | [Asking whether one of DEC's own switches is on or off](#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. |
| 🚫 unsupported | [Asking about a switch the terminal does not have](#dec-vt320-reports-decrqm-unknown-mode-answers-zero) | When a program asks about a switch the terminal has never heard of, the terminal should still answer, saying it does not know that switch. |
| 🚫 unsupported | [A switch the terminal cannot turn on says it is fixed off](#dec-vt320-reports-decrqm-hem-answers-permanently-reset) | Some standard switches describe features a terminal does not have. |
| ✅ pass | [Asking where the scrolling area is](#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. |
| ✅ pass | [Asking which text style is switched on](#dec-vt320-reports-decrqss-reports-graphic-rendition) | Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. |
| 🚫 unsupported | [Asking whether new text is protected from erasing](#dec-vt320-reports-decrqss-reports-character-protection) | A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. |
| ✅ pass | [Asking about a setting the terminal cannot report](#dec-vt320-reports-decrqss-unknown-request-has-no-data) | When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. |
| ❌ fail<sub> · not counted: the rule itself is disputed or unsettled</sub> | [The first digit of a settings report says whether the question made sense](#dec-vt320-reports-decrpss-valid-flag-is-zero) | Every answer to a settings question starts with a digit saying whether the question was understood. |
| 🚫 unsupported | [Asking for the saved-cursor details: the position](#dec-vt320-reports-deccir-reports-cursor-position) | Besides the ordinary "where is the cursor" question, a VT320 can send a fuller report of everything that saving the cursor would remember: its position, the text style, the character sets in use and a few flags. |
| 🚫 unsupported | [Asking for the saved-cursor details: origin mode and the waiting wrap](#dec-vt320-reports-deccir-reports-origin-and-wrap-flags) | The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. |
| 🚫 unsupported | [Asking for the saved-cursor details: the text style](#dec-vt320-reports-deccir-reports-graphic-rendition) | The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. |
| 🚫 unsupported | [Asking for the saved-cursor details: the character sets](#dec-vt320-reports-deccir-reports-character-sets) | A terminal keeps up to four character sets loaded, such as ordinary letters and the line-drawing set used for boxes, and switches between them. |
| 🚫 unsupported | [Asking where the tab stops are](#dec-vt320-reports-dectabsr-lists-tab-stops) | The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. |
| ❌ fail | [Putting back a saved list of tab stops](#dec-vt320-reports-decrsps-restores-tab-stops) | A program that has asked for the list of tab stops can later send the same list back, and the terminal sets exactly those stops again. |
| 🚫 unsupported | [Asking which set of accented letters the user prefers](#dec-vt320-reports-decrqupss-reports-supplemental-set) | A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. |
| 🚫 unsupported | [Asking whether saved-cursor text is protected from erasing](#dec-vt320-reports-deccir-reports-character-protection) | The full cursor report includes whether newly written text is protected from selective erasing. |

<a id="ecma-48-controls-bs-moves-back-one-position"></a>

## ✅ Moving back one character

In this left-to-right example, a backspace moves the cursor left without printing a character. A program can then replace the character it has just written.

**What you should see:** A covers the dot at row 8, column 19. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 19. If the move fails, the dot remains and A lands elsewhere.

![Moving back one character on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/c1/c19bb5f49ce419c195a396a28492f060d8a07fd0e4b0ea91b05001c7477fbaba.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Moving back one character                                                       |
|                                                                                |
|A should cover the dot below; the move starts at row 8, column 20.              |
|                                                                                |
|Correct position: row 8, column 19                                              |
|Terminal reported: row 8, column 19                                             |
|                                                                                |
|                  A                                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|A dot left behind means the move went wrong.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/bs-moves-back-one-position/README.md)

<sub>`ecma-48/controls/bs-moves-back-one-position` · status verified · tests `ecma-48/controls/bs-moves-back-one-position#interior` ✅, `ecma-48/controls/bs-moves-back-one-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-cr-moves-to-line-home"></a>

## ✅ Returning to the start of a line

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**What you should see:** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

![Returning to the start of a line on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/89/89cbf92668e164d42ce0b886f63868bf7d665bf08d89a329749de790ad3344e7.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Returning to the start of a line                                                |
|                                                                                |
|A should cover the dot below; the move starts at row 8, column 20.              |
|                                                                                |
|Correct position: row 8, column 1                                               |
|Terminal reported: row 8, column 1                                              |
|                                                                                |
|A                                                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|A dot left behind means the move went wrong.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/cr-moves-to-line-home/README.md)

<sub>`ecma-48/controls/cr-moves-to-line-home` · status verified · tests `ecma-48/controls/cr-moves-to-line-home#interior` ✅, `ecma-48/controls/cr-moves-to-line-home#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-lf-moves-to-following-line"></a>

## ✅ Moving down without returning left

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**What you should see:** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

![Moving down without returning left on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/95/953a41ef9a2738072b203ebc5ada8e485a67a7eea886532643cf1dec98417c54.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Moving down without returning left                                              |
|                                                                                |
|A should cover the dot below; the move starts at row 8, column 20.              |
|                                                                                |
|Correct position: row 9, column 20                                              |
|Terminal reported: row 9, column 20                                             |
|                                                                                |
|                                                                                |
|                   A                                                            |
|                                                                                |
|                                                                                |
|A dot left behind means the move went wrong.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/lf-moves-to-following-line/README.md)

<sub>`ecma-48/controls/lf-moves-to-following-line` · status verified · tests `ecma-48/controls/lf-moves-to-following-line#interior` ✅, `ecma-48/controls/lf-moves-to-following-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-vt-preserves-character-position"></a>

## ✅ Keeping the column during a vertical tab

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a vertical tab on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0c/0c83f2f1b3a8bcf165b8cc8f1e33b5099b57fbd585b1265c1e9fb1fabc52ff29.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Keeping the column during a vertical tab                                        |
|                                                                                |
|Only the column is tested. DEC moves down one row; ECMA asks for                |
|the next line tab stop. That destination is NOT tested here.                    |
|                                                                                |
|                   |                                                            |
|                                                                                |
|                                                                                |
|                   A                                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                   |                                                            |
|                                                                                |
|Correct reply: any row, column 20. A should line up with the bars.              |
|Terminal reported: ESC [ 9 ; 2 0 R                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/vt-preserves-character-position/README.md)

<sub>`ecma-48/controls/vt-preserves-character-position` · status verified · tests `ecma-48/controls/vt-preserves-character-position#column` ✅, `ecma-48/controls/vt-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-ff-preserves-character-position"></a>

## ✅ Keeping the column during a form feed

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a form feed on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/8f/8fa1c2d69f3731d07ba4b751ff27c3203ef999e13c24fbffd351c785682c77fc.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Keeping the column during a form feed                                           |
|                                                                                |
|Only the column is tested. DEC moves down one row; ECMA asks for                |
|the next form or page. That destination is NOT tested here.                     |
|                                                                                |
|                   |                                                            |
|                                                                                |
|                                                                                |
|                   A                                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                   |                                                            |
|                                                                                |
|Correct reply: any row, column 20. A should line up with the bars.              |
|Terminal reported: ESC [ 9 ; 2 0 R                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/ff-preserves-character-position/README.md)

<sub>`ecma-48/controls/ff-preserves-character-position` · status verified · tests `ecma-48/controls/ff-preserves-character-position#column` ✅, `ecma-48/controls/ff-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/17/175fa8869d9e0099d74e324d59321c3f85a34af0142d3baf009ecf12def4cc69.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 49
+--------------------------------------------------------------------------------+
|Jumping the cursor to a row and column                                          |
|                                                                                |
|Each corner and side of the frame below was drawn after a jump to it.           |
|                                                                                |
|                   +---------------------------------------+                    |
|                   |                                       |                    |
|                   |                                       |                    |
|                   |   This line should be inside the box  |                    |
|                   |                                       |                    |
|                   |                                       |                    |
|                   +---------------------------------------+                    |
|                                                                                |
|If the jumps work, the frame is a clean rectangle with the sentence inside.     |
|The cursor should rest between these brackets: [ ]                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup-default-parameters"></a>

## ✅ Leaving out the row or column of a cursor jump

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**What you should see:** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Leaving out the row or column of a cursor jump on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/07/07bcccfcef24260b4834d4723a1c621ebf812c8cf1a792cb51c834173b63e94a.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|A     B  <- an A should cover the first dot and a B the second                  |
|                                                                                |
|Leaving out the row or column of a cursor jump                                  |
|                                                                                |
|A: a jump with no numbers at all          -> row 1, column 1                    |
|B: a jump with only a column, 7           -> row 1, column 7                    |
|C: a jump with row 10 and an empty column -> row 10, column 1                   |
|D: a jump with only a row, 12             -> row 12, column 1                   |
|                                                                                |
|C  <- C should cover this dot                                                   |
|                                                                                |
|D  <- D should cover this dot                                                   |
|                                                                                |
|                                                                                |
|                                                                                |
|Letters that land here missed their jump:                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup-default-parameters/README.md)

<sub>`ecma-48/cursor/cup-default-parameters` · status verified · tests `ecma-48/cursor/cup-default-parameters#no-parameters` ✅, `ecma-48/cursor/cup-default-parameters#empty-line` ✅, `ecma-48/cursor/cup-default-parameters#empty-column` ✅, `ecma-48/cursor/cup-default-parameters#trailing-column-omitted` ✅, `ecma-48/cursor/cup-default-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuu-moves-cursor-up"></a>

## ✅ Moving the cursor up

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**What you should see:** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor up on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/72/72fb78a50e51b1c35ea6a9ecb409d93c55089c8f924380e9c1bd05694dda3db1.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Moving the cursor up                                                            |
|                                                                                |
|Two letters were written after moving the cursor up from row 20.                |
|                                                                                |
|Right after the first move the terminal was asked where the cursor is.          |
|Correct answer:      row 15, column 10                                          |
|Terminal answered:   row 15, column 10                                          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|         A <- A, moved up 5 rows, should cover this dot                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                             B <- B, moved up with no number                    |
|Both moves start on this row.                                                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuu-moves-cursor-up/README.md)

<sub>`ecma-48/cursor/cuu-moves-cursor-up` · status verified · tests `ecma-48/cursor/cuu-moves-cursor-up#by-count` ✅, `ecma-48/cursor/cuu-moves-cursor-up#no-parameter` ✅, `ecma-48/cursor/cuu-moves-cursor-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cud-moves-cursor-down"></a>

## ✅ Moving the cursor down

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**What you should see:** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor down on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d4/d48f7e6d98561544778f403ddc925f12baf7fecb996cfa0070f7737c4d02b218.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Moving the cursor down                                                          |
|                                                                                |
|Two letters were written after moving the cursor down from row 8.               |
|                                                                                |
|Right after the first move the terminal was asked where the cursor is.          |
|                                                                                |
|                                                                                |
|Both moves start on this row.                                                   |
|                             B <- B, moved down with no number                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|         A <- A, moved down 7 rows, should cover this dot                       |
|                                                                                |
|                                                                                |
|Correct answer:      row 15, column 10                                          |
|Terminal answered:   row 15, column 10                                          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cud-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/cud-moves-cursor-down` · status verified · tests `ecma-48/cursor/cud-moves-cursor-down#by-count` ✅, `ecma-48/cursor/cud-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/cud-moves-cursor-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuf-moves-cursor-right"></a>

## ✅ Moving the cursor right

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**What you should see:** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/3f/3fa2f47658b07ad16a569db43da3108875ddd46b30285bdd403b4d9bb8b826ae.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Moving the cursor right                                                         |
|                                                                                |
|Two letters were written after moving right from the bar in column 10.          |
|                                                                                |
|Right after the first move the terminal was asked where the cursor is.          |
|                                                                                |
|                                                                                |
|         |                   A <- A, moved 20 columns right                     |
|                                                                                |
|                                                                                |
|                                                                                |
|         |B  <- B, moved right with no number, should cover the dot             |
|                                                                                |
|                                                                                |
|Correct answer:      row 8, column 30                                           |
|Terminal answered:   row 8, column 30                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuf-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/cuf-moves-cursor-right` · status verified · tests `ecma-48/cursor/cuf-moves-cursor-right#by-count` ✅, `ecma-48/cursor/cuf-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/cuf-moves-cursor-right#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cub-moves-cursor-left"></a>

## ✅ Moving the cursor left

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**What you should see:** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor left on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/04/04275c7641d535c63320da952ccddc3d08b07bfba76b39f384923c3aff3a3814.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Moving the cursor left                                                          |
|                                                                                |
|Two letters were written after moving left from the bar in column 50.           |
|                                                                                |
|Right after the first move the terminal was asked where the cursor is.          |
|                                                                                |
|                                                                                |
|                             A                   | <- A starts here             |
|                             ^ A, moved 20 left, should cover this dot          |
|                                                                                |
|                                                                                |
|                                                B| <- B starts here             |
|              no number: B should cover the dot ^                               |
|                                                                                |
|Correct answer:      row 8, column 30                                           |
|Terminal answered:   row 8, column 30                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cub-moves-cursor-left/README.md)

<sub>`ecma-48/cursor/cub-moves-cursor-left` · status verified · tests `ecma-48/cursor/cub-moves-cursor-left#by-count` ✅, `ecma-48/cursor/cub-moves-cursor-left#no-parameter` ✅, `ecma-48/cursor/cub-moves-cursor-left#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

## ✅ Jumping the cursor to a row and column (second form)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**What you should see:** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Jumping the cursor to a row and column (second form) on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/54/54b47c2c6341bdf9b9a62256f1cabb9a95393f495e09162d1b9002487276fb52.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Jumping the cursor with the second form                                       C |
|                                       C, sent only column 79, covers the dot ^ |
|                                                                                |
|Three letters were written after jumps with the second form of the jump.        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                       A <- A, sent to row 8, column 40         |
|                                                                                |
|                                                                                |
|                                                                                |
|B <- B, sent only row 12                                                        |
|                                                                                |
|                                                                                |
|Right after the jump of A the terminal was asked where the cursor is.           |
|Correct answer:      row 8, column 40                                           |
|Terminal answered:   row 8, column 40                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

<sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column` · status verified · tests `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#positions` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#no-parameters` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#empty-line` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#column-omitted` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ✅ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/70/700ac00e1bfc98a0e816770fbd73c8311d5ecfbe392956385a0894578fbf3894.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Opening a gap in a row                                                          |
|                                                                                |
|The alphabet was written on the lower row below, then five blank characters     |
|were inserted in front of its letter J, pushing J to Z five columns right.      |
|                                                                                |
|                                                                                |
|Correct result:      ABCDEFGHI     JKLMNOPQRSTUVWXYZ                            |
|Terminal's result:   ABCDEFGHI     JKLMNOPQRSTUVWXYZ                            |
|                                                                                |
|The two lines above should match exactly.                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/ich-inserts-blank-characters#by-count` ✅, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ✅, `ecma-48/edit/ich-inserts-blank-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ✅ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Deleting characters from a row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/53/5389de4b2fd578a98356bd091bb4ba049dd1a743ab59fe7682e0225c330606a7.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Deleting characters from a row                                                  |
|                                                                                |
|The alphabet was written on the lower row below, then five characters were      |
|deleted starting at its letter J, pulling O to Z five columns left.             |
|                                                                                |
|                                                                                |
|Correct result:      ABCDEFGHIOPQRSTUVWXYZ                                      |
|Terminal's result:   ABCDEFGHIOPQRSTUVWXYZ                                      |
|                                                                                |
|The two lines above should match exactly.                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dch-deletes-characters#by-count` ✅, `ecma-48/edit/dch-deletes-characters#no-parameter` ✅, `ecma-48/edit/dch-deletes-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/edit/dch-deletes-characters#by-count`: Readback: screen grid
- Note from test `ecma-48/edit/dch-deletes-characters#no-parameter`: Readback: screen grid
- Note from test `ecma-48/edit/dch-deletes-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-il-inserts-blank-lines"></a>

## ✅ Inserting blank rows

A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below.

**What you should see:** Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height.

![Inserting blank rows on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/55/555bbf04cbeba28d70c443551e5ceca65f24693f6cd6e397497c8c7e862e912d.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Inserting blank rows                                                            |
|                                                                                |
|Five numbered lines were written on rows 8 to 12, then two blank rows were      |
|inserted at row 10. Lines 3, 4 and 5 should have moved two rows down.           |
|                                                                                |
|Correct result: line 1, line 2, two empty rows, then lines 3, 4 and 5.          |
|                                                                                |
|line 1 (written on row 8)                                                       |
|line 2 (written on row 9)                                                       |
|                                                                                |
|                                                                                |
|line 3 (written on row 10)                                                      |
|line 4 (written on row 11)                                                      |
|line 5 (written on row 12)                                                      |
|                                                                                |
|                                                                                |
|                                                                                |
|The empty rows should be rows 10 and 11, right below line 2.                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/il-inserts-blank-lines/README.md)

<sub>`ecma-48/edit/il-inserts-blank-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/il-inserts-blank-lines#by-count` ✅, `ecma-48/edit/il-inserts-blank-lines#no-parameter` ✅, `ecma-48/edit/il-inserts-blank-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dl-deletes-lines"></a>

## ✅ Deleting rows

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**What you should see:** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Deleting rows on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/99/990140ae13f78eb8dc6e59522c4036db0b12e533574b4f4f5f1e01d6300272a1.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Deleting rows                                                                   |
|                                                                                |
|Seven numbered lines were written on rows 8 to 14, then two rows were deleted   |
|at row 10. Lines 3 and 4 should be gone, and line 5 should now be on row 10.    |
|                                                                                |
|Correct result: lines 1, 2, 5, 6 and 7 on rows 8 to 12, then empty rows.        |
|                                                                                |
|line 1 (written on row 8)                                                       |
|line 2 (written on row 9)                                                       |
|line 5 (written on row 12)                                                      |
|line 6 (written on row 13)                                                      |
|line 7 (written on row 14)                                                      |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Line 5 should be right below line 2, and rows 13 and 14 should be empty.        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/dl-deletes-lines/README.md)

<sub>`ecma-48/edit/dl-deletes-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dl-deletes-lines#by-count` ✅, `ecma-48/edit/dl-deletes-lines#no-parameter` ✅, `ecma-48/edit/dl-deletes-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ✅ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Typing in insert mode on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/29/29ca98b7819253b8ef1b9d25d16edf24ee4e026386c6d3c7f9b4e34965ee769f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Typing in insert mode                                                           |
|                                                                                |
|The alphabet was written on the lower row below, then insert mode was           |
|switched on and the digits 123 were typed at its letter K.                      |
|                                                                                |
|                                                                                |
|Correct result:      ABCDEFGHIJ123KLMNOPQRSTUVWXYZ                              |
|Terminal's result:   ABCDEFGHIJ123KLMNOPQRSTUVWXYZ                              |
|                                                                                |
|The two lines above should match exactly.                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/irm-inserts-written-characters#insert` ✅, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ✅, `ecma-48/edit/irm-inserts-written-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/edit/irm-inserts-written-characters#insert`: Readback: screen grid
- Note from test `ecma-48/edit/irm-inserts-written-characters#reset-replaces`: Readback: screen grid
- Note from test `ecma-48/edit/irm-inserts-written-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

## ✅ Erasing from the cursor to the end of the screen

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Erasing from the cursor to the end of the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/07/07c0e2979c496ca312abae42cfeedb1bbc9deb302ca64b20f0c2ddecf79f1718.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Erasing from the cursor to the end of the screen                                |
|Rows 5 to 9 were filled with E, then everything from row 7, column 30 to the    |
|end of the screen was erased. (The cursor was first checked to be there.)       |
|                                                                                |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEE                                                   |
|                                                                                |
|                                                                                |
|                                                                                |
|Rows 5 and 6 should still be full of E, and row 7 should keep exactly 29 E.     |
|No E may remain after column 29 on row 7, or anywhere on rows 8 and 9.          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

<sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

## ✅ Erasing from the top of the screen to the cursor

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Erasing from the top of the screen to the cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0d/0d59f2e068d2f52c40b29a098c54e9a938b3714dbdf98122e28a6547593f46b1.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Erasing from the top of the screen to the cursor                                |
|Rows 5 to 9 were filled with E, then everything from the top of the screen to   |
|row 7, column 30 was erased. This text was written afterwards.                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                              EEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|                                                                                |
|Rows 5 and 6 should be empty, row 7 should start with 30 blanks and then E,     |
|and rows 8 and 9 should still be full of E.                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

<sub>`ecma-48/erase/ed-one-erases-from-start-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before` ✅, `ecma-48/erase/ed-one-erases-from-start-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-two-erases-whole-screen"></a>

## ✅ Clearing the whole screen

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Clearing the whole screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/91/91926ef5f3a7c13da2df078e1dc4a044a28caa4cd9ff1baf921b5a983f2ef1bd.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Clearing the whole screen                                                       |
|Rows 5 to 9 were filled with E, then the whole screen was erased with the       |
|cursor on row 7, column 30. This text was written afterwards.                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|No E should remain anywhere on the screen.                                      |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-two-erases-whole-screen/README.md)

<sub>`ecma-48/erase/ed-two-erases-whole-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-two-erases-whole-screen#erases-all` ✅, `ecma-48/erase/ed-two-erases-whole-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-zero-erases-to-end-of-line"></a>

## ✅ Erasing from the cursor to the end of the row

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Erasing from the cursor to the end of the row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/8e/8ee63b5ca7e2488164b0c65ed0ea594f7f48234d7c7b1fa8ebdf62ddd8c04291.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Erasing from the cursor to the end of the row                                   |
|Rows 5 to 9 were filled with E, then row 7 was erased from column 30 to its     |
|end. (The cursor was first checked to be there.)                                |
|                                                                                |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEE                                                   |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|                                                                                |
|Row 7 should keep exactly 29 E; every other row of E should be complete.        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

<sub>`ecma-48/erase/el-zero-erases-to-end-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-one-erases-from-start-of-line"></a>

## ✅ Erasing from the start of the row to the cursor

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Erasing from the start of the row to the cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/4f/4f2c482b380576458be73b77f700982afeeff5c2394480b3e0c94451745f3608.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Erasing from the start of the row to the cursor                                 |
|Rows 5 to 9 were filled with E, then row 7 was erased from its start up to      |
|column 30. (The cursor was first checked to be there.)                          |
|                                                                                |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|                              EEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|                                                                                |
|Row 7 should show 30 blanks, then E; every other row of E should be complete.   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-one-erases-from-start-of-line/README.md)

<sub>`ecma-48/erase/el-one-erases-from-start-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-one-erases-from-start-of-line#erases-before` ✅, `ecma-48/erase/el-one-erases-from-start-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-two-erases-whole-line"></a>

## ✅ Erasing the whole row

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Erasing the whole row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ac/ac0260d63cdafc50167ac91e428cc5f2ec6a27f327b63788340b31e472b4f10a.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Erasing the whole row                                                           |
|Rows 5 to 9 were filled with E, then row 7 was erased while the cursor was on   |
|its column 30. (The cursor was first checked to be there.)                      |
|                                                                                |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|                                                                                |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|                                                                                |
|Row 7 should be empty; every other row of E should be complete.                 |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-two-erases-whole-line/README.md)

<sub>`ecma-48/erase/el-two-erases-whole-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-two-erases-whole-line#erases-line` ✅, `ecma-48/erase/el-two-erases-whole-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ech-erases-characters-at-cursor"></a>

## ✅ Blanking out a few characters

A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it.

**What you should see:** Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left.

![Blanking out a few characters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/4d/4d14e64628cdc7fbfbeaeff5ffe599184b75b1374faaa86e330055efd6228216.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Blanking out a few characters                                                   |
|Rows 5 to 9 were filled with E, then ten characters were erased on row 7,       |
|starting at column 20. (The cursor was first checked to be there.)              |
|                                                                                |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEE          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE                    |
|                                                                                |
|Row 7 should show 19 E, a gap of 10 blanks, then 31 E that have not moved;      |
|every other row of E should be complete.                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ech-erases-characters-at-cursor/README.md)

<sub>`ecma-48/erase/ech-erases-characters-at-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ech-erases-characters-at-cursor#by-count` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/51/514949d6ac552f5829388ccea1aa8ca269d93ec965cf95d1be08667b85df94c6.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 37
+--------------------------------------------------------------------------------+
|Asking the terminal where the cursor is                                         |
|                                                                                |
|The cursor was moved into the gap of the brackets below (row 6, column 20)      |
|and the terminal was asked to report where it is.                               |
|                                                                                |
|                  [ ]  <- the cursor was moved into this gap                    |
|                                                                                |
|Correct answer:      ESC [ 6 ; 2 0 R   (row 6, column 20)                       |
|Terminal answered:   ESC [ 6 ; 2 0 R                                            |
|                                                                                |
|The two lines above should match exactly.                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-da-request-answered"></a>

## ✅ Asking the terminal what kind of device it is

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**What you should see:** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Asking the terminal what kind of device it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/8d/8db354523961a2057a425c94b2344218f0030ab300c22c772609d7be8a418fc2.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 5, column 41
+--------------------------------------------------------------------------------+
|Asking the terminal what kind of device it is                                   |
|                                                                                |
|The terminal was asked to identify itself.                                      |
|                                                                                |
|Terminal answered:   ESC [ ? 6 2 ; 2 2 c                                        |
|                                                                                |
|A correct answer is ESC [, maybe a mark such as ?, numbers separated by ;       |
|and a final c. A VT100 without options, for example, answers ESC [ ? 1 ; 0 c.   |
|                                                                                |
|No answer at all, or one that does not end in c, is a failure.                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/da-request-answered/README.md)

<sub>`ecma-48/reports/da-request-answered` · status verified · tests `ecma-48/reports/da-request-answered#no-parameter` ✅, `ecma-48/reports/da-request-answered#zero-parameter` ✅, `ecma-48/reports/da-request-answered#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/2e/2e07cc3bec2d395957050b001c47e05a279e3f9d4deb34ccc738739a3ea1720c.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 31
+--------------------------------------------------------------------------------+
|Asking the terminal whether it is working                                       |
|                                                                                |
|The terminal was asked to report its status.                                    |
|                                                                                |
|Usual ready answer:  ESC [ 0 n   (ready, no malfunction)                        |
|Terminal answered:   ESC [ 0 n                                                  |
|                                                                                |
|Replies with numbers 0 to 4 are valid status reports.                           |
|ESC [ 3 n would mean the terminal reports a malfunction.                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

## ✅ Going to the start of the next row in one step

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**What you should see:** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Going to the start of the next row in one step on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/c2/c2e75d2834ee95541a2a26f6a7ac674d93ad658c11e61bc0fb57840f573cbe90.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Going to the start of the next row in one step                                  |
|                                                                                |
|Two letters were written after next-line steps that start in column 40.         |
|                                                                                |
|                                       <- A starts here, one step               |
|A <- A should cover this dot                                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                       <- B starts here, two steps              |
|                                                                                |
|B <- B should cover this dot                                                    |
|                                                                                |
|                                                                                |
|Right after the first step the terminal was asked where the cursor is.          |
|Correct answer:      row 6, column 1                                            |
|Terminal answered:   row 6, column 1                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

<sub>`ecma-48/scroll/nel-moves-to-start-of-next-line` · status verified · tests `ecma-48/scroll/nel-moves-to-start-of-next-line#one-step` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#two-steps` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

## ✅ Stepping the cursor up one row

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**What you should see:** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Stepping the cursor up one row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ab/ab6c3478422f273e3e8a0a620c06cd6a38aa38638fe3f950c7a7d6b1108de51d.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Stepping the cursor up one row                                                  |
|                                                                                |
|Two letters were written after stepping the cursor up from a start point.       |
|                                                                                |
|Right after the first step the terminal was asked where the cursor is.          |
|Correct answer:      row 9, column 40                                           |
|Terminal answered:   row 9, column 40                                           |
|                                                                                |
|                                       A <- A should cover this dot             |
|                                       ^ A starts here, one step up             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|         B <- B should cover this dot                                           |
|                                                                                |
|                                                                                |
|         ^ B starts here, three steps up                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

<sub>`ecma-48/scroll/ri-moves-cursor-up-one-line` · status verified · tests `ecma-48/scroll/ri-moves-cursor-up-one-line#one-step` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#three-steps` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ✅ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/f1/f10bcbfff9657b1a281b882b9af798dd30c877ce1821fb9022e0ac2df0d89bbf.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Bold text                                                                       |
|                                                                                |
|The word between the brackets below was written with this style switched on;    |
|the words around it were written without it.                                    |
|                                                                                |
|         normal text [BOLD] normal text                                         |
|                                                                                |
|                                                                                |
|The bracketed word should look brighter or thicker than the rest of the row.    |
|If it looks just like the words around it, bold is not supported.               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ✅, `ecma-48/sgr/sgr-one-selects-bold#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ✅ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ed/ed178acadd50570189ea7bbe917fea38744de2b1769e4629b823ed6d4d563cf5.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Underlined text                                                                 |
|                                                                                |
|The word between the brackets below was written with this style switched on;    |
|the words around it were written without it.                                    |
|                                                                                |
|         normal text [UNDERLINED] normal text                                   |
|                                                                                |
|                                                                                |
|The bracketed word should have a line under it; the rest of the row should not. |
|If it has no line under it, underlining is not supported.                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ✅, `ecma-48/sgr/sgr-four-selects-underline#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ✅ Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Blinking text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/58/58e4c0740df1336cf399d5a4bb57aba56f922bb55bf31bd55b0e8a55f75c4ceb.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Blinking text                                                                   |
|                                                                                |
|The word between the brackets below was written with this style switched on;    |
|the words around it were written without it.                                    |
|                                                                                |
|         normal text [BLINKING] normal text                                     |
|                                                                                |
|                                                                                |
|The bracketed word should flash on and off; watch the animation.                |
|If it stays steady and looks like the rest, blinking is not supported.          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ✅, `ecma-48/sgr/sgr-five-selects-blink#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: Readback: setting report (DECRQSS); No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ✅ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/c1/c145e8b620faf27ade0c3a3176be9dfcafe26b300b121d22b122206bb2d2a577.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Reverse-video text                                                              |
|                                                                                |
|The word between the brackets below was written with this style switched on;    |
|the words around it were written without it.                                    |
|                                                                                |
|         normal text [REVERSED] normal text                                     |
|                                                                                |
|                                                                                |
|The bracketed word should be a solid block with the colours swapped.            |
|If it looks like the words around it, reverse video is not supported.           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ✅, `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: Readback: setting report (DECRQSS)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ✅ Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Switching all text styles off at once on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/14/1470cc38d65a61b5ffd13c529408a8d40ff9b4097c277fb53287086bfa0eae0f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Switching all text styles off at once                                           |
|                                                                                |
|Bold, underline, blink and reverse video were all switched on for the words in  |
|brackets, then all switched off with one code before the rest.                  |
|                                                                                |
|         [ALL STYLES ON] plain text after the reset                             |
|                                                                                |
|                                                                                |
|The bracketed words should flash; everything after them stays plain and steady. |
|If the text after the bracket is still highlighted, the reset failed.           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: Readback: setting report (DECRQSS); No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="ecma-48-sgr-sgr-cancel-codes-clear-one-rendition"></a>

## ✅ Switching one text style off

A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over.

**What you should see:** Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Switching one text style off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/13/13a1cdc46c4fcc1ca6298f44d833338aaa5dd09cd0a047d41108f47f62b7fce0.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Switching one text style off                                                    |
|                                                                                |
|Each row switched styles on for ALL ON, then one style off for the rest.        |
|                                                                                |
|Bold, underline, reverse; then not bold:         ALL ON NOT BOLD                |
|Bold, underline, reverse; then not underlined:   ALL ON NOT UNDERLINED          |
|Bold, underline, reverse; then not reversed:     ALL ON NOT REVERSED            |
|Blinking; then steady:                           BLINKING STEADY                |
|                                                                                |
|                                                                                |
|On each row the words after ALL ON (or BLINKING) should have lost exactly       |
|the style they name and kept the others.                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)

<sub>`ecma-48/sgr/sgr-cancel-codes-clear-one-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo`: Readback: setting report (DECRQSS); No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/5d/5d632959b931b8679b5bd2001a33a55457b983a4f13adb824449b90509efc4be.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Setting a tab stop                                                              |
|                                                                                |
|All tab stops were cleared, then stops were set at the columns marked v.        |
|On row 8, A, B and C were each written after one tab, starting at column 1.     |
|                                                                                |
|           v                 v                    v                             |
|                                                                                |
|           A                 B                    C                             |
|                                                                                |
|Each letter should cover the dot under its mark.                                |
|                                                                                |
|Right after the first tab the terminal was asked where the cursor is.           |
|Correct answer:      row 8, column 12                                           |
|Terminal answered:   row 8, column 12                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status verified · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

## ✅ Removing one tab stop

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/13/1380da1281f3af3fc9b8d68368f5ba7cde8797ffac9549cfa5bc759667fe7641.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Removing one tab stop                                                           |
|                                                                                |
|Tab stops were set at the columns marked v and x, then the x stop removed.      |
|On row 8, A and B were each written after one tab, starting at column 1.        |
|                                                                                |
|           v                 x                    v                             |
|                                                                                |
|           A                                      B                             |
|                                                                                |
|Each letter should cover a dot; nothing should land under the x.                |
|                                                                                |
|Right after the second tab the terminal was asked where the cursor is.          |
|Correct answer:      row 8, column 51                                           |
|Terminal answered:   row 8, column 51                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

<sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor` · status verified · tests `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#zero-parameter` ✅, `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-no-parameter-means-zero"></a>

## ❌ Removing one tab stop with the short form

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop with the short form on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/20/20a177e0e0b06e0b2cacfe7af32f575aa5d50ef514667682e3c61b27dde196de.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Removing one tab stop with the short form (no number)                           |
|                                                                                |
|Stops were set at the columns marked v and x; the x stop was then removed.      |
|On row 8, A and B were each written after one tab, starting at column 1.        |
|                                                                                |
|           v                 x                    v                             |
|                                                                                |
|           A                 B                    .                             |
|                                                                                |
|Each letter should cover a dot; nothing should land under the x.                |
|                                                                                |
|Right after the second tab the terminal was asked where the cursor is.          |
|Correct answer:      row 8, column 51                                           |
|Terminal answered:   row 8, column 30                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *no-parameter*: expected the terminal to report the cursor at row 5, column 50; it reported row 5, column 33
- Test *demo*: expected the terminal to report the cursor at row 8, column 51; it reported row 8, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

<sub>`ecma-48/tabs/tbc-no-parameter-means-zero` · status verified · tests `ecma-48/tabs/tbc-no-parameter-means-zero#no-parameter` ❌, `ecma-48/tabs/tbc-no-parameter-means-zero#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/df/df6771f8a964ebc79cec20684ddafa215b910fd1b45f501fc7ecda17c1715a8f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Removing all tab stops                                                          |
|                                                                                |
|Stops were set at the columns marked x, then all stops were removed and         |
|one new stop was set at the column marked v. A was written after one tab.       |
|                                                                                |
|           x                 x         v                                        |
|                                                                                |
|                                       A                                        |
|                                                                                |
|A should cover the dot under the v; nothing should land under an x.             |
|                                                                                |
|Right after the tab the terminal was asked where the cursor is.                 |
|Correct answer:      row 8, column 40                                           |
|Terminal answered:   row 8, column 40                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status verified · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/41/415d11c014e3e9f4bd4f9a261bd64a5e0131f318b32802fbe7796aeec1bf7a2f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 1
+--------------------------------------------------------------------------------+
|Switching the main character set                                                |
|                                                                                |
|Row 6 was written as ten q's after the line-drawing set was put into G0,        |
|then the word ascii after ASCII was put back into G0.                           |
|                                                                                |
|──────────ascii                                                                 |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/40/403ac25c624e50bbaf094c4387ef79076c58e54e2bc683fda6ac9d74d7148323.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Loading the second character set does not switch to it                          |
|                                                                                |
|The line-drawing set was loaded into G1. Row 6 was then written as q's          |
|without a shift; row 8 after the shift-out control.                             |
|                                                                                |
|qqqqqqqqqq   <- q's: G1 was loaded but not switched to                          |
|                                                                                |
|──────────   <- a line: after shift-out                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/98/98a32bc493e82a46ca95f637e3997ff8b5a75653392dfe1609a0b1ef12c62d25.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 1
+--------------------------------------------------------------------------------+
|Flipping between the two character sets                                         |
|                                                                                |
|G0 holds ordinary letters and G1 line drawing. Row 6 was written as q's after   |
|each shift-out and as the word text after each shift-in.                        |
|                                                                                |
|────text────text                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: screen grid
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/05/05828f26e32e61c62b02b32e949bb32ccb627ad24fa69906ad6bc7594849dfeb.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Switching sets does not forget what was loaded                                  |
|                                                                                |
|Line drawing was loaded into G1 once. Rows 6 to 8 were written as q's after     |
|a shift-out each, with shifts in between. Row 10 came after ASCII was loaded.   |
|                                                                                |
|────  row 6                                                                     |
|────  row 7                                                                     |
|────  row 8                                                                     |
|                                                                                |
|qqqq  row 10: ASCII loaded, so q's                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: screen grid
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ✅ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/98/98b828d875f3c5e26d3952517eaacd6ce8d1bbd2734a364e24e55fe7f520536e.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 64
+--------------------------------------------------------------------------------+
|Using character slot G2 until switching back                                    |
|                                                                                |
|G0 holds ordinary letters; G2 holds line drawing. Three q bytes follow.         |
|                                                                                |
|                                                                                |
|──q                                                                             |
|                                                                                |
|EXPECTED: two line segments, then one ordinary q letter                         |
|                                                                                |
|The trial is on row 6; this explanation is ordinary ASCII text.                 |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ✅, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ✅ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/56/5618e17c46d851ef41b70ef7a20fd83f3ca620f3063addf91878c5cde012ba16.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 64
+--------------------------------------------------------------------------------+
|Using character slot G2 for just one character                                  |
|                                                                                |
|G0 holds ordinary letters; G2 holds line drawing. Three q bytes follow.         |
|                                                                                |
|                                                                                |
|─qq                                                                             |
|                                                                                |
|EXPECTED: one line segment, then two ordinary q letters                         |
|                                                                                |
|The trial is on row 6; this explanation is ordinary ASCII text.                 |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ✅, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ✅ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/c9/c942c8bc21cdd525c74b2ad891dc9705a4eb738b8d7e64fdb3a912fe168e1d6b.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 64
+--------------------------------------------------------------------------------+
|Using character slot G3 until switching back                                    |
|                                                                                |
|G0 holds ordinary letters; G3 holds line drawing. Three q bytes follow.         |
|                                                                                |
|                                                                                |
|──q                                                                             |
|                                                                                |
|EXPECTED: two line segments, then one ordinary q letter                         |
|                                                                                |
|The trial is on row 6; this explanation is ordinary ASCII text.                 |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ✅, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ✅ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/94/9432c4f52f6b6e3fea0377d1bbd635b3da35ad85594625437b905ffe3819a539.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 64
+--------------------------------------------------------------------------------+
|Using character slot G3 for just one character                                  |
|                                                                                |
|G0 holds ordinary letters; G3 holds line drawing. Three q bytes follow.         |
|                                                                                |
|                                                                                |
|─qq                                                                             |
|                                                                                |
|EXPECTED: one line segment, then two ordinary q letters                         |
|                                                                                |
|The trial is on row 6; this explanation is ordinary ASCII text.                 |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ✅, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: Readback: screen grid
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-cursor-moves-stop-at-edges"></a>

## ❌ VT52 arrow commands move one step and stop at the edge

The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. At the edge of the screen the cursor simply stays put, so a program can push it against an edge without wrapping or scrolling.

**What you should see:** A plus sign marks the middle of a small cross; the letters U, D, R and L cover the dots directly above, below, right and left of it, each written after one VT52 move from the plus sign. The letter E covers the dot in the top-right corner of the screen: it was moved up and right three times each from row 2, column 78, more than there was room for. When the moves do nothing, the letters pile up on the plus sign; when they do not stop at the edge, E is missing from its corner.

![VT52 arrow commands move one step and stop at the edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/8e/8edf0c9d8055aa14a07dd2b0ad40d42896fb6797a256e552b771d0b8790a7b16.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 1
+--------------------------------------------------------------------------------+
|VT52 arrow commands move one step and stop at the edge                         .|
|                                                                                |
|U, D, R and L were each written after one VT52 move up, down, right or          |
|left from the + sign. E was moved up 3 and right 3 from row 2, column 78:       |
|it belongs on the dot in the top-right corner, where the moves must stop.       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                       .                                        |
|                                      .+.   <- the + is the starting point)GU)GD|
|)GR)G                                  .                                        |
|     L!mE                                                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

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

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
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

![The VT52 home command on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/1e/1ee17514205c3c2ab148f3399b8bca3a137c2cf468d84e9d4a6c8666d9da85a2.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 1
+--------------------------------------------------------------------------------+
|.  The VT52 home command                                                        |
|^ H belongs on this dot in the top-left corner.                                 |
|                                                                                |
|The cursor was put on row 20, column 60, the terminal switched to VT52          |
|commands, sent the home command, switched back and wrote H.                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                         H <- start             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *from-middle*: expected the terminal to report the cursor at row 1, column 1; it reported row 12, column 40
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 20, column 58

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-h-homes-cursor/README.md)

<sub>`dec-vt52/cursor/esc-h-homes-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-h-homes-cursor#from-middle` ❌, `dec-vt52/cursor/esc-h-homes-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#from-middle`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ❌ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/38/382270226bcb3524e8f7d44f35f0882dfd9263837fbd5695eb70d78f57c02e2b.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|The VT52 jump to a row and column                                               |
|                                                                                |
|Each letter was written after a VT52 jump straight to its dot.                  |
|                                                                                |
|                   .  <- A: row 5, column 20                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                       .  <- B: row 12, column 40               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                     .          |
|                                                C: row 18, column 70 ^$3A+GB1eC |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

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

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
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

![A VT52 jump past the edge keeps that coordinate on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/fb/fb401406796d729916975d79aec0b2e297f00e492312c5b0e010b0e1c7cc151a.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 1
+--------------------------------------------------------------------------------+
|A VT52 jump past the edge keeps that coordinate                                 |
|                                                                                |
|A: from row 6, a VT52 jump to row 25 (one past the bottom), column 30.          |
|B: from A, a VT52 jump to row 9, column 81 (one past the edge).                 |
|                                                                                |
|8=A(pB                       .  <- A belongs here: only the column changed      |
|                                                                                |
|                                                                                |
|                              .  <- B belongs here: only the row changed        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md)

<sub>`dec-vt52/cursor/esc-y-ignores-out-of-range-values` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-y-ignores-out-of-range-values#line-out-of-range` ⏸️, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#column-out-of-range` ⏸️, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-i-moves-cursor-up"></a>

## ❌ The VT52 reverse line feed moves up a row

The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping.

**What you should see:** The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot.

![The VT52 reverse line feed moves up a row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/79/79df93476f56544758e590efc907a4a4946a4695941b6a80cbab155cd87827b0.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 1
+--------------------------------------------------------------------------------+
|The VT52 reverse line feed moves up a row                                       |
|                                                                                |
|A was written after one VT52 reverse line feed from row 10, column 20.          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                   .  <- A belongs here                                         |
|                      <- start)3A                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *one-line*: expected the terminal to report the cursor at row 9, column 10; it reported row 1, column 3
- Test *demo*: expected the terminal to report the cursor at row 9, column 20; it reported row 10, column 33

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-i-moves-cursor-up/README.md)

<sub>`dec-vt52/cursor/esc-i-moves-cursor-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-i-moves-cursor-up#one-line` ❌, `dec-vt52/cursor/esc-i-moves-cursor-up#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#one-line`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-j-erases-to-end-of-screen"></a>

## ❌ The VT52 erase to the end of the screen

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

**What you should see:** Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

![The VT52 erase to the end of the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/03/0359ba20fed513478ec0fb123bde8470f6f49cfc99aa94dcbbda3b86fc02b0bd.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|The VT52 erase to the end of the screen                                         |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|The screen was full of x's. It was erased from row 9, column 40 to the end      |
|with the VT52 command; then A was written without moving the cursor.(GA         |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *cursor-stays*: expected the terminal to report the cursor at row 5, column 10; it reported row 1, column 3
- Test *erases*: expected row 5 to read “abcdefghi”; row 5 read “abcdefghijkl”; expected row 6 to read “”; row 6 read “gone$)”
- Test *demo*: expected the terminal to report the cursor at row 9, column 40; it reported row 4, column 71

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md)

<sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen` · status draft · tests `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays` ❌, `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases` ❌, `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-k-erases-to-end-of-line"></a>

## ❌ The VT52 erase to the end of the line

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

**What you should see:** Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

![The VT52 erase to the end of the line on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/dc/dc6af050ceec37517e343a2d594706b74600e339e88e1cb6c8351ffe6ed3f038.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|The VT52 erase to the end of the line                                           |
|                                                                                |
|Rows 5 to 7 were full of x's. Row 6 was erased from column 40 to its end        |
|with the VT52 command; then A was written without moving the cursor.            |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx%|
|GA                                                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *cursor-stays*: expected the terminal to report the cursor at row 5, column 10; it reported row 1, column 3
- Test *erases*: expected row 5 to read “abcdefghi”; row 5 read “abcdefghijkl”; expected row 6 to read “keep”; row 6 read “keep$)”
- Test *demo*: expected the terminal to report the cursor at row 6, column 40; it reported row 8, column 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/erase/esc-k-erases-to-end-of-line/README.md)

<sub>`dec-vt52/erase/esc-k-erases-to-end-of-line` · status draft · tests `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays` ❌, `dec-vt52/erase/esc-k-erases-to-end-of-line#erases` ❌, `dec-vt52/erase/esc-k-erases-to-end-of-line#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#erases`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-modes-esc-less-than-returns-to-ansi-mode"></a>

## ⏸️ Leaving VT52 mode

A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. Without it, a program that switched to VT52 commands could never get the normal commands back.

**What you should see:** The letter A covers the dot on row 6, column 11. The terminal was switched to VT52 commands, the cursor placed on row 6, column 10 with a VT52 jump, the terminal switched back with the VT52 "enter ANSI mode" command, and the cursor moved right one column with the normal command before A was written. When the switch back fails, the normal command shows up as stray characters and A is elsewhere.

![Leaving VT52 mode on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/55/55e6dc232089006907ea6338bd8a2f27af5eefa48e0229dd2208106befcfdc2b.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|Leaving VT52 mode                                                               |
|                                                                                |
|In VT52 mode the cursor was put on row 6, column 10; the terminal was then      |
|switched back to normal commands and moved right one column before A.           |
|                                                                                |
|          .  <- A belongs here%) A                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“The VT52 jump to a row and column”](#dec-vt52-cursor-esc-y-addresses-line-and-column), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md)

<sub>`dec-vt52/modes/esc-less-than-returns-to-ansi-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#ansi-cuf-works` ⏸️, `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-reports-esc-z-identifies-as-vt52"></a>

## ❌ Identifying VT52 compatibility mode

A program can ask whether a terminal is using the older VT52 commands. A VT100 in that compatibility mode answers with a fixed three-character code. A physical VT52 has a different identifier.

**What you should see:** The terminal was switched to VT52 commands and asked to identify itself. The line "Terminal answered:" shows ESC / Z, matching the correct compatibility-mode answer printed above it. "(no answer)" or a different code does not match the VT100's VT52-mode reply.

![Identifying VT52 compatibility mode on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/4d/4db4f2a43a22d0ff335c56b5130bc9ad8930b8ba51085fd42c9f96bf701444a0.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 1
+--------------------------------------------------------------------------------+
|Identifying VT52 compatibility mode                                             |
|                                                                                |
|The terminal was switched to VT52 commands and asked to identify itself.        |
|                                                                                |
|Correct answer:      ESC / Z                                                    |
|Terminal answered:   ESC [ ? 6 2 ; 2 2 c                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *answered*: expected an answer like `ESC / Z`; it answered `ESC [ ? 6 2 ; 2 2 c`
- Test *demo*: expected an answer like `ESC / Z`; it answered `ESC [ ? 6 2 ; 2 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/reports/esc-z-identifies-as-vt52/README.md)

<sub>`dec-vt52/reports/esc-z-identifies-as-vt52` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/reports/esc-z-identifies-as-vt52#answered` ❌, `dec-vt52/reports/esc-z-identifies-as-vt52#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#answered`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-scroll-esc-i-at-top-scrolls-down"></a>

## ❌ The VT52 reverse line feed scrolls back at the top

On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. Programs use it to scroll back through text.

**What you should see:** The top row is empty except for an S written there after the scroll, and the line "was on row 1" now sits on row 2, "was on row 2" on row 3. When the command does not scroll, the title and those lines stay where they were and S overwrites the title's first letter.

![The VT52 reverse line feed scrolls back at the top on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ee/ee27696c3caed5fddd14163a3acc7ddc5d1dde944d6a910d97d381358be9f7af.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|was on row 1: The VT52 reverse line feed scrolls back at the top                |
|was on row 2: a VT52 reverse line feed was sent on the top row, so              |
|was on row 3: every line should now be one row lower, and S was                 |
|was on row 4: written on the new empty top row.S                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *scrolls*: expected the terminal to report the cursor at row 1, column 1; it reported row 2, column 5
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 4, column 48

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md)

<sub>`dec-vt52/scroll/esc-i-at-top-scrolls-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls` ❌, `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls`: reprobed after DECSCL: level 2
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ✅ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/75/75276deed886294073a6ee7879423a9d8256bb6864769a9caf0258af43a2db74.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 1
+--------------------------------------------------------------------------------+
|Drawing boxes with the line-drawing characters                                  |
|                                                                                |
|The frame below was drawn with letters while the line-drawing set was on.       |
|                                                                                |
|         ┌───────────────────┬───────────────────┐                              |
|         │                   │                   │                              |
|         ├───────────────────┼───────────────────┤                              |
|         │                   │                   │                              |
|         └───────────────────┴───────────────────┘                              |
|                                                                                |
|Each letter followed by the piece it stands for in the line-drawing set:        |
|j ┘  k ┐  l ┌  m └  n ┼  q ─  t ├  u ┤  v ┴  w ┬  x │                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ✅, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ✅, `dec-vt100/charset/special-graphics-draws-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: Readback: screen grid
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ✅ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![The British character set shows a pound sign for # on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/00/00a5007e0bbfb42d0faea3d9d9f2c8022f2c8f04ca2adf3c5767a2af684e949f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 1
+--------------------------------------------------------------------------------+
|The British character set shows a pound sign for #                              |
|                                                                                |
|The next line was written with the British (United Kingdom) set selected,       |
|using # for the pound sign. It should read: (pound sign)1ABC                    |
|                                                                                |
|£1ABC                                                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status verified-provisional · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ✅, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: Readback: screen grid
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/6a/6a16739a0a0755dc1795eaf61cb60b8cffd3a7f863226b70000f3820646c61e8.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 24, column 80
+--------------------------------------------------------------------------------+
|Jumping past the edge of the screen stops at the edge                          R|
|                                                                                |
|Each letter was placed by a jump to row or column 999, far past the edge:       |
|  R  row 1, column 999   -> should be in the top-right corner                   |
|  B  row 999, column 1   -> should be in the bottom-left corner                 |
|  C  row 999, column 999 -> should be in the bottom-right corner                |
|                                                                                |
|The screen must not scroll: the title stays on the top row.                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|B                                                                              C|
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-zero-parameter-means-one"></a>

## ✅ A zero row or column in a cursor jump means 1

DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this.

**What you should see:** On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![A zero row or column in a cursor jump means 1 on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/fd/fdc2ce4f6521d0e6ef05a53c3da338cee043a83e3793367f31168bc2da4d7e5c.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|A    B   <- an A should cover the first dot and a B the second                  |
|                                                                                |
|A zero row or column in a cursor jump means 1                                   |
|                                                                                |
|A: a jump to row 0, column 0  -> row 1, column 1                                |
|B: a jump to row 0, column 6  -> row 1, column 6                                |
|C: a jump to row 10, column 0 -> row 10, column 1                               |
|                                                                                |
|                                                                                |
|C  <- C should cover this dot                                                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Letters that land here missed their jump:                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-zero-parameter-means-one/README.md)

<sub>`dec-vt100/cursor/cup-zero-parameter-means-one` · status verified · tests `dec-vt100/cursor/cup-zero-parameter-means-one#both-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#line-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#column-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/bd/bd928eb4117b60224c01895224299cd843d923f969ba1a99964490366b588b0e.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 1
+--------------------------------------------------------------------------------+
|Cursor jumps inside a scrolling region (origin mode)                            |
|Rows 5 to 10, between the bars, are the scrolling region; origin mode is on.    |
|                                                                                |
|======================= scrolling region: rows 5 to 10 =======================  |
|                                                                                |
|                                                                                |
|   A   <- A belongs on this dot: row 3 of the region, column 4                  |
|                                                                                |
|                                                                                |
|B      <- B belongs here: row 99 stops on the region's last row                 |
|======================= end of the scrolling region ==========================  |
|                                                                                |
|If origin mode is ignored, A lands on row 3 and B on the bottom row.            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuu-stops-at-top-margin"></a>

## ✅ Moving the cursor up stops at the top of the scrolling region

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Moving the cursor up stops at the top of the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/bd/bd80d3c0e344b5eaab02608428646b7218a5098f5b0a4081312d9c1d6f0406e9.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 18, column 1
+--------------------------------------------------------------------------------+
|Moving the cursor up stops at the region's top                       B          |
|B belongs on the dot at the end of the top row:                                 |
|it was moved up 20 rows from row 5, above the scrolling region.                 |
|                                                                                |
|Rows 8 to 14, between the bars, are the scrolling region.                       |
|                                                                                |
|==================== scrolling region: rows 8 to 14 ====================        |
|         A   <- A belongs here: it was moved up 20 rows from row 12             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|==================== end of the scrolling region =======================        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

<sub>`dec-vt100/cursor/cuu-stops-at-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuu-stops-at-top-margin#inside-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#screen-top` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#above-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

## ✅ Moving the cursor down stops at the bottom of the scrolling region

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Moving the cursor down stops at the bottom of the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/8e/8e70b9616578dbdebcf1b04c03239fc9b9e16d7f1dab8f26abf96cb7cab78a5b.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 20, column 1
+--------------------------------------------------------------------------------+
|Moving the cursor down stops at the region's bottom                             |
|                                                                                |
|Rows 8 to 14, between the bars, are the scrolling region. Each letter           |
|was moved down 20 rows from above the dot where it belongs.                     |
|                                                                                |
|                                                                                |
|==================== scrolling region: rows 8 to 14 ====================        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|         A   <- A belongs here: it was moved down 20 rows from row 9            |
|==================== end of the scrolling region =======================        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|         B   <- B belongs here: it started on row 18, below the region          |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

<sub>`dec-vt100/cursor/cud-stops-at-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cud-stops-at-bottom-margin#inside-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#screen-bottom` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#below-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuf-stops-at-right-margin"></a>

## ✅ Moving the cursor right stops at the right edge

When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. Programs use this to reach the right edge without knowing how wide the screen is.

**What you should see:** The letters A and B sit in the last column of rows 5 and 7, at the far right, each at the end of the arrow that points to its place. A was moved right 200 columns from the start of its row, B 40 columns from column 60. When the cursor wraps instead of stopping, the letters land at the start of rows 6 and 8, under the arrows.

![Moving the cursor right stops at the right edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/3e/3e96c4d6d3b3076d089f7c879c05bdcd3d372b62d7b542ffbe732124fad6f996.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Moving the cursor right stops at the right edge                                 |
|                                                                                |
|A and B were moved far to the right. Each should stop in the last column.       |
|                                                                                |
|A: moved right 200 columns from column 1. A belongs at the far right ->        A|
|  (A letter at the start of the next row means the cursor wrapped.)             |
|B: moved right 40 columns from column 60. B belongs at the far right ->        B|
|  (A letter at the start of the next row means the cursor wrapped.)             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cuf-stops-at-right-margin/README.md)

<sub>`dec-vt100/cursor/cuf-stops-at-right-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuf-stops-at-right-margin#from-start-of-line` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#near-the-edge` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cub-stops-at-left-margin"></a>

## ✅ Moving the cursor left stops at the left edge

When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. Programs rely on this to return to the start of a line without counting.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was moved left 99 columns from column 40, B 3 columns from column 2. When the cursor wraps back instead of stopping, a letter lands at the end of the row above and its dot stays visible.

![Moving the cursor left stops at the left edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/5a/5a155e678a12bd9710485447c0a536134b114cb448fd37ff31c94ffd05ca4fab.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Moving the cursor left stops at the left edge                                   |
|                                                                                |
|A and B were moved far to the left. Each should stop in the first column.       |
|                                                                                |
|A  <- A belongs on this dot: it was moved left 99 columns from column 40        |
|                                                                                |
|B  <- B belongs on this dot: it was moved left 3 columns from column 2          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cub-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/cub-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cub-stops-at-left-margin#far-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#just-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-treat-zero-as-one"></a>

## ✅ A cursor move of zero steps moves one step

DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. Software written for DEC terminals sometimes sends 0, and on a terminal that reads it literally the cursor would not move at all.

**What you should see:** A plus sign marks the middle of a small cross on row 10. The letters U, D, R and L cover the dots directly above, below, right and left of it: each was written after moving the cursor 0 steps from the plus sign. When 0 means no movement, the letters all land on the plus sign itself (only the last, L, stays visible there) and the four dots remain.

![A cursor move of zero steps moves one step on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/69/69de3dc06d7678ed2b6f418053721fa26a7015862ab210894e493432e97b2384.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 1
+--------------------------------------------------------------------------------+
|A cursor move of zero steps moves one step                                      |
|                                                                                |
|Each letter was written after a move of 0 steps away from the + sign:           |
|U after a move up, D down, R right and L left.                                  |
|Each letter should cover the dot on that side of the +.                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                       U                                        |
|                                      L+R   <- the + is the starting point      |
|                                       D                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md)

<sub>`dec-vt100/cursor/cursor-moves-treat-zero-as-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuu-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cud-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuf-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cub-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-never-scroll"></a>

## ✅ Moving the cursor never scrolls the screen

Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. Only line feeds and the index commands scroll; full-screen programs depend on this to move around without disturbing what is drawn.

**What you should see:** The title stays on the top row and the line "bottom row: this text must stay on row 24" stays on the bottom row, with the letters T and B covering the dots that mark where the cursor ended after moving 5 rows up from the top and 5 rows down from the bottom. When cursor movement scrolls, the title or the bottom line moves off its row and a blank row appears.

![Moving the cursor never scrolls the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/c3/c3e3589fe707c4b15898dac3866af6385c9d1567d624293ee7ab572876fa1cc6.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Moving the cursor never scrolls the screen                 T  <- T here         |
|                                                                                |
|T was written after moving up 5 rows from the top row, and B after              |
|moving down 5 rows from the bottom row. Neither move may scroll.                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|bottom row: this text must stay on row 24                  B  <- B here         |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-never-scroll/README.md)

<sub>`dec-vt100/cursor/cursor-moves-never-scroll` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-bs-stops-at-left-margin"></a>

## ✅ Backspace in the first column stays put

Backspace moves the cursor one place to the left. In the first column there is nowhere to go, so a DEC terminal leaves the cursor where it is instead of jumping to the end of the line above; programs that send extra backspaces to be sure they reached the start of a line depend on it.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was written after five backspaces from column 3, B after three backspaces from column 1. When backspace wraps to the line above, a letter turns up at the end of the row above its dot and the dot stays visible.

![Backspace in the first column stays put on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0a/0a9126de77ee46611160eab7855e91c8a28d67136602a40644d4492c41f50efc.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Backspace in the first column stays put                                         |
|                                                                                |
|Each letter was written after more backspaces than there was room for.          |
|                                                                                |
|A  <- A belongs on this dot: five backspaces from column 3                      |
|                                                                                |
|B  <- B belongs on this dot: three backspaces from column 1                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/bs-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/bs-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/bs-stops-at-left-margin#at-column-one` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#several-past-the-edge` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-vt-and-ff-act-as-line-feed"></a>

## ✅ Vertical tab and form feed act as a line feed

Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. A DEC terminal simply moves the cursor down one row for each of them, as for an ordinary line feed, so text meant for a printer still comes out readable on the screen.

**What you should see:** The letters V and F cover the dots on rows 6 and 9, column 20: each was written after one vertical tab or form feed sent from the row above, column 20. The legend stays on screen. When form feed clears the screen, everything above F disappears; when either control jumps elsewhere, its letter lands on another row and its dot stays visible.

![Vertical tab and form feed act as a line feed on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/94/9450571e93bae80f9b23e061b19eebbe6247608c1c496bfced86253208bc9f30.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Vertical tab and form feed act as a line feed                                   |
|                                                                                |
|V was written after a vertical tab from row 5, column 20, and F after a         |
|form feed from row 8, column 20. Each should cover the dot below its start.     |
|                                                                                |
|                   V   <- V belongs here                                        |
|                                                                                |
|                                                                                |
|                   F   <- F belongs here                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md)

<sub>`dec-vt100/cursor/vt-and-ff-act-as-line-feed` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/vt-and-ff-act-as-line-feed#vt` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-cursor-position"></a>

## ✅ Saving and restoring the cursor position

A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly.

**What you should see:** The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write "far away". When restoring fails, A appears right after "far away" in the bottom-right corner, or at the top-left corner, and the dot stays visible.

![Saving and restoring the cursor position on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/64/644339b5df0a6190fa2b8abed4dcaa580bfb329489b8c120e152cbd7e6da76cc.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Saving and restoring the cursor position                                        |
|                                                                                |
|The cursor was saved on the dot below, moved to the bottom-right corner to      |
|write "far away", then restored. A was written after restoring it.              |
|                                                                                |
|                                                                                |
|                                                                                |
|                             A   <- A belongs on this dot (row 8, column 30)    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                               far away         |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-cursor-position/README.md)

<sub>`dec-vt100/cursor/decsc-saves-cursor-position` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-cursor-position#restores-position` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#after-writing` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ✅ Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Saving and restoring the text style on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/b6/b6ff62cf8dbdf3420239b3debdc707527e84462ef4f4b4963a4520c6f2100820.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Saving and restoring the text style                                             |
|                                                                                |
|Each word was written right after restoring a saved cursor; the style was       |
|changed in between, so only the restore can bring the saved style back.         |
|                                                                                |
|saved with reverse video on  ->  REVERSE                                        |
|                                                                                |
|saved with no style          ->  normal                                         |
|                                                                                |
|saved with blinking on       ->  BLINKING                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink`: Readback: screen grid attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse`: Readback: screen grid attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain`: Readback: screen grid attributes
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#demo`: No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ✅ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0e/0ec27817da4fa9f75f4ee0b0c5f765e0a15d98564cf8085add0b24d38c25b425.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Saving and restoring the character set                                          |
|                                                                                |
|Each group was written as four q's right after restoring a saved cursor;        |
|the set was changed in between, so only the restore can bring it back.          |
|                                                                                |
|saved with line drawing: a line ->  ────                                        |
|                                                                                |
|saved with plain letters: qqqq   -> qqqq                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ✅, `dec-vt100/cursor/decsc-saves-character-set#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: Readback: screen grid
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ✅ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

![Saving and restoring origin mode on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/cf/cf377194f6ac2162a2594477f30c9674a24978f8ddd757aef28a7e49c8696c67.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 18, column 1
+--------------------------------------------------------------------------------+
|Saving and restoring origin mode                                                |
|Rows 5 to 10, between the bars, are the scrolling region.                       |
|                                                                                |
|======================= scrolling region: rows 5 to 10 =======================  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|A  <- A belongs here: row 99 stops on the region's last row                     |
|======================= end of the scrolling region ==========================  |
|                                                                                |
|The cursor was saved with origin mode on; origin mode was then switched         |
|off, the cursor restored, and A written after a jump to row 99, column 1.       |
|If origin mode is not restored, A lands on the bottom row instead.              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-leaves-cursor-in-place"></a>

## ✅ Erasing part of the screen leaves the cursor where it is

A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. The cursor does not move, so the program can carry on writing at the same place.

**What you should see:** The rows above row 8 and the start of row 8 were erased, then the letter B was written: it sits right after the arrow on row 8. Rows 9 to 15 still show their x's. Everything after row 16, column 40 was erased, then A was written: it sits right after the arrow on row 16. When an erase moves the cursor, B or A appears somewhere else, often in a corner.

![Erasing part of the screen leaves the cursor where it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/15/153d9eb73a6c8fac5450361a917d32eca6c707b4c21e957bffb11f3319f66707.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 20, column 1
+--------------------------------------------------------------------------------+
|Erasing part of the screen leaves the cursor where it is                        |
|                                                                                |
|Everything up to row 8, column 40 was erased, then B was written.               |
|Everything from row 16, column 40 on was erased, then A was written.            |
|Rows 9 to 15 were not erased and still show their x's.                          |
|                                                                                |
|                                                                                |
|B should follow this arrow ----------->Bxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|A should follow this arrow ----------->A                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-leaves-cursor-in-place#ed-default` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-zero` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-one` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-two-leaves-cursor-in-place"></a>

## ✅ Clearing the whole screen does not move the cursor

Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. Some other terminals (the IBM PC's ANSI.SYS, for one) do move it home, so a program that relies on either behaviour can draw in the wrong place.

**What you should see:** The screen was full of x's and was cleared while the cursor was on row 12, column 40; then the letter A was written. A sits right after the arrow on row 12. When clearing moves the cursor home, A appears in the top-left corner (overwriting the title's first letter) and nothing follows the arrow.

![Clearing the whole screen does not move the cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/a5/a533b4d3892a99f62601c151b0504e1ac73e4fb904dabe5f6a22312fea8a2a8f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 16, column 1
+--------------------------------------------------------------------------------+
|  Clearing the whole screen does not move the cursor                            |
|                                                                                |
|The screen was full of x's. It was cleared while the cursor was on row 12,      |
|column 40, and then A was written without moving the cursor.                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|A should follow this arrow ----------->A                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-two-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-two-leaves-cursor-in-place#mid-screen` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#last-line` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-el-leaves-cursor-in-place"></a>

## ✅ Erasing part of a line leaves the cursor where it is

A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. The cursor stays where it was, so the program can write straight away.

**What you should see:** Rows 6, 8 and 10 were full of x's. On row 6 everything from column 40 on was erased, on row 8 everything up to column 40, and row 10 completely, each time with the cursor on column 40; then A, B and C were written. A follows the remaining x's on row 6; B and C sit right after their arrows on rows 8 and 10. When an erase moves the cursor, the letter appears at the start or end of its row instead.

![Erasing part of a line leaves the cursor where it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/a8/a8b734588d3386eeaae9c10f25f6c4bd5c819f3798a2435479c170fd05c94036.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 1
+--------------------------------------------------------------------------------+
|Erasing part of a line leaves the cursor where it is                            |
|                                                                                |
|Rows 6, 8 and 10 were full of x's. With the cursor on column 40, row 6          |
|was erased to its end, row 8 from its start, and row 10 completely.             |
|                                                                                |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxA                                        |
|                                                                                |
|B should follow this arrow ----------->Bxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|                                                                                |
|C should follow this arrow ----------->C                                        |
|                                                                                |
|On row 6, A should be the first letter after the x's.                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/el-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/el-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/el-leaves-cursor-in-place#el-zero` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-one` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-two` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

## ✅ Arrow keys switch their reports

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Arrow keys switch their reports on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/4b/4b73297870060b048b5189cdd5a8d94f15354fbc23bf49dd72e9f0e742f73cf4.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 56
+--------------------------------------------------------------------------------+
|Arrow keys switch their reports                                                 |
|                                                                                |
|Gesture: Up, Down, Right, Left; normal                                          |
|Expected escaped bytes: ESC [ A + ESC [ B + ESC [ C + ESC [ D                   |
|Observed escaped bytes: ESC [ A + ESC [ B + ESC [ C + ESC [ D                   |
|                                                                                |
|Gesture: Up, Down, Right, Left; application                                     |
|Expected escaped bytes: ESC O A ESC O B ESC O C ESC O D                         |
|Observed escaped bytes: ESC O A ESC O B ESC O C ESC O D                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

<sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding` · status draft · tests `dec-vt100/keyboard/decckm-selects-cursor-encoding#scored` ✅, `dec-vt100/keyboard/decckm-selects-cursor-encoding#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpam-selects-application-keypad"></a>

## ❌ The keypad can send application reports

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. They send short escape reports instead of a number and carriage return.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad can send application reports on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/99/999259d543a9cdb792020507c93ac64f45f6420a1fcb694ba68d0b7170c0cf66.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 62
+--------------------------------------------------------------------------------+
|The keypad can send application reports                                         |
|                                                                                |
|Gesture: KP-1                                                                   |
|Expected escaped bytes: ESC O q                                                 |
|Observed escaped bytes: 1 (fail)                                                |
|                                                                                |
|Gesture: KP-ENTER                                                               |
|Expected escaped bytes: ESC O M                                                 |
|Observed escaped bytes: (not checked: an earlier step failed)                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *scored*: expected the terminal to send `ESC O q`; it sent `1`
- Test *demo*: expected the terminal to send `ESC O q`; it sent `1`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/keyboard/deckpam-selects-application-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpam-selects-application-keypad` · status draft · tests `dec-vt100/keyboard/deckpam-selects-application-keypad#scored` ❌, `dec-vt100/keyboard/deckpam-selects-application-keypad#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#scored`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `1 (fail) [hex: 31] (gui)`
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#demo`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `1 (fail) [hex: 31] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpnm-restores-numeric-keypad"></a>

## ✅ The keypad returns to numbers

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad returns to numbers on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/e9/e9f72bf9ed8c7d078c45088acb03b83a055c48157a3476d48b434e65bcc556a5.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 29
+--------------------------------------------------------------------------------+
|The keypad returns to numbers                                                   |
|                                                                                |
|Gesture: KP-1                                                                   |
|Expected escaped bytes: 1                                                       |
|Observed escaped bytes: 1                                                       |
|                                                                                |
|Gesture: KP-ENTER                                                               |
|Expected escaped bytes: 0x0D                                                    |
|Observed escaped bytes: 0x0D                                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpnm-restores-numeric-keypad` · status draft · tests `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored` ✅, `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/78/78308eac4a71df30e451a583e6c4cbb528e0690ce60f72aa9692e98b7997db57.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|Double-width lines hold half as many characters                                 |
|                                                                                |
|Row 5 was made double-width. On each of rows 5 and 7, Z was written after a     |
|jump to column 999, so it marks the last position of its line.                  |
|WIDE LETTERS                                                                   Z|
|                                                                                |
|ordinary line                                                                  Z|
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 60
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

One behaviour on this card relies on this one and was not scored: [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdhl-halves-line-width"></a>

## ❌ Double-height lines hold half as many characters

A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. Each of those rows holds only half as many characters as an ordinary line.

**What you should see:** Rows 5 and 6 together show "BIG" in double-height letters (the top halves on row 5, the bottom halves on row 6), each row ending in half of a big Z at the right edge of the screen. When double height is not supported, "BIG" appears twice in ordinary letters and each Z sits in column 40, the middle of the screen.

![Double-height lines hold half as many characters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0c/0caf1948eb5ae5ebdabe30974551b8342eb8c2a5e4e7bff826e62e3e7c423717.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Double-height lines hold half as many characters                                |
|                                                                                |
|Rows 5 and 6 are the top and bottom halves of one double-height line.           |
|                                                                                |
|BIG                                                                            Z|
|BIG                                                                            Z|
|                                                                                |
|                                                                                |
|Z was written after a jump to column 999 on each half; it belongs at the        |
|right edge of the screen, the last position of a double-width line.             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *top-half*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *bottom-half*: expected the terminal to report the cursor at row 6, column 40; it reported row 6, column 80
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdhl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdhl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdhl-halves-line-width#top-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#bottom-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-erase-restores-single-width"></a>

## ⏸️ Clearing the screen makes wide lines normal again

When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. A program that clears the screen therefore starts with ordinary lines everywhere and does not inherit a heading's double width.

**What you should see:** Row 5 was a double-width line before the screen was cleared. After the clear, "ordinary again" on row 5 is in normal-width letters and a Z, written after a jump to column 999 on that row, is at the far right of the screen. When the line stays double-width, the text is wide and Z sits where column 40 ends.

![Clearing the screen makes wide lines normal again on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/c9/c99385c82a6a14b1a4f834c6cfdadc72983bc8b9e3aef70b63e572a65f6c89bc.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 1
+--------------------------------------------------------------------------------+
|Clearing the screen makes wide lines normal again                               |
|                                                                                |
|Row 5 was double-width before the screen was cleared. Z was written after       |
|a jump to column 999 on row 5; it belongs at the far right.                     |
|ordinary again                                                                 Z|
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“Double-width lines hold half as many characters”](#dec-vt100-lines-decdwl-halves-line-width), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/erase-restores-single-width/README.md)

<sub>`dec-vt100/lines/erase-restores-single-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/erase-restores-single-width#ed-two` ⏸️, `dec-vt100/lines/erase-restores-single-width#ed-zero-from-above` ⏸️, `dec-vt100/lines/erase-restores-single-width#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ❌ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0e/0e617a30f23f65341e1b52d5179d6e3f162c235fe4e7e234bb40ffe7dde4ac24.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|Switching between 80 and 132 columns                                            |
|                                                                                |
|The terminal was switched to 132 columns. The ruler below runs to column 132,   |
|and Z was written after a jump to column 999, which stops in the last column.   |
|12345678901234567890123456789012345678901234567890123456789012345678901234567890|
|1234567890123456789012345678901234567890123456789012                            |
|...............................................................................Z|
|...................................................                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *set-gives-132*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 7, column 132; it reported row 7, column 80

One behaviour on this card relies on this one and was not scored: [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ❌, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

## ⏸️ Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**What you should see:** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

![Switching the line width clears the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/72/72523d0be5592d8ca8290788b36c9b0f4e461fcf7564aa1ba5f92928699d7e6b.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|Switching the line width clears the screenxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|Before the switch to 132 columns the screen was full of x's, rows 5 to 10xxxxxx |
|were a scrolling region and the cursor was on row 12. H was written rightxxxxxx |
|after the switch: it belongs in the top-left corner. B was written afterxxxxxxx |
|moving up 99 rows from row 7: it belongs on the top row. No x may remain.xxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxHxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“Switching between 80 and 132 columns”](#dec-vt100-modes-deccolm-selects-column-count), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ⏸️, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ⏸️, `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ⏸️, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-lnm-applies-to-vt-and-ff"></a>

## ✅ New-line mode also applies to vertical tab and form feed

On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. The terminal treats vertical tab and form feed as line feeds, so in this mode they too go to the start of the next line.

**What you should see:** The letters V and F cover the dots at the start of rows 6 and 9: each was written after one vertical tab or form feed sent from column 30 of the row above, with new-line mode on. When new-line mode does not apply to them, the letters land in column 30 of those rows and the dots stay visible.

![New-line mode also applies to vertical tab and form feed on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0a/0a24a2b131d4a78d0f060d6cb727f993a6e90e1edb3a3d02b6721bf1ff8bdcb1.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|New-line mode also applies to vertical tab and form feed                        |
|                                                                                |
|With new-line mode on, V was written after a vertical tab from row 5,           |
|column 30, and F after a form feed from row 8, column 30.                       |
|                                                                                |
|V  <- V belongs here, at the start of the row                                   |
|                                                                                |
|                                                                                |
|F  <- F belongs here, at the start of the row                                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md)

<sub>`dec-vt100/modes/lnm-applies-to-vt-and-ff` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/lnm-applies-to-vt-and-ff#vt` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#ff` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decscnm-is-a-mode"></a>

## ✅ Switching the whole screen to dark-on-light

A DEC terminal can turn its whole screen to dark letters on a light background and back. Programs use it as a visual bell, flashing the screen instead of beeping. This checks that the terminal keeps track of the setting; how the screen actually looks is checked from the pictures.

**What you should see:** The whole screen is light with dark letters, and the text says so. When the screen stays dark with light letters, the setting was ignored.

![Switching the whole screen to dark-on-light on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d1/d1de2452e180968a4b84ea1e5e6bbb253d6470ccfbf6d4c9da9abddec24c90e9.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 1
+--------------------------------------------------------------------------------+
|Switching the whole screen to dark-on-light                                     |
|                                                                                |
|The terminal was asked for a light screen with dark letters (reverse screen).   |
|If this text is light on a dark background, the request was ignored.            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/decscnm-is-a-mode/README.md)

<sub>`dec-vt100/modes/decscnm-is-a-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/decscnm-is-a-mode#set` ✅, `dec-vt100/modes/decscnm-is-a-mode#reset` ✅, `dec-vt100/modes/decscnm-is-a-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decanm-reset-enters-vt52-mode"></a>

## ❌ Switching to the older VT52 command set

A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. After the switch, a VT52 command such as "cursor up" is obeyed; switching back restores the normal commands.

**What you should see:** The letter A covers the dot on row 8, column 20. It was written after the switch to VT52 commands, two VT52 "cursor up" commands from row 10, and the switch back. When the switch is ignored, the VT52 commands do nothing and A lands on row 10, under the dot; stray characters may also appear there.

![Switching to the older VT52 command set on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/30/30730c3827572e3bb9fb4136b793180bc889e3e753dc99c36bb376a4ac1500ea.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 1
+--------------------------------------------------------------------------------+
|Switching to the older VT52 command set                                         |
|                                                                                |
|The cursor was put on row 10, column 20. The terminal was switched to VT52      |
|commands, sent two VT52 cursor-up commands, switched back, and wrote A.         |
|                                                                                |
|                                                                                |
|                                                                                |
|                   .  <- A belongs here, two rows up                            |
|                                                                                |
|                   A  <- the cursor started here                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *esc-a-moves-up*: expected the terminal to report the cursor at row 8, column 10; it reported row 10, column 10
- Test *demo*: expected the terminal to report the cursor at row 8, column 20; it reported row 10, column 20

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/decanm-reset-enters-vt52-mode/README.md)

<sub>`dec-vt100/modes/decanm-reset-enters-vt52-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up` ❌, `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up`: reprobed after DECSCL: level 2
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decscnm-reverses-screen"></a>

## – Reversing the screen colours

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**What you should see:** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Reversing the screen colours on libghostty-vt, Ghostty's terminal library (no window) (test scored)](../media/ff/ffe79a8ea3af41f2119daa153636185a0600659e0d67938eea0950aeef223834.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test scored)</summary>

```
24 rows x 80 columns; cursor at row 6, column 15
+--------------------------------------------------------------------------------+
|Reversing the screen colours                                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|NORMAL COLOURS                                                                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

![Reversing the screen colours on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ff/ffe79a8ea3af41f2119daa153636185a0600659e0d67938eea0950aeef223834.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 15
+--------------------------------------------------------------------------------+
|Reversing the screen colours                                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|NORMAL COLOURS                                                                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: This library does not render the terminal display.
- Test *demo*: This library does not render the terminal display.

[Compare with the original](../../library/dec-vt100/rendering/decscnm-reverses-screen/README.md)

<sub>`dec-vt100/rendering/decscnm-reverses-screen` · status draft · tests `dec-vt100/rendering/decscnm-reverses-screen#scored` incomparable, `dec-vt100/rendering/decscnm-reverses-screen#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❔ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

![A line of wider letters on libghostty-vt, Ghostty's terminal library (no window) (test scored)](../media/67/67190d62e67df166319c252065972ac9113ed29a3f35539e6ffa1146360020df.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test scored)</summary>

```
24 rows x 80 columns; cursor at row 8, column 9
+--------------------------------------------------------------------------------+
|A line of wider letters                                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|ABCDEFGH                                                                        |
|                                                                                |
|ABCDEFGH                                                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

![A line of wider letters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/67/67190d62e67df166319c252065972ac9113ed29a3f35539e6ffa1146360020df.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 9
+--------------------------------------------------------------------------------+
|A line of wider letters                                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|ABCDEFGH                                                                        |
|                                                                                |
|ABCDEFGH                                                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: This library does not render the terminal display.
- Test *demo*: This library does not render the terminal display.
- Test *glyph*: This check measures letter sizes in a screenshot. The library provides cells without a rendered display.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#scored` incomparable, `dec-vt100/rendering/decdwl-doubles-glyph-width#demo` incomparable, `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: no route: :glyph-scaled needs controller screenshots, not a grid
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ❔ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

![Two rows make one tall line on libghostty-vt, Ghostty's terminal library (no window) (test scored)](../media/22/227e93946bf40a2cff65f2bc0cc4f1d0edaff87f956ca8a6c49b9031a0b0745d.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test scored)</summary>

```
24 rows x 80 columns; cursor at row 9, column 9
+--------------------------------------------------------------------------------+
|Two rows make one tall line                                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|ABCDEFGH                                                                        |
|                                                                                |
|ABCDEFGH                                                                        |
|ABCDEFGH                                                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

![Two rows make one tall line on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/22/227e93946bf40a2cff65f2bc0cc4f1d0edaff87f956ca8a6c49b9031a0b0745d.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 9
+--------------------------------------------------------------------------------+
|Two rows make one tall line                                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|ABCDEFGH                                                                        |
|                                                                                |
|ABCDEFGH                                                                        |
|ABCDEFGH                                                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: This library does not render the terminal display.
- Test *demo*: This library does not render the terminal display.
- Test *glyph*: This check measures letter sizes in a screenshot. The library provides cells without a rendered display.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#scored` incomparable, `dec-vt100/rendering/decdhl-draws-two-halves#demo` incomparable, `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: no route: :glyph-scaled needs controller screenshots, not a grid
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ❔ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

![A wide line drawn at normal width again on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/e3/e35d54a354c4370a487d1c2892f05f09bbcb687d8bde02fc699913f4c664506c.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 5, column 31
+--------------------------------------------------------------------------------+
|A wide line drawn at normal width again                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|BIG                          Z                                                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *glyph*: This check measures letter sizes in a screenshot. The library provides cells without a rendered display.
- Test *demo*: This library does not render the terminal display.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ❔, `dec-vt100/rendering/decswl-draws-single-width-again#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: no route: :glyph-scaled needs controller screenshots, not a grid
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ❔ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

![An erased wide line drawn at normal width again on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/c6/c6af9fc78b2d676458503965b664959da954b56d18bd427a78a4e2343d5bb801.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 5, column 31
+--------------------------------------------------------------------------------+
|An erased wide line drawn at normal width again                                 |
|                                                                                |
|                                                                                |
|                                                                                |
|BIG                          Z                                                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *ed-two*: This check measures letter sizes in a screenshot. The library provides cells without a rendered display.
- Test *ed-zero-from-above*: This check measures letter sizes in a screenshot. The library provides cells without a rendered display.
- Test *demo*: This library does not render the terminal display.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ❔, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ❔, `dec-vt100/rendering/erase-draws-single-width-again#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: no route: :glyph-scaled needs controller screenshots, not a grid
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: no route: :glyph-scaled needs controller screenshots, not a grid
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d1/d1619c75396206f25cbc64831bef730ea96a4a015738252c06f74220dac30f37.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 35
+--------------------------------------------------------------------------------+
|Cursor reports inside a scrolling region (origin mode)                          |
|Rows 5 to 10, between the bars, are the scrolling region; origin mode is on.    |
|                                                                                |
|======================= scrolling region: rows 5 to 10 =======================  |
|                                                                                |
|                                                                                |
|  [ ]  <- the cursor was moved into this gap: region row 3, column 4            |
|                                                                                |
|                                                                                |
|                                                                                |
|======================= end of the scrolling region ==========================  |
|                                                                                |
|Correct answer:      ESC [ 3 ; 4 R   (row 3 of the region, column 4)            |
|Terminal answered:   ESC [ 3 ; 4 R                                              |
|                                                                                |
|Counting from the top of the screen instead gives ESC [ 7 ; 4 R.                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT300-series terminal

Asked what kind of device it is, a VT320 answers 63, the code for a Level 3 (VT300-series) terminal, followed by numbers for its optional features. Programs use the first number to decide whether they can rely on the VT300 series' features, such as the reports that let them save and restore the terminal's settings.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" must start ESC \[ ? 6 3, like the correct answer above it; the numbers after 63 list optional features (for example 1 for 132 columns, 2 for a printer port) and may differ. A first number other than 63, such as 62 for a VT220-class terminal or 1 for a VT100, means the terminal is not identifying as a VT300-series terminal; "(no answer)" means it did not reply.

![Identifying as a VT300-series terminal on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/5f/5f7e26e143c0e4a7a423cac386d769e392fef45e9b394146ddecf55603a4f9fe.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 41
+--------------------------------------------------------------------------------+
|Identifying as a VT300-series terminal                                          |
|                                                                                |
|The terminal was asked what kind of device it is.                               |
|                                                                                |
|Correct answer:      ESC [ ? 6 3 ; ... c                                        |
|Terminal answered:   ESC [ ? 6 2 ; 2 2 c                                        |
|                                                                                |
|                                                                                |
|63 means a Level 3 (VT300-series) terminal; the numbers after it list           |
|optional features and may differ.                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 3 ; … c`; it answered `ESC [ ? 6 2 ; 2 2 c`
- Test *demo*: expected an answer like `ESC [ ? 6 3 ; … c`; it answered `ESC [ ? 6 2 ; 2 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt320)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt320 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-reply-timing"></a>

## ✅ How long a full reset keeps the terminal from answering

A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. This check measures that pause. It resets the terminal, asks for the cursor position on a fixed timetable, notes when the first answer comes back and counts every answer. It then waits for a quiet line before reading the screen state once. The same timetable without the reset is the comparison. This is a measurement for the test suite's own use, not a conformance check.

**What you should see:** The top rows explain the check: rows 5 to 10 were a scrolling region with origin mode on, then the terminal was fully reset and left alone for ten seconds before it was asked three times where its cursor was. Row 15 is empty: a line written there before the reset was erased by it. The bottom row starts with the letter A, written after a jump to row 99, and after a gap reads "&lt;- A belongs here". If an answer is missing or the jump does not reach the bottom row, the check stops before the picture is taken and reports why, including how long the terminal stayed silent.

![How long a full reset keeps the terminal from answering on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d2/d2577f613f0a0fde598a8555121fa82220b9ba9a72218ca2973d4ff4ec77f284.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|How long a full reset keeps the terminal from answering                         |
|                                                                                |
|Rows 5 to 10 were a scrolling region with origin mode on. Then the terminal     |
|was fully reset and left alone for ten seconds before it was asked three        |
|times where its cursor was. All three answers came back, so A was written       |
|after a jump to row 99: it belongs on the dot at the start of the bottom row.   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|A  <- A belongs here                                                            |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-reply-timing/README.md)

<sub>`dec-vt100/reset/ris-reply-timing` · status draft · tests `dec-vt100/reset/ris-reply-timing#immediate-control` ✅, `dec-vt100/reset/ris-reply-timing#immediate` ✅, `dec-vt100/reset/ris-reply-timing#delayed-control` ✅, `dec-vt100/reset/ris-reply-timing#delayed` ✅, `dec-vt100/reset/ris-reply-timing#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-resets-margins-and-origin-mode"></a>

## ✅ A full reset removes the scrolling region

The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. Settings the user chose in the terminal's setup screen (such as automatic wrapping and tab stops) come back from that setup, so they are not checked here.

**What you should see:** The screen was reset with a scrolling region (rows 5 to 10) and origin mode on; afterwards this explanation was drawn and the letter A written after a jump to row 99. A covers the dot at the start of the bottom row. When the region or origin mode survives the reset, A lands on row 10 or is mixed into the explanation, and the dot stays visible.

![A full reset removes the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/bd/bd9a9861ec7fa6c18ef17a3b0f72d10ab50a21fd6e1f9a7ed928360b6fa1d721.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|A full reset removes the scrolling region                                       |
|                                                                                |
|Before a full reset, rows 5 to 10 were a scrolling region and origin mode       |
|was on. After the reset, A was written after a jump to row 99: with the         |
|region and origin mode gone, it belongs on the dot on the bottom row.           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|A  <- A belongs here                                                            |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/ris-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-fills-screen-with-e"></a>

## ✅ The screen-alignment test pattern

DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. Terminal test suites use the same command to fill the screen quickly, so emulators are expected to support it.

**What you should see:** The whole screen is filled with the letter E, except for a box in the middle holding this explanation. A star sits in the top-left corner: it was written right after the pattern was drawn, so the cursor was at home. When the pattern is not supported, the screen is empty around the box; when the cursor stays where it was, the star is elsewhere.

![The screen-alignment test pattern on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/94/941d8d4667cea06b14acb7fec3f5cf352f60d58627694bd201588d78ce25bbf7.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 16, column 40
+--------------------------------------------------------------------------------+
|*EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEE+----------------------------------------------------------+EEEEEEEEEEE|
|EEEEEEEEE| The screen-alignment test pattern                          |EEEEEEEEE|
|EEEEEEEEE| The screen should be full of E's around this box, with a   |EEEEEEEEE|
|EEEEEEEEE| star in the top-left corner: it was written right after    |EEEEEEEEE|
|EEEEEEEEE| the pattern, so the cursor had gone home.                  |EEEEEEEEE|
|EEEEEEEEE+----------------------------------------------------------+EEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/decaln-fills-screen-with-e/README.md)

<sub>`dec-vt100/reset/decaln-fills-screen-with-e` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/decaln-fills-screen-with-e#homes` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#fills` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-resets-margins-and-origin-mode"></a>

## ✅ The test pattern also removes the scrolling region

Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. Test programs use the pattern as a quick way to start from a known screen, so the cursor rules afterwards must be the ordinary ones.

**What you should see:** The screen is full of E's except a box in the middle holding this explanation. The bottom-left corner shows the letter A instead of an E: before the pattern, rows 5 to 10 were a scrolling region with origin mode on, and A was written after a jump to row 99 once the pattern had been drawn. When the region or origin mode survives, A replaces an E at the start of row 10 instead and the bottom-left corner shows E.

![The test pattern also removes the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0e/0e160262049c0a715a12c44920675234641b0d1dc607f503ac4971a6011b14b3.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 16, column 40
+--------------------------------------------------------------------------------+
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEE+----------------------------------------------------------+EEEEEEEEEEE|
|EEEEEEEEE| The test pattern also removes the scrolling region         |EEEEEEEEE|
|EEEEEEEEE| Rows 5 to 10 were a scrolling region with origin mode on.  |EEEEEEEEE|
|EEEEEEEEE| After the pattern, A was written after a jump to row 99:   |EEEEEEEEE|
|EEEEEEEEE| it belongs in the bottom-left corner of the screen.        |EEEEEEEEE|
|EEEEEEEEE+----------------------------------------------------------+EEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
|AEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE|
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/decaln-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reset/decaln-resets-margins-and-origin-mode#origin-mode-reset` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#margins-removed` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/33/333d5ebd6f5ad36827ce8bee81b5d479458cd4b60cb73601df4eae8d35616188.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 16, column 1
+--------------------------------------------------------------------------------+
|H  Setting a scrolling region sends the cursor home                             |
|^ H belongs on this dot: the region was set from near the bottom                |
|                                                                                |
|======================= scrolling region: rows 5 to 10 =======================  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|======================= end of the scrolling region ==========================  |
|                                                                                |
|Before the region was set, the cursor was near the bottom-right corner.         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ✅ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Setting a scrolling region with origin mode on sends the cursor to the top of the region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/23/23688ee092876199f6ea3903e438bd1789a43c7652663debd34f8565eb695dc6.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 16, column 1
+--------------------------------------------------------------------------------+
|Setting a scrolling region with origin mode on                                  |
|                                                                                |
|                                                                                |
|======================= scrolling region: rows 5 to 10 =======================  |
|O  <- O belongs here: the region was set with origin mode on                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|======================= end of the scrolling region ==========================  |
|                                                                                |
|Before the region was set, the cursor was near the bottom-right corner.         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ✅, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

## ✅ A scrolling region must be at least two rows

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

![A scrolling region must be at least two rows on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ff/ffa5864b990709580831d015909ee113f75a07abe791d9d40335219e3e00683d.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 17, column 1
+--------------------------------------------------------------------------------+
|A scrolling region must be at least two rows                                    |
|                                                                                |
|                                                                                |
|======================= scrolling region: rows 5 to 10 =======================  |
|                                                                                |
|                                                                                |
|                   A   <- A belongs here: a one-row region was requested        |
|                                                                                |
|                                                                                |
|                   B   <- B belongs here: 20 rows down from A                   |
|======================= end of the scrolling region ==========================  |
|                                                                                |
|The request must be ignored: the cursor stays, and rows 5 to 10 stay the        |
|region, so moving down stops on row 10.                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

<sub>`dec-vt100/scroll/decstbm-rejects-single-line-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-rejects-single-line-region#one-line` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#bottom-above-top` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-defaults-to-full-screen"></a>

## ✅ Leaving out the region's limits means the whole screen

When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. Sending it with no numbers at all is how programs switch the region off again before they exit.

**What you should see:** The letters A and B cover the dots on the bottom row and C covers the dot on row 10. Each was written after moving the cursor down 99 rows: after a region was cleared with no limits (A), after a region with only a top row, 5 (B), and after a region with only a bottom row, 10 (C). When a missing limit is not taken as the edge of the screen, a letter stops on an earlier row and its dot stays visible.

![Leaving out the region's limits means the whole screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/25/2597c05e855711ea50554635f63ba9b1ee747616d59ddd284adcecb5eb4c395b.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 1
+--------------------------------------------------------------------------------+
|Leaving out the region's limits means the whole screen                          |
|                                                                                |
|Each letter was written after moving the cursor down 99 rows:                   |
|  A after the region was cleared with no limits at all,                         |
|  B after a region with only a top row (5): it reaches the bottom row,          |
|  C after a region with only a bottom row (10): it stops on row 10.             |
|                                                                                |
|                                                                                |
|                                                                                |
|                             C  <- C belongs here                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|         A  <- A here        B  <- B here                                       |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md)

<sub>`dec-vt100/scroll/decstbm-defaults-to-full-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-defaults-to-full-screen#no-parameters` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#top-only` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#bottom-only` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-moves-down-one-line"></a>

## ✅ Index: moving down one row

With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. Later DEC terminals keep that column even with the setting on, but the VT100 is documented as an exception, so this check uses the setting off.

**What you should see:** The letters A and B cover the dots on rows 6 and 10, column 20: A was written after one index from row 5, B after two from row 8. When index does not move the cursor, the letters land on rows 5 and 8; when it also returns to the first column, they land at the start of the row.

![Index: moving down one row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/44/44f774a7b3c78941bf3ac0fdc8bf7cf3731dc3fc1223c3b67554873abc328a2a.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 1
+--------------------------------------------------------------------------------+
|Index: moving down one row                                                      |
|                                                                                |
|A was written after one index from row 5, column 20, and B after two            |
|from row 8, column 20. Each should cover the dot in its own column.             |
|                                                                                |
|                   A   <- A belongs here                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                   B   <- B belongs here                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-moves-down-one-line/README.md)

<sub>`dec-vt100/scroll/ind-moves-down-one-line` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-moves-down-one-line#one-step` ✅, `dec-vt100/scroll/ind-moves-down-one-line#two-steps` ✅, `dec-vt100/scroll/ind-moves-down-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-stays-on-bottom-margin"></a>

## ✅ Moving down at the bottom of the region keeps the cursor there

When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. This is how a terminal keeps showing new output at the bottom of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region, ending with 3 on row 10, the region's last row: each digit was written after an index at the bottom row, so the earlier ones moved up with the scroll. Nothing is below the lower bar. When the cursor leaves the region, the digits land below the lower bar.

![Moving down at the bottom of the region keeps the cursor there on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/6c/6cbc979df8ad546e6490896a8dc46ffa2805a18a4dabe7d21dfb1e7cc6cd2928.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 18, column 1
+--------------------------------------------------------------------------------+
|Moving down at the bottom of the region keeps the cursor there                  |
|Rows 5 to 10, between the bars, are the scrolling region.                       |
|                                                                                |
|======================= scrolling region: rows 5 to 10 =======================  |
|                                                                                |
|                                                                                |
|                                                                                |
|                   1                                                            |
|                     2                                                          |
|                       3                                                        |
|======================= end of the scrolling region ==========================  |
|                                                                                |
|From row 10, the region's last row, the cursor moved down one row three         |
|times (index, next line, line feed), writing 1, 2 and 3 in columns 20,          |
|22 and 24. They should form a staircase ending on row 10, inside the bars.      |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-stays-on-bottom-margin/README.md)

<sub>`dec-vt100/scroll/ind-stays-on-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-stays-on-bottom-margin#ind` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#nel` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#lf` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#screen-bottom` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-scrolls-only-the-region"></a>

## ✅ Scrolling up moves only the rows of the scrolling region

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

![Scrolling up moves only the rows of the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/fe/fe3599ecd56b452247b79ae4b38f1df3010f68922131a458d1db7c64e504088b.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 18, column 1
+--------------------------------------------------------------------------------+
|Scrolling up moves only the rows of the scrolling region                        |
|Rows 5 to 10 are the scrolling region; it was scrolled up twice.                |
|=============================================================================== |
|above the region                                                                |
|region row 7                                                                    |
|region row 8                                                                    |
|region row 9                                                                    |
|region row 10                                                                   |
|                                                                                |
|                                                                                |
|below the region                                                                |
|=============================================================================== |
|                                                                                |
|The region should now hold region rows 7 to 10 on rows 5 to 8, then two         |
|empty rows. The lines above and below the region must not have moved.           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ind-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ind-scrolls-only-the-region#ind` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#nel` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#lf` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-stays-on-top-margin"></a>

## ✅ Moving up at the top of the region keeps the cursor there

Reverse index moves the cursor up one row. When the cursor is already on the first row of the scrolling region, the region's text scrolls down instead and the cursor stays on that first row, which is how programs insert a line at the top of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region going up to 3 on row 5, the region's first row: each was written after a reverse index on that row, so the earlier ones moved down with the scroll. Nothing is above the upper bar. When the cursor leaves the region, the digits land above the upper bar.

![Moving up at the top of the region keeps the cursor there on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/f8/f89d571bfb394c9cdca4c1fae791344b1efc9656c71635457ac1f16823e54601.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 18, column 1
+--------------------------------------------------------------------------------+
|Moving up at the top of the region keeps the cursor there                       |
|Rows 5 to 10, between the bars, are the scrolling region.                       |
|                                                                                |
|======================= scrolling region: rows 5 to 10 =======================  |
|                       3                                                        |
|                     2                                                          |
|                   1                                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|======================= end of the scrolling region ==========================  |
|                                                                                |
|From row 5, the region's first row, the cursor moved up one row three           |
|times (reverse index), writing 1, 2 and 3 in columns 20, 22 and 24.             |
|They should form a staircase going up to row 5, inside the bars.                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ri-stays-on-top-margin/README.md)

<sub>`dec-vt100/scroll/ri-stays-on-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ri-stays-on-top-margin#at-top-margin` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#screen-top` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-scrolls-only-the-region"></a>

## ✅ Scrolling down moves only the rows of the scrolling region

Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. Editors use it to scroll a window backwards while keeping their header and status line fixed.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them rows 5 and 6 are empty and "region row 5" to "region row 8" now sit on rows 7 to 10, because the region scrolled down twice. When the whole screen scrolls instead, the outside lines move down too; when nothing scrolls, the region still starts with "region row 5" on row 5.

![Scrolling down moves only the rows of the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/e1/e1dba4d6f94bb9732d5adae24833d6d98d935900b37ca0e75c3cb172dea42b78.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 18, column 1
+--------------------------------------------------------------------------------+
|Scrolling down moves only the rows of the scrolling region                      |
|Rows 5 to 10 are the scrolling region; it was scrolled down twice.              |
|=============================================================================== |
|above the region                                                                |
|                                                                                |
|                                                                                |
|region row 5                                                                    |
|region row 6                                                                    |
|region row 7                                                                    |
|region row 8                                                                    |
|below the region                                                                |
|=============================================================================== |
|                                                                                |
|Rows 5 and 6 should now be empty, with region rows 5 to 8 on rows 7 to 10.      |
|The lines above and below the region must not have moved.                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ri-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ri-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-index-outside-region-never-scrolls"></a>

## ✅ Outside the scrolling region nothing scrolls

Once a scrolling region is set, only the region scrolls. If the cursor has been placed on a row outside the region, for example on a status line at the bottom, line feeds and reverse index move it but never scroll anything: at the edge of the screen the cursor simply stays put.

**What you should see:** The title stays on the top row and the line "bottom row: must stay on row 24" stays on the bottom row. The letter L covers the dot at the end of the bottom row (written after a line feed there) and R covers the dot at the end of the top row (written after a reverse index there). Two bars of = mark the region, rows 5 to 10, which must be unchanged. When the screen scrolls, the title or the bottom line moves and a letter lands one row away from its dot.

![Outside the scrolling region nothing scrolls on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/cb/cb8cca4df17465713df59ab1034dc3b29318001b7b66f625235f89f6c8b1dc4e.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 18, column 1
+--------------------------------------------------------------------------------+
|Outside the scrolling region nothing scrolls                         R <- R     |
|Rows 5 to 10, between the bars, are the scrolling region.                       |
|                                                                                |
|======================= scrolling region: rows 5 to 10 =======================  |
|                                                                                |
|                                                                                |
|inside the region                                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|======================= end of the scrolling region ==========================  |
|                                                                                |
|L was written after a line feed on the bottom row and R after a reverse         |
|index on the top row. Both rows are outside the region, so neither may          |
|scroll: each letter should cover its dot.                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|bottom row: must stay on row 24                                      L <- L     |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/index-outside-region-never-scrolls/README.md)

<sub>`dec-vt100/scroll/index-outside-region-never-scrolls` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/index-outside-region-never-scrolls#lf-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ind-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ri-above-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ✅ Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Text styles add up on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0f/0f04086989088eb65ec520f9fbaca1b1c1bad3f6fbb40234357f3c235e6ff45c.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Text styles add up                                                              |
|                                                                                |
|Bold, underline, blink and reverse video are separate switches.                 |
|                                                                                |
|                                                                                |
|all four switched on at once     -> ALL                                         |
|                                                                                |
|bold, then underline switched on -> BU                                          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status verified-provisional · tests `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ✅, `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ✅, `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#one-sgr`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/sgr-attributes-combine#demo`: No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ✅ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![A text style stays on when the cursor moves on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/53/5339f9031cc51c8a5abe65cc26aba52186b2c0f4791f53fe2b27253215bad741.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|A text style stays on when the cursor moves                                     |
|                                                                                |
|Reverse video was switched on once, before "one". The cursor then jumped        |
|to row 8 for "two" and started a new line for "three". All three words          |
|should be in reverse video.                                                     |
|                                                                                |
|                   one                                                          |
|                   two                                                          |
|three                                                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status verified-provisional · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf`: Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ✅ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0c/0c8d797a67aa2b656f0011988dc4b1fc61224f53780f157e6a09ece15ad02fb4.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 1, column 60
+--------------------------------------------------------------------------------+
|Erasing leaves plain blanks, whatever the style                                 |
|                                                                                |
|Rows 6 and 8 were full of x's. After "keep", the rest of row 6 was erased       |
|by erase-line and everything from row 8 on by erase-display, both with          |
|reverse video on. The erased space must be plain, not a light bar.              |
|keep                                                                            |
|                                                                                |
|keep                                                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status verified-provisional · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ✅, `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ✅, `dec-vt100/sgr/erase-leaves-cells-unattributed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: Readback: screen grid attributes
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-tabs-ht-stops-at-last-column"></a>

## ✅ A tab past the last tab stop stops at the right edge

A tab moves the cursor to the next tab stop. When there are no more stops on the line, a DEC terminal moves the cursor to the last column and keeps it there, even with automatic wrapping on; it never continues onto the next line. Programs that line up columns with tabs depend on a tab never breaking a line.

**What you should see:** On row 6, with tab stops only at columns 20 and 40, the digits 1, 2 and 3 cover the dots at columns 20, 40 and 80 (the far right): each was written after one tab. On row 8 the digit 4 covers the dot at the far right: it was written after three tabs from column 75. Row 9 stays empty. When a tab past the last stop wraps, 3 or 4 turns up at the start of the next row.

![A tab past the last tab stop stops at the right edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d3/d3b9eef86d939254e837c666b91240e827edc664f3244872754d953d97308228.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 1
+--------------------------------------------------------------------------------+
|A tab past the last tab stop stops at the right edge                            |
|                                                                                |
|Row 6 has tab stops only at columns 20 and 40. 1, 2 and 3 were written          |
|after one tab each from the start of the row; 3 goes to the last column.        |
|                                                                                |
|                   1                   2                                       3|
|                                                                                |
|4 was written after three tabs from column 75; it belongs at the far right     4|
|                                                                                |
|                                                                                |
|A digit at the start of row 7 or row 9 means a tab wrapped to the next line.    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/tabs/ht-stops-at-last-column/README.md)

<sub>`dec-vt100/tabs/ht-stops-at-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/tabs/ht-stops-at-last-column#no-stops` ✅, `dec-vt100/tabs/ht-stops-at-last-column#past-last-stop` ✅, `dec-vt100/tabs/ht-stops-at-last-column#never-wraps` ✅, `dec-vt100/tabs/ht-stops-at-last-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/92/92bc6896290b2163d5ed4cfb1865dcdf291457e06e48e02176d3bf47e1211951.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 24, column 80
+--------------------------------------------------------------------------------+
|Writing in the last column waits before wrapping                                |
|                                                                                |
|X is written in the last column of row 5, then Y straight after it.             |
|                                                                                |
|X should be in the last column of this row, at the far right ->                X|
|Y <- Y should cover this dot: it wraps only when it arrives                     |
|                                                                                |
|Z is written in the bottom-right corner. The screen must not scroll, so the     |
|title stays on the top row and the cursor sits on Z, waiting.                   |
|                                                                                |
|Right after X was written, the terminal was asked where the cursor is.          |
|Correct answer:      row 5, column 80                                           |
|Terminal answered:   row 5, column 80                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Z should be in the bottom-right corner ->                                      Z|
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion"></a>

## ✅ Moving the cursor away cancels a waiting wrap

After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line.

**What you should see:** Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with "YX": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead.

![Moving the cursor away cancels a waiting wrap on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/c7/c7c92e0c53f865a193c0ac28f0f631853a4c2d16b9b242da114bd72a3db088d9.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Moving the cursor away cancels a waiting wrap                                   |
|                                                                                |
|X was written in the last column of rows 5 and 8, the cursor was moved          |
|away from that column, and then Y was written.                                  |
|Y  <- Y belongs here: the cursor returned to the start of the row              X|
|.  <- nothing may land here                                                     |
|                                                                                |
|the cursor stepped one place left: Y belongs just before X ->                 YX|
|.  <- nothing may land here                                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md)

<sub>`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cr` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cub` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cup-elsewhere` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-survives-sgr"></a>

## ✅ Changing the text style keeps a waiting wrap

Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. Programs that write coloured text right up to the edge of the screen depend on the next character still starting the next line.

**What you should see:** Row 5 ends with X in the last column and row 6 starts with Y, covering the dot there: the style was switched between X and Y. When changing the style cancels the wrap, Y replaces X at the end of row 5 and the dot on row 6 stays visible.

![Changing the text style keeps a waiting wrap on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/39/39be27f391a1f6465fc93319b1bda322f4edefd7da04a543a9a5154358d320fc.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|Changing the text style keeps a waiting wrap                                    |
|                                                                                |
|X was written in the last column of row 5, the text style was changed,          |
|then Y was written: it should wrap to the start of row 6.                       |
|X belongs at the far right of this row ->                                      X|
|Y  <- Y belongs here                                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-survives-sgr/README.md)

<sub>`dec-vt100/wrap/pending-wrap-survives-sgr` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-zero` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-on-and-off` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-reset-overwrites-last-column"></a>

## ✅ With wrapping off, the last column is overwritten

With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. Programs switch wrapping off to write a long line without disturbing the rows below it.

**What you should see:** Row 5 ends with the letter Z in the last column: "XYZ" was written starting in that column with wrapping off, so Y replaced X and Z replaced Y. Row 6 starts with a dot that nothing covers. When the terminal wraps anyway, Y and Z appear at the start of row 6.

![With wrapping off, the last column is overwritten on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/9b/9bb94448e66a99d053ec99604714679bf11352b9f0f3e5139509bc8c8aa3ac5f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|With wrapping off, the last column is overwritten                               |
|                                                                                |
|With wrapping off, XYZ was written starting in the last column of row 5.        |
|Each letter replaces the one before, so only Z remains, at the far right.       |
|Z belongs at the far right of this row ->                                      Z|
|.  <- nothing may land here                                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md)

<sub>`dec-vt100/wrap/decawm-reset-overwrites-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-reset-overwrites-last-column#overwrites` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#long-line` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-clamps-at-line-end"></a>

## ✅ Deleting more characters than the line has left

A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. When it asks for more characters than the line still holds, the terminal deletes only up to the end of the line, leaving the rest of that line blank. Editors rely on this to clear the tail of a line with one large delete without disturbing the line below.

**What you should see:** Row 6 first held ABCD followed by a long run of x's reaching the right edge. The cursor went to the first x and the terminal was told to delete 99 characters, more than the row had left. Row 6 now reads only ABCD, every x is gone, and row 7 underneath is unchanged. A terminal that ignores an oversized count leaves the x's in place; one that carries the deletion onto the next row eats the start of row 7.

![Deleting more characters than the line has left on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/91/91426981f66686bde0361822121ad29d2afb1cca952c8c76d5c98ff966187f3a.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 5
+--------------------------------------------------------------------------------+
|Deleting more characters than the line has left                                 |
|                                                                                |
|Row 6 held ABCD and then x's up to the right edge. The cursor went to the       |
|first x and the terminal was told to delete 99 characters.                      |
|                                                                                |
|ABCD                                                                            |
|Row 7 must stay as it is: the deletion stops at the end of row 6.               |
|                                                                                |
|Correct: row 6 reads only ABCD, no x is left, and the cursor waits on           |
|the first blank after the D.                                                    |
|                                                                                |
|If x's remain, or row 7 lost its first letters, the terminal got it wrong.      |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dch-clamps-at-line-end/README.md)

<sub>`dec-vt102/edit/dch-clamps-at-line-end` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dch-clamps-at-line-end#past-line-end` ✅, `dec-vt102/edit/dch-clamps-at-line-end#near-right-edge` ✅, `dec-vt102/edit/dch-clamps-at-line-end#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#past-line-end`: Readback: screen grid
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#near-right-edge`: Readback: screen grid
- Note from test `dec-vt102/edit/dch-clamps-at-line-end#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-leaves-cursor-in-place"></a>

## ✅ Deleting characters leaves the cursor where it was

When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. Editors depend on this: after deleting a word they type the replacement at the same spot without moving the cursor again.

**What you should see:** Row 8 first read "Hello, XXXXworld". The cursor went to the first X, the terminal deleted four characters, and a capital W was then written wherever the cursor had stopped. Row 8 now reads "Hello, World", and the line "Terminal answered:" matches "Correct answer: row 8, column 8" above it. A terminal that moves the cursor while deleting puts the W somewhere else on the row and answers a different position.

![Deleting characters leaves the cursor where it was on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/05/051f19e446acb3dea5e59b25ba8cc72004dfeba408bce551adc26a6cbbdbfe52.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 13, column 1
+--------------------------------------------------------------------------------+
|Deleting characters leaves the cursor where it was                              |
|                                                                                |
|Row 8 read "Hello, XXXXworld". The cursor went to the first X, the              |
|terminal deleted four characters, and then a capital W was written              |
|wherever the cursor had stopped.                                                |
|Correct: row 8 reads "Hello, World", with the W in column 8.                    |
|                                                                                |
|Hello, World                                                                    |
|                                                                                |
|Correct answer:      row 8, column 8                                            |
|Terminal answered:   row 8, column 8                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dch-leaves-cursor-in-place/README.md)

<sub>`dec-vt102/edit/dch-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dch-leaves-cursor-in-place#mid-line` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#past-line-end` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#last-column` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt102/edit/dch-leaves-cursor-in-place#mid-line`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dch-il-dl-zero-means-one"></a>

## ❌ A count of zero deletes or inserts one

Commands that delete characters, insert lines or delete lines take a count. DEC terminals read a count of 0 the same as 1, so the command always does something. Programs that compute the count and send 0 for "just one" rely on this; a terminal that treats 0 as "do nothing" leaves their screens out of date.

**What you should see:** Each edit below was sent with a count of 0. On row 5 the X has been deleted, so the digits read 1234 without a gap. Under "Insert one blank line above B" a blank row now separates A from B, and C follows B. Under "Delete the X line" the X line is gone, so E sits directly under D. A terminal that treats 0 as "nothing" still shows 12X34, no blank row between A and B, and the X line between D and E.

![A count of zero deletes or inserts one on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/7d/7d8340ed8a5565a644bede648392f5f25bdcc1accb853ae7abefdb80e7a5f2e5.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 20, column 1
+--------------------------------------------------------------------------------+
|A count of zero deletes or inserts one                                          |
|                                                                                |
|Each edit below was sent with a count of 0, which must act like 1.              |
|                                                                                |
|Delete one character at the X:   12X34                                          |
|                                                                                |
|Insert one blank line above B:                                                  |
|    A                                                                           |
|    B                                                                           |
|    C                                                                           |
|                                                                                |
|Delete the X line between D and E:                                              |
|    D                                                                           |
|    X                                                                           |
|    E                                                                           |
|                                                                                |
|Correct: 1234 has no gap, a blank row separates A from B, and the X line        |
|is gone, so E sits right under D.                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *dch*: expected row 3 to read “ACDEF”; row 3 read “ABCDEF”
- Test *il*: expected row 4 to read “”; row 4 read “two”; expected row 5 to read “two”; row 5 read “three”; expected row 6 to read “three”; row 6 was blank
- Test *dl*: expected row 4 to read “three”; row 4 read “two”; expected row 5 to read “”; row 5 read “three”
- Test *demo*: expected row 5 to read “Delete one character at the X:   1234”; row 5 read “Delete one character at the X:   12X34”; expected row 9 to read “”; row 9 read “    B”; expected row 10 to read “    B”; row 10 read “    C”; expected row 11 to read “    C”; row 11 was blank; expected row 14 to read “    D”; row 14 read “    X”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/edit/dch-il-dl-zero-means-one/README.md)

<sub>`dec-vt102/edit/dch-il-dl-zero-means-one` · status draft · tests `dec-vt102/edit/dch-il-dl-zero-means-one#dch` ❌, `dec-vt102/edit/dch-il-dl-zero-means-one#il` ❌, `dec-vt102/edit/dch-il-dl-zero-means-one#dl` ❌, `dec-vt102/edit/dch-il-dl-zero-means-one#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#dch`: Readback: screen grid
- Note from test `dec-vt102/edit/dch-il-dl-zero-means-one#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-dl-move-cursor-to-column-one"></a>

## ✅ Inserting or deleting a line sends the cursor to the start of the line

When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. A program that assumes this, and writes straight after inserting a line, puts its text in the wrong place on a terminal that leaves the cursor where it was.

**What you should see:** The cursor was placed in column 40 of row 18 and a blank line was inserted there; the letter I and its label were then written wherever the cursor stood, so they start in column 1 of row 18. Then a line was deleted from column 40 of row 21, and the letter D with its label starts in column 1 of row 21. Both "Terminal answered:" lines match the "Correct answer:" lines above them. A terminal that leaves the cursor in column 40 answers column 40 and writes the I and D lines halfway across the screen.

![Inserting or deleting a line sends the cursor to the start of the line on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d1/d14467b0930fe418a2d5c9ddc0e3697c9b7fbc895e15898404163420616b0901.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 23, column 1
+--------------------------------------------------------------------------------+
|Inserting or deleting a line sends the cursor to the start of the line          |
|                                                                                |
|The cursor went to column 40 of row 18 and a blank line was inserted;           |
|then it went to column 40 of row 21 and that line was deleted. After            |
|each, the terminal was asked where the cursor is, and a line starting           |
|with I or D was written wherever the cursor stood.                              |
|                                                                                |
|After inserting:                                                                |
|Correct answer:      row 18, column 1                                           |
|Terminal answered:   row 18, column 1                                           |
|                                                                                |
|After deleting:                                                                 |
|Correct answer:      row 21, column 1                                           |
|Terminal answered:   row 21, column 1                                           |
|                                                                                |
|Correct: the I and D lines below start at the left edge of the screen.          |
|                                                                                |
|I <- written straight after inserting a line                                    |
|                                                                                |
|                                                                                |
|D <- written straight after deleting a line                                     |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-dl-move-cursor-to-column-one/README.md)

<sub>`dec-vt102/edit/il-dl-move-cursor-to-column-one` · status draft · tests `dec-vt102/edit/il-dl-move-cursor-to-column-one#il` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#dl` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#il-inside-region` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#dl-inside-region` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-stays-inside-scrolling-region"></a>

## ✅ Inserting lines inside a scrolling region

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**What you should see:** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

![Inserting lines inside a scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/22/22a3559055d64b4b190fd48fdf458366c25f01c9db8c062ae4469855905d3d1b.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 21, column 1
+--------------------------------------------------------------------------------+
|Inserting lines inside a scrolling region                                       |
|                                                                                |
|Rows 10 to 15 form a scrolling region. Two blank lines were inserted at         |
|row 12: the lines below moved down, the two at the bottom of the region         |
|fell out of it, and the rows outside it did not move.                           |
|                                                                                |
|                                                                                |
|                                                                                |
|row  9  above the region: stays here                                            |
|row 10  top of the region: stays here                                           |
|row 11  stays here                                                              |
|                                                                                |
|                                                                                |
|row 12  moves down two rows, to row 14                                          |
|row 13  moves down two rows, to row 15                                          |
|row 16  below the region: stays here                                            |
|                                                                                |
|Correct: rows 12 and 13 are blank, no "must vanish" line is left, and           |
|every other line sits on the row its text names.                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

## ✅ Deleting lines inside a scrolling region

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**What you should see:** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

![Deleting lines inside a scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/fe/fedf0eeaec26cb5a5ac20bc804662d187b576cec50af6ef021a7a1c65d0b4700.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 21, column 1
+--------------------------------------------------------------------------------+
|Deleting lines inside a scrolling region                                        |
|                                                                                |
|Rows 10 to 15 form a scrolling region. Two lines were deleted at row 12:        |
|the lines below them moved up, blank lines appeared at the bottom of the        |
|region, and the rows outside it did not move.                                   |
|                                                                                |
|                                                                                |
|                                                                                |
|row  9  above the region: stays here                                            |
|row 10  top of the region: stays here                                           |
|row 11  stays here                                                              |
|row 14  moves up two rows, to row 12                                            |
|row 15  bottom of the region: moves up to row 13                                |
|                                                                                |
|                                                                                |
|row 16  below the region: stays here                                            |
|                                                                                |
|Correct: no "must vanish" line is left, rows 14 and 15 are blank, and           |
|every other line sits on the row its text names.                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/dl-stays-inside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-il-dl-ignored-outside-scrolling-region"></a>

## ✅ Inserting or deleting lines outside the scrolling region does nothing

When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. Asking to insert or delete lines while the cursor is on one of those fixed rows is ignored, so the fixed rows can never be shifted by accident.

**What you should see:** Rows 6 to 9 formed a scrolling region and the cursor was on row 12, below it, in column 30. The terminal was told to insert one line and then to delete two. Rows 12, 13 and 14 still say they are on rows 12, 13 and 14, and the line "Terminal answered:" matches "Correct answer: row 12, column 30". A terminal that carries out the commands anyway moves or removes those lines and usually answers column 1.

![Inserting or deleting lines outside the scrolling region does nothing on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/84/84c02e192580449f03d679c2036b4055186638f78f8695e9f9097b490adc7c72.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 21, column 1
+--------------------------------------------------------------------------------+
|Inserting or deleting lines outside the scrolling region does nothing           |
|                                                                                |
|Rows 6 to 9 form a scrolling region. With the cursor in column 30 of row 12,    |
|below the region, the terminal was told to insert one line, then delete two.    |
|                                                                                |
|row  6  top of the region                                                       |
|row  7  inside the region                                                       |
|row  8  inside the region                                                       |
|row  9  bottom of the region                                                    |
|                                                                                |
|                                                                                |
|row 12  below the region: must stay on row 12                                   |
|row 13  below the region: must stay on row 13                                   |
|row 14  below the region: must stay on row 14                                   |
|                                                                                |
|Correct answer:      row 12, column 30                                          |
|Terminal answered:   row 12, column 30                                          |
|                                                                                |
|Correct: rows 12 to 14 did not move and the cursor stayed in column 30.         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/il-dl-ignored-outside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-dl-ignored-outside-scrolling-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-below` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-below` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-above` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-above` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-irm-drops-characters-past-right-edge"></a>

## ✅ Insert mode drops what is pushed off the right edge

In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it. Whatever is pushed past the right edge of the screen is thrown away; it does not reappear on the next line. Programs that insert text in the middle of a line count on the line below staying as it was.

**What you should see:** Row 7 ended in ABCDEFGH at the right edge of the screen. In insert mode, 1234 was written just before the A: the letters slid right, so row 7 now ends in 1234ABCD at the right edge, and EFGH were dropped. Row 8 is unchanged. A terminal without insert mode writes over the letters and shows 1234EFGH; one that wraps the pushed letters shows EFGH at the start of row 8.

![Insert mode drops what is pushed off the right edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/89/89b8c8621289111a4a12e13173e4c87b7f669319651b1ae980e32ee5b5bce5c8.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 13, column 1
+--------------------------------------------------------------------------------+
|Insert mode drops what is pushed off the right edge                             |
|                                                                                |
|Row 7 ended in ABCDEFGH at the right edge. In insert mode, 1234 was             |
|written just before the A: the letters slid right, and the four pushed          |
|past the edge were dropped instead of moving to the next row.                   |
|                                                                                |
|Row 7 ends at the right edge ->                                         1234ABCD|
|Row 8 must stay exactly like this.                                              |
|                                                                                |
|Correct: row 7 ends in 1234ABCD at the right edge, and no E, F, G or H          |
|is anywhere on the screen.                                                      |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/irm-drops-characters-past-right-edge/README.md)

<sub>`dec-vt102/edit/irm-drops-characters-past-right-edge` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/irm-drops-characters-past-right-edge#at-right-edge` ✅, `dec-vt102/edit/irm-drops-characters-past-right-edge#full-line` ✅, `dec-vt102/edit/irm-drops-characters-past-right-edge#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#at-right-edge`: Readback: screen grid
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#full-line`: Readback: screen grid
- Note from test `dec-vt102/edit/irm-drops-characters-past-right-edge#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-edit-irm-cursor-advances-as-in-replace"></a>

## ✅ Insert mode moves the cursor along as it writes

In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. Programs rely on this to know where the cursor is after inserting a word, so they can carry on writing without asking.

**What you should see:** Row 8 read "In insert mode: \[\] &lt;- ..." and the cursor went to the \] before the word "inserted" was written in insert mode. The word now sits between the brackets, the \] and the rest of the sentence moved right, and the line "Terminal answered:" matches "Correct answer: row 8, column 26", the column of the \]. A terminal that does not move the cursor while inserting answers column 18; one without insert mode writes over the \] and the text after it.

![Insert mode moves the cursor along as it writes on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/df/df509c227670210f42a94e2197760ee168bdb19df04f278fb3ec64f45d2aa4bc.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 13, column 1
+--------------------------------------------------------------------------------+
|Insert mode moves the cursor along as it writes                                 |
|                                                                                |
|The cursor went to the ] on row 8 and the word "inserted" was written           |
|in insert mode. Then the terminal was asked where the cursor is.                |
|Correct: the word sits between the brackets and the cursor is on the ].         |
|                                                                                |
|                                                                                |
|In insert mode: [inserted] <- the word goes between the brackets                |
|                                                                                |
|Correct answer:      row 8, column 26                                           |
|Terminal answered:   row 8, column 26                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/edit/irm-cursor-advances-as-in-replace/README.md)

<sub>`dec-vt102/edit/irm-cursor-advances-as-in-replace` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/edit/irm-cursor-advances-as-in-replace#advance` ✅, `dec-vt102/edit/irm-cursor-advances-as-in-replace#last-column` ✅, `dec-vt102/edit/irm-cursor-advances-as-in-replace#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt102/edit/irm-cursor-advances-as-in-replace#advance`: Readback: screen grid
- Note from test `dec-vt102/edit/irm-cursor-advances-as-in-replace#last-column`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-zero-prints-screen"></a>

## – Printing the displayed page

The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings.

**What you should see:** SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows what the xterm sink received: a single-width line marker and an attribute reset, SCREEN, another attribute reset and a carriage return with line feed, then a bare carriage return and line feed for each of the 23 empty rows. On a terminal whose print carries plain text only, the expected bytes are SCREEN, a carriage return and a line feed, then a carriage return and line feed for each empty row; a terminal that ends its lines with a line feed alone shows only line feeds there.

![Printing the displayed page on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/68/683123fb01cb480bb5ac95901a8739543ca3dc61cebe24f8b06556abec630773.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 62
+--------------------------------------------------------------------------------+
|SCREEN                                                                          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Printing the displayed page                                                     |
|                                                                                |
|Printer sink bytes are captured separately; this is not printer hardware.       |
|                                                                                |
|Observed escaped bytes: (not checked: an earlier step failed)                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: This library does not expose a printer or implement Media Copy.
- Test *demo*: This library does not expose a printer or implement Media Copy.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-zero-prints-screen/README.md)

<sub>`dec-vt102/printer/mc-zero-prints-screen` · status draft · tests `dec-vt102/printer/mc-zero-prints-screen#scored` –, `dec-vt102/printer/mc-zero-prints-screen#demo` –</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt102/printer/mc-zero-prints-screen#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/mc-zero-prints-screen#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-five-routes-to-printer"></a>

## – Sending raw text to the printer

Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.

**What you should see:** The printer sink line shows RAW then 0x0D 0x0A, not just a line feed. The explanatory text is drawn only after printer-controller mode is turned off.

![Sending raw text to the printer on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/2e/2ee0571fc75b71039678b968fa310969ea468a85ee35ecae67b471c54445715f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 6
+--------------------------------------------------------------------------------+
|RAW                                                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Sending raw text to the printer                                                 |
|                                                                                |
|Printer sink bytes are captured separately; this is not printer hardware.       |
|                                                                                |
|Observed escaped bytes: printer not observed: printer byte observation is unavai|
|lable                                                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: This library does not expose a printer or implement Media Copy.
- Test *demo*: This library does not expose a printer or implement Media Copy.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-five-routes-to-printer/README.md)

<sub>`dec-vt102/printer/mc-five-routes-to-printer` · status draft · tests `dec-vt102/printer/mc-five-routes-to-printer#scored` –, `dec-vt102/printer/mc-five-routes-to-printer#demo` –</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt102/printer/mc-five-routes-to-printer#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/mc-five-routes-to-printer#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-mc-four-resumes-display"></a>

## ❌ Returning from the printer to the screen

The screen starts with EARLIER. Printer-controller mode sends RAW to the printer without changing that line. After printer-controller mode is turned off, DISPLAY replaces EARLIER on screen and does not go to the printer.

**What you should see:** DISPLAY replaces EARLIER at the top left. The observed printer bytes contain RAW and its carriage-return/line-feed pair, with no DISPLAY text.

![Returning from the printer to the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/50/50d9e0d382e8b4870304d159ac9a2a3f54ca17e67a06f6ce4bdd96d594765794.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 74
+--------------------------------------------------------------------------------+
|DISPLAY                                                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Returning from the printer to the screen                                        |
|                                                                                |
|Printer sink bytes are captured separately; this is not printer hardware.       |
|                                                                                |
|Observed escaped bytes: (not checked: an earlier step failed)                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *scored*: expected row 1 to read “EARLIER”; row 1 read “RAWLIER”
- Test *demo*: expected row 1 to read “EARLIER”; row 1 read “RAWLIER”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/mc-four-resumes-display/README.md)

<sub>`dec-vt102/printer/mc-four-resumes-display` · status draft · tests `dec-vt102/printer/mc-four-resumes-display#scored` ❌, `dec-vt102/printer/mc-four-resumes-display#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt102/printer/mc-four-resumes-display#scored`: Readback: screen grid
- Note from test `dec-vt102/printer/mc-four-resumes-display#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpex-selects-print-extent"></a>

## – Printing the margin region or the whole page

OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page.

**What you should see:** OUT and IN remain on rows 1 and 2. The final sink observation contains both words for the full-page print; the separately scored first print contains only IN.

![Printing the margin region or the whole page on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/92/9274c04f51eee83895a1f8d7f34e3e384a11d97c7db1e3fe7e740066d339bed0.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 62
+--------------------------------------------------------------------------------+
|OUT                                                                             |
|IN                                                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Printing the margin region or the whole page                                    |
|                                                                                |
|Printer sink bytes are captured separately; this is not printer hardware.       |
|                                                                                |
|Observed escaped bytes: (not checked: an earlier step failed)                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: This library does not expose a printer or implement Media Copy.
- Test *demo*: This library does not expose a printer or implement Media Copy.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/decpex-selects-print-extent/README.md)

<sub>`dec-vt102/printer/decpex-selects-print-extent` · status draft · tests `dec-vt102/printer/decpex-selects-print-extent#scored` –, `dec-vt102/printer/decpex-selects-print-extent#demo` –</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt102/printer/decpex-selects-print-extent#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/decpex-selects-print-extent#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-printer-decpff-controls-form-feed"></a>

## – Ending a printed page with form feed

The same page is printed twice. Form-feed mode is off for the first print and on for the second. Only the second print should end with byte 12.

**What you should see:** FORM remains at the top of the screen. The final printer observation ends in 0x0C after the carriage-return and line-feed pairs; the earlier scored print has no 0x0C.

![Ending a printed page with form feed on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/eb/ebe632992f61cf20ca568200d3d389e38c958c3806d142581a9375a0dea50be8.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 62
+--------------------------------------------------------------------------------+
|FORM                                                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Ending a printed page with form feed                                            |
|                                                                                |
|Printer sink bytes are captured separately; this is not printer hardware.       |
|                                                                                |
|Observed escaped bytes: (not checked: an earlier step failed)                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: This library does not expose a printer or implement Media Copy.
- Test *demo*: This library does not expose a printer or implement Media Copy.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt102/printer/decpff-controls-form-feed/README.md)

<sub>`dec-vt102/printer/decpff-controls-form-feed` · status draft · tests `dec-vt102/printer/decpff-controls-form-feed#scored` –, `dec-vt102/printer/decpff-controls-form-feed#demo` –</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt102/printer/decpff-controls-form-feed#scored`: printer byte observation is unavailable
- Note from test `dec-vt102/printer/decpff-controls-form-feed#demo`: printer byte observation is unavailable
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt102-reset-ris-resets-insert-mode"></a>

## ✅ A full reset turns insert mode off

A full reset puts the terminal back to how it was when it was switched on. Insert mode cannot be chosen in the VT102's set-up screen, so after a reset it is always off and new characters type over old ones. A program that resets the terminal before it starts relies on this; if insert mode survived, everything it wrote over old text would push that text along instead.

**What you should see:** Insert mode was switched on, the terminal was fully reset (which also clears the screen), and then this explanation was drawn. Row 8 first read "XXXXX &lt;- HELLO must replace these five X's"; then HELLO was written at the start of row 8. Row 8 now reads "HELLO &lt;- HELLO must replace these five X's" with no X left. If insert mode survived the reset, the X's are pushed right and row 8 reads "HELLOXXXXX &lt;- ...".

![A full reset turns insert mode off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/28/28d4052a12f2bd72b0303be6b0ed0fd3b49ece3de9868c5d8a3e62c25e1bfb7f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|A full reset turns insert mode off                                              |
|                                                                                |
|Insert mode was switched on and then the terminal was fully reset, which        |
|also cleared the screen. Then HELLO was written over the X's on row 8.          |
|                                                                                |
|Correct: row 8 starts with HELLO and a space, and no X is left on it.           |
|                                                                                |
|HELLO <- HELLO must replace these five X's                                      |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt102/reset/ris-resets-insert-mode/README.md)

<sub>`dec-vt102/reset/ris-resets-insert-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt102/reset/ris-resets-insert-mode#replace-after-reset` ✅, `dec-vt102/reset/ris-resets-insert-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt102/reset/ris-resets-insert-mode#replace-after-reset`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-edit-ich-leaves-cursor-in-place"></a>

## ✅ Making room for characters leaves the cursor where it is

A program can open a gap of blank spaces at the cursor, pushing the rest of the line to the right, and then type into the gap. That only works if the cursor stays at the start of the gap, which is what DEC terminals do.

**What you should see:** Row 6 held 0123456789. With the cursor on the 3, a gap of three blanks was opened and then abc was typed. Row 6 must read 012abc3456789: the letters fill the gap exactly. After typing, the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 7", just after the c. A terminal that sends the cursor to the start of the line shows abc at the beginning of row 6, followed by the gap and 3456789, and answers column 4.

![Making room for characters leaves the cursor where it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/b0/b019ae2ecf84d104705889638ba5b16e51d3094fdbe74145875cac96833cb517.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Making room for characters leaves the cursor where it is                        |
|                                                                                |
|Row 6 held 0123456789. With the cursor on the 3, a gap of three blanks          |
|was opened and abc typed into it. Row 6 must read 012abc3456789.                |
|                                                                                |
|012abc3456789                                                                   |
|                                                                                |
|Correct answer:      row 6, column 7                                            |
|Terminal answered:   row 6, column 7                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/edit/ich-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/edit/ich-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/edit/ich-leaves-cursor-in-place#cursor` ✅, `dec-vt220/edit/ich-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-edit-ich-zero-parameter-inserts-one"></a>

## ✅ Making room for "zero" characters makes room for one

When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. Programs that compute the size of the gap rely on this being consistent.

**What you should see:** Row 6 held 0123456789. With the cursor on the 4, a gap of "0" characters was opened. Row 6 must read 0123 456789: one blank before the 4, and the line one character longer. A terminal that takes zero literally leaves 0123456789 unchanged.

![Making room for "zero" characters makes room for one on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/8c/8c4e479113b26602c3dadea9350d1cd98b1cc5915914e9f90342a211cbebe9aa.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 1
+--------------------------------------------------------------------------------+
|Making room for "zero" characters makes room for one                            |
|                                                                                |
|Row 6 held 0123456789. With the cursor on the 4, a gap of zero                  |
|characters was opened. Row 6 must read 0123 456789.                             |
|                                                                                |
|0123 456789                                                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/edit/ich-zero-parameter-inserts-one/README.md)

<sub>`dec-vt220/edit/ich-zero-parameter-inserts-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/edit/ich-zero-parameter-inserts-one#zero` ✅, `dec-vt220/edit/ich-zero-parameter-inserts-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/edit/ich-zero-parameter-inserts-one#zero`: Readback: screen grid
- Note from test `dec-vt220/edit/ich-zero-parameter-inserts-one#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsed-skips-protected-cells"></a>

## ✅ Selective erase of the screen spares protected text

A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen.

**What you should see:** The title, the explanation and the form labels "Name:" and "City:" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers "Ada Lovelace" and "London" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too.

![Selective erase of the screen spares protected text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/61/6162f77a2f2a20207ea6a3a35a91c31b3e4fdf30ddd506cfcdc481daeae42e88.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 1
+--------------------------------------------------------------------------------+
|Selective erase of the screen spares protected text                             |
|                                                                                |
|The labels below were written protected, the answers unprotected; then          |
|the whole screen was selectively erased. The answers must be gone.              |
|                                                                                |
|Name:                                                                           |
|City:                                                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/decsed-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsed-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsed-skips-protected-cells#below` ✅, `dec-vt220/erase/decsed-skips-protected-cells#above` ✅, `dec-vt220/erase/decsed-skips-protected-cells#all` ✅, `dec-vt220/erase/decsed-skips-protected-cells#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsel-skips-protected-cells"></a>

## ✅ Selective erase of a line spares protected text

Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. A form-filling program uses it to clear one answer field without redrawing its label.

**What you should see:** Rows 6 and 7 each hold a protected label and an unprotected answer. Only row 6 was selectively erased. Row 6 must show just "Name:" and the protected "(required)" after the gap where the answer was; row 7 must still read "City: London", because erasing a line must not touch other lines. If "Ada Lovelace" is still on row 6, the erase did nothing; if "Name:" or "(required)" is gone, it erased protected text; if "London" is gone, it erased more than one line.

![Selective erase of a line spares protected text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/88/883a136e336ff3ad86ca6fc820c80c46f445dc13e115862987c3e9da697b7373.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 1
+--------------------------------------------------------------------------------+
|Selective erase of a line spares protected text                                 |
|                                                                                |
|Labels and "(required)" were written protected, answers unprotected;            |
|then only row 6 was selectively erased. Row 7 must keep its answer.             |
|                                                                                |
|Name:                        (required)                                         |
|City: London                                                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/decsel-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsel-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsel-skips-protected-cells#to-end` ✅, `dec-vt220/erase/decsel-skips-protected-cells#from-start` ✅, `dec-vt220/erase/decsel-skips-protected-cells#whole-line` ✅, `dec-vt220/erase/decsel-skips-protected-cells#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-ed-and-el-ignore-protection"></a>

## ✅ Ordinary erasing removes protected text too

Protecting text only shields it from the special "selective" erase. The ordinary erase-line and erase-screen commands must still remove everything, protected or not, so a program can always wipe the screen clean.

**What you should see:** Rows 6 and 8 held protected text. Row 6 was erased with an ordinary erase-line and everything from row 8 down with an ordinary erase-screen; both must be empty now, and only the title and the explanation remain. If you can read "PROTECTED TEXT" on row 6 or row 8, the terminal let the protection block an ordinary erase.

![Ordinary erasing removes protected text too on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d7/d7afa35f97dc1a031957c0fe16df6cf6addfce57dd8867d36b51752b2d4ae62b.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|Ordinary erasing removes protected text too                                     |
|                                                                                |
|Rows 6 and 8 held protected text. Row 6 got an ordinary erase-line and          |
|row 8 onwards an ordinary erase-screen: both rows must now be empty.            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/ed-and-el-ignore-protection/README.md)

<sub>`dec-vt220/erase/ed-and-el-ignore-protection` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ed-and-el-ignore-protection#el` ✅, `dec-vt220/erase/ed-and-el-ignore-protection#ed` ✅, `dec-vt220/erase/ed-and-el-ignore-protection#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsc-saves-protection-state"></a>

## ✅ Saving the cursor also saves whether new text is protected

When a program saves the cursor, the terminal also remembers whether text written next should be protected from selective erasing. Restoring the cursor brings that setting back, so a routine that saves the cursor, writes something elsewhere and restores it does not change how the main program's text is protected.

**What you should see:** Two words were written after restoring a saved cursor: KEPT on row 6, where protection was on when the cursor was saved, and "gone" on row 8, where it was off. After a selective erase of both rows, row 6 must still read KEPT and row 8 must be empty. If KEPT vanished, restoring the cursor did not bring protection back; if "gone" is still there, restoring the cursor left protection switched on.

![Saving the cursor also saves whether new text is protected on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/85/85c99480a89e8824f197f90da2bc23933624d22191a4f89679f0518275c3fb77.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|Saving the cursor also saves whether new text is protected                      |
|                                                                                |
|KEPT was written after restoring a cursor saved with protection on,             |
|"gone" after one saved with it off. Rows 6 and 8 were then selectively          |
|erased: KEPT must stay and row 8 must be empty.                                 |
|KEPT                                                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/decsc-saves-protection-state/README.md)

<sub>`dec-vt220/erase/decsc-saves-protection-state` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsc-saves-protection-state#protection-restored` ✅, `dec-vt220/erase/decsc-saves-protection-state#erasable-restored` ✅, `dec-vt220/erase/decsc-saves-protection-state#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-selective-erase-leaves-cursor-in-place"></a>

## ✅ Selective erasing leaves the cursor where it is

Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards.

**What you should see:** The cursor was put on the dot after "cursor here -&gt;" in row 6, and the rest of the line and then the rest of the screen were selectively erased. A \* was written afterwards and should cover the dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 6, column 40". A terminal whose erase moved the cursor puts the \* somewhere else and answers a different position.

![Selective erasing leaves the cursor where it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/10/1055f02c9ee18283171005dad587c6e3b771fc1d5fedb76f5df1335b2a5ae05e.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Selective erasing leaves the cursor where it is                                 |
|                                                                                |
|The cursor was put on the dot below; the rest of the line and the rest          |
|of the screen were selectively erased; then a * was written.                    |
|                                                                                |
|                       cursor here ->  *                                        |
|                                                                                |
|After the erases the terminal was asked where the cursor is.                    |
|Correct answer:      row 6, column 40                                           |
|Terminal answered:   row 6, column 40                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/selective-erase-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/erase/selective-erase-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/selective-erase-leaves-cursor-in-place#decsed` ✅, `dec-vt220/erase/selective-erase-leaves-cursor-in-place#decsel` ✅, `dec-vt220/erase/selective-erase-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-ech-leaves-cursor-in-place"></a>

## ✅ Erasing a few characters leaves the cursor where it is

A program can blank out a few characters starting at the cursor, for example to clear the old contents of a short field before typing new ones. The cursor must stay at the start of the blanked area, so the new text goes where the old one was.

**What you should see:** Row 6 held 0123456789ABCDEF. The cursor was put on the 4, four characters were erased, and then a \* was written. Row 6 must read 0123\*   89ABCDEF: the \* sits where the 4 was, followed by three blanks. After the \* was written the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 6", just after the \*. A terminal that moved the cursor past the erased characters shows 0123    \*9ABCDEF and answers column 10.

![Erasing a few characters leaves the cursor where it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/7b/7b9983c7c2c0bb060ede81e39f8dafb97a96d62043d15928e1cac9d0df511081.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Erasing a few characters leaves the cursor where it is                          |
|                                                                                |
|Row 6 held 0123456789ABCDEF. Four characters were erased starting at            |
|the 4, then a * was written. Row 6 must read 0123*   89ABCDEF.                  |
|                                                                                |
|0123*   89ABCDEF                                                                |
|                                                                                |
|Correct answer:      row 6, column 6                                            |
|Terminal answered:   row 6, column 6                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/ech-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/erase/ech-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ech-leaves-cursor-in-place#cursor` ✅, `dec-vt220/erase/ech-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-ech-zero-parameter-erases-one"></a>

## ✅ Erasing "zero" characters erases one

When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. Programs that compute the count and sometimes produce a zero rely on this being consistent.

**What you should see:** Row 6 held 0123456789. The cursor was put on the 4 and an erase of "0" characters was sent. Row 6 must read 0123 56789: exactly one blank where the 4 was. A terminal that takes zero literally leaves 0123456789 unchanged; one that misreads it may erase more.

![Erasing "zero" characters erases one on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0c/0c6d95121c860b1c928e876f00f55acdde3ed0d292709159f3f7262206a23428.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 1
+--------------------------------------------------------------------------------+
|Erasing "zero" characters erases one                                            |
|                                                                                |
|Row 6 held 0123456789. With the cursor on the 4, an erase of zero               |
|characters was sent. Row 6 must read 0123 56789.                                |
|                                                                                |
|0123 56789                                                                      |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/ech-zero-parameter-erases-one/README.md)

<sub>`dec-vt220/erase/ech-zero-parameter-erases-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ech-zero-parameter-erases-one#zero` ✅, `dec-vt220/erase/ech-zero-parameter-erases-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-keyboard-decudk-invokes-loaded-string"></a>

## ❌ A loaded Shift-function key sends its text

The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. Only one unlocked key definition is tested, not the whole programmable keyboard.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![A loaded Shift-function key sends its text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/8d/8d0c8880aa93612bd8fd3fb2d279e7210c0160806fcdabba9aedac4524a0a017.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 5, column 47
+--------------------------------------------------------------------------------+
|A loaded Shift-function key sends its text                                      |
|                                                                                |
|Gesture: Shift-F6 after loading UDK                                             |
|Expected escaped bytes: U D K                                                   |
|Observed escaped bytes: ESC [ 1 7 ; 2 ~ (fail)                                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *scored*: expected the terminal to send `U D K`; it sent `ESC [ 1 7 ; 2 ~`
- Test *demo*: expected the terminal to send `U D K`; it sent `ESC [ 1 7 ; 2 ~`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/keyboard/decudk-invokes-loaded-string/README.md)

<sub>`dec-vt220/keyboard/decudk-invokes-loaded-string` · status verified-provisional · tests `dec-vt220/keyboard/decudk-invokes-loaded-string#scored` ❌, `dec-vt220/keyboard/decudk-invokes-loaded-string#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Exact check for test `dec-vt220/keyboard/decudk-invokes-loaded-string#scored`: expected `(:INPUT (:BYTES 85 68 75))`; input bytes `ESC [ 1 7 ; 2 ~ (fail) [hex: 1B 5B 31 37 3B 32 7E] (gui)`
- Exact check for test `dec-vt220/keyboard/decudk-invokes-loaded-string#demo`: expected `(:INPUT (:BYTES 85 68 75))`; input bytes `ESC [ 1 7 ; 2 ~ (fail) [hex: 1B 5B 31 37 3B 32 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ❌ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/b4/b4d8c077e063474cc8e4b9898cc1861be5bd47429e115c249230ed614141552e.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 1
+--------------------------------------------------------------------------------+
|Choosing a compatibility level also tidies up the terminal                      |
|                                                                                |
|Rows 5-10 became a scrolling region counted from its top; then the              |
|terminal was told to switch to its own compatibility level.                     |
|This sentence is on row 6 and must not move.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|A                                                                               |
|B                                                                               |
|. <- B covers this dot: a line feed from row 10 must not scroll                 |
|. <- A covers this dot: row 12 counts from the top of the screen                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 6, column 1
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 6, column 2

5 behaviours on this card rely on this one and were not scored: [Asking for a compatibility level that does not exist changes nothing](#dec-vt220-level-decscl-ignores-unsupported-level), [In VT100 mode the soft reset is ignored](#dec-vt220-level-decstr-ignored-at-level-one), [Imitating a VT100 does not change what the terminal says it is](#dec-vt320-level-da1-keeps-level-three-after-decscl), [In VT100 mode the newer questions go unanswered](#dec-vt320-level-decscl-sixty-one-drops-vt300-reports), [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-ignores-unsupported-level"></a>

## ⏸️ Asking for a compatibility level that does not exist changes nothing

If a program asks a terminal for a compatibility level it does not have, the request must be ignored, not half-obeyed: in particular the terminal must not reset its settings. Programs written for newer terminals can then ask for their level without upsetting older ones.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, and the terminal was then asked for compatibility level 69, which no terminal has. Nothing should change: the cursor was then sent to "row 24", which inside the region means its last row, row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2", the position after A counted from the top of the region. A terminal that reset itself puts the A on row 24 instead and answers row 24.

![Asking for a compatibility level that does not exist changes nothing on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/b8/b89ac53beb0c8970ba48f0ff245df0144645d694a9b895c3a3f2c37960035135.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 18, column 1
+--------------------------------------------------------------------------------+
|Asking for a compatibility level that does not exist changes nothing            |
|                                                                                |
|Rows 5-10 became a scrolling region counted from its top; then the              |
|terminal was asked for level 69 and the cursor sent to "row 24".                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|A <- A covers this dot: row 24 inside the region is row 10                      |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Correct answer:      row 6, column 2                                            |
|Terminal answered:   row 6, column 2                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-ignores-unsupported-level/README.md)

<sub>`dec-vt220/level/decscl-ignores-unsupported-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-ignores-unsupported-level#keeps-origin-mode` ⏸️, `dec-vt220/level/decscl-ignores-unsupported-level#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/level/decscl-ignores-unsupported-level#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decstr-ignored-at-level-one"></a>

## ⏸️ In VT100 mode the soft reset is ignored

When a VT220 is told to behave like a VT100, it must also ignore the VT220's own commands, because a real VT100 does not know them. The soft reset is one of them, so in VT100 mode it must change nothing.

**What you should see:** The terminal was switched to VT100 mode, rows 5 to 10 were made a scrolling region with positions counted from its top, and then a soft reset was sent, which a VT100 does not know. The cursor was then sent to "row 24", which inside the region means row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2". A terminal that obeyed the soft reset puts the A on row 24 and answers row 24.

![In VT100 mode the soft reset is ignored on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/1d/1d61107c42a0d423c5c86df9a2dd16fc0f23ff15380e0dad50935ed3ccd726b4.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 18, column 1
+--------------------------------------------------------------------------------+
|In VT100 mode the soft reset is ignored                                         |
|                                                                                |
|VT100 mode on; rows 5-10 became a scrolling region counted from its             |
|top; a soft reset was sent; the cursor was sent to "row 24".                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|A <- A covers this dot: row 24 inside the region is row 10                      |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Correct answer:      row 6, column 2                                            |
|Terminal answered:   row 6, column 2                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decstr-ignored-at-level-one/README.md)

<sub>`dec-vt220/level/decstr-ignored-at-level-one` · status draft · tests `dec-vt220/level/decstr-ignored-at-level-one#keeps-origin-mode` ⏸️, `dec-vt220/level/decstr-ignored-at-level-one#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/level/decstr-ignored-at-level-one#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-c1-csi-byte-starts-control-sequence"></a>

## ➖ The one-byte form of the command prefix works

Most terminal commands start with the two characters ESC and \[. VT220-class terminals also accept a single special byte that means the same thing, which 8-bit programs use to save a character per command. A terminal with this ability must treat the one-byte form exactly like the two-character one.

**What you should see:** The cursor was moved with the one-byte form of the command prefix to row 6, column 40, and a \* was written there, so it covers the dot after "one-byte jump here -&gt;". The line "Terminal answered:" must match "Correct answer: row 6, column 41", the place after the \*. A terminal that does not accept the one-byte form prints the rest of the command as text, "6;40H", near the top-left, and the \* lands next to it.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt220/level/c1-csi-byte-starts-control-sequence/README.md)

<sub>`dec-vt220/level/c1-csi-byte-starts-control-sequence` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/c1-csi-byte-starts-control-sequence#cup` ➖, `dec-vt220/level/c1-csi-byte-starts-control-sequence#cuf` ➖, `dec-vt220/level/c1-csi-byte-starts-control-sequence#demo` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/level/c1-csi-byte-starts-control-sequence#cup`: requires eight-bit input; subject is configured for UTF-8
- Note from test `dec-vt220/level/c1-csi-byte-starts-control-sequence#cuf`: requires eight-bit input; subject is configured for UTF-8
- Note from test `dec-vt220/level/c1-csi-byte-starts-control-sequence#demo`: requires eight-bit input; subject is configured for UTF-8

</details>

<a id="dec-vt220-level-s7c1t-selects-seven-bit-replies"></a>

## ⏸️ Seven-bit replies use a two-byte command prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its two-byte ESC \[ prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![Seven-bit replies use a two-byte command prefix on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/26/266b48d2a575f45ebeb293ec455c2cb3ebffc572780bd11e0d11957b54d7f19f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|Seven-bit replies use a two-byte command prefix                                 |
|                                                                                |
|Cursor answer requested at row 5, column 17.                                    |
|The scored check also checks the invisible reply prefix.                        |
|                                                                                |
|                                                                                |
|                                                                                |
|Terminal answered: ESC [ 5 ; 1 7 R                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“Eight-bit replies use a one-byte command prefix”](#dec-vt220-level-s8c1t-selects-eight-bit-replies), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/s7c1t-selects-seven-bit-replies/README.md)

<sub>`dec-vt220/level/s7c1t-selects-seven-bit-replies` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/s7c1t-selects-seven-bit-replies#reply-prefix` ⏸️, `dec-vt220/level/s7c1t-selects-seven-bit-replies#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/level/s7c1t-selects-seven-bit-replies#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-s8c1t-selects-eight-bit-replies"></a>

## ❌ Eight-bit replies use a one-byte command prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![Eight-bit replies use a one-byte command prefix on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/bb/bbcfc25385af32d44ae8e864d8c628cf5ecb23ec52ebb2af24f63a50e37fa7fe.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|Eight-bit replies use a one-byte command prefix                                 |
|                                                                                |
|Cursor answer requested at row 5, column 17.                                    |
|The scored check also checks the invisible reply prefix.                        |
|                                                                                |
|                                                                                |
|                                                                                |
|Terminal answered: ESC [ 5 ; 1 7 R                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *reply-prefix*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *demo*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`

One behaviour on this card relies on this one and was not scored: [Seven-bit replies use a two-byte command prefix](#dec-vt220-level-s7c1t-selects-seven-bit-replies).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/s8c1t-selects-eight-bit-replies/README.md)

<sub>`dec-vt220/level/s8c1t-selects-eight-bit-replies` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/s8c1t-selects-eight-bit-replies#reply-prefix` ❌, `dec-vt220/level/s8c1t-selects-eight-bit-replies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/level/s8c1t-selects-eight-bit-replies#reply-prefix`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/s8c1t-selects-eight-bit-replies#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-pc-selects-reply-form"></a>

## ❌ The compatibility command chooses the reply prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![The compatibility command chooses the reply prefix on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/88/88e1b54ab2cc909c18835e46c71487dbc1f8468d8bf170c52ac394bf4c6a0762.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|The compatibility command chooses the reply prefix                              |
|                                                                                |
|Cursor answer requested at row 5, column 17.                                    |
|The scored check also checks the invisible reply prefix.                        |
|                                                                                |
|                                                                                |
|                                                                                |
|Terminal answered: ESC [ 5 ; 1 7 R                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *pc-0*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *pc-2*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *pc-omitted*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *demo*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-pc-selects-reply-form/README.md)

<sub>`dec-vt220/level/decscl-pc-selects-reply-form` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-pc-selects-reply-form#pc-1` ✅, `dec-vt220/level/decscl-pc-selects-reply-form#pc-0` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#pc-2` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#pc-omitted` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-1`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-0`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-2`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-omitted`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-modes-dectcem-is-a-mode"></a>

## ✅ Hiding and showing the cursor

Programs that draw animations, progress bars or full-screen pictures often hide the blinking cursor so it does not flicker around the screen, and show it again when they are done. The terminal keeps a single on/off switch for this.

**What you should see:** There should be no cursor block at the end of the arrow on row 6. On a terminal that can report the switch, "Terminal answered:" must say ?25 is reset, matching "Correct answer". A real VT220 cannot send that report, so an unavailable report does not mean hiding failed. The picture shows whether the cursor is hidden; the scored check only reads the switch.

![Hiding and showing the cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/41/41ed932696a6c02888ad0b256959e666f240dd6aa369c178d30a8a99c898aca5.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 41
+--------------------------------------------------------------------------------+
|Hiding and showing the cursor                                                   |
|                                                                                |
|The cursor was hidden and left at the end of the arrow on row 6.                |
|There must be no cursor block there.                                            |
|                                                                                |
|The cursor is hidden; no block here ->                                          |
|                                                                                |
|Correct answer:      DECRQM says ?25 is reset (2)                               |
|Terminal answered:   DECRQM says ?25 is reset (2)                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/modes/dectcem-is-a-mode/README.md)

<sub>`dec-vt220/modes/dectcem-is-a-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/modes/dectcem-is-a-mode#round-trip` ✅, `dec-vt220/modes/dectcem-is-a-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-modes-decnrcm-is-a-mode"></a>

## ❌ Switching between national and international alphabets

VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. A single switch selects between the two ways of working.

**What you should see:** The terminal was asked to switch to national alphabets. On a terminal that can report this switch, "Terminal answered:" should say ?42 is set, matching "Correct answer". A real VT220 cannot send this report. No alphabet sample is drawn here, so this picture does not demonstrate that any letters changed.

![Switching between national and international alphabets on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/51/513859a395c69fe8dc7441725fdc72155b304478ecac506cd6c7e4289c6c0462.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 1
+--------------------------------------------------------------------------------+
|Switching between national and international alphabets                          |
|                                                                                |
|The switch was set to national alphabets; the terminal was asked about it.      |
|                                                                                |
|                                                                                |
|Correct answer:      DECRQM says ?42 is set (1)                                 |
|Terminal answered:   DECRQM says ?42 is not recognised (0)                      |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *round-trip*: expected the terminal to report mode `?42` as set; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?42` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/modes/decnrcm-is-a-mode/README.md)

<sub>`dec-vt220/modes/decnrcm-is-a-mode` · status draft · tests `dec-vt220/modes/decnrcm-is-a-mode#round-trip` ❌, `dec-vt220/modes/decnrcm-is-a-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Exact check for test `dec-vt220/modes/decnrcm-is-a-mode#round-trip`: expected `(:MODE (:DEC 42) :SET)`; observed `(:MODE (:DEC 42) :NOT-RECOGNISED 0)`
- Exact check for test `dec-vt220/modes/decnrcm-is-a-mode#demo`: expected `(:MODE (:DEC 42) :SET)`; observed `(:MODE (:DEC 42) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-rendering-dectcem-hides-cursor"></a>

## – Hiding the text cursor

The cursor is positioned between two square brackets and switched off. The letters remain; only the cursor should disappear.

**What you should see:** Row 8 reads Cursor target: \[ \]. The blank inside the brackets has no visible cursor block or underline. A mode report alone cannot prove it vanished.

![Hiding the text cursor on libghostty-vt, Ghostty's terminal library (no window) (test scored)](../media/78/78ef4a52425c59919f961a341b7539278f489dbda776ecbdf144fbacd4b8af17.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test scored)</summary>

```
24 rows x 80 columns; cursor at row 8, column 17
+--------------------------------------------------------------------------------+
|Hiding the text cursor                                                          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Cursor target: [ ]                                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

![Hiding the text cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/78/78ef4a52425c59919f961a341b7539278f489dbda776ecbdf144fbacd4b8af17.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 8, column 17
+--------------------------------------------------------------------------------+
|Hiding the text cursor                                                          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|Cursor target: [ ]                                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: This library does not render the terminal display.
- Test *demo*: This library does not render the terminal display.

[Compare with the original](../../library/dec-vt220/rendering/dectcem-hides-cursor/README.md)

<sub>`dec-vt220/rendering/dectcem-hides-cursor` · status draft · tests `dec-vt220/rendering/dectcem-hides-cursor#scored` incomparable, `dec-vt220/rendering/dectcem-hides-cursor#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-rendering-decdld-loads-custom-glyph"></a>

## – Drawing a small downloaded hollow box

A program can supply its own tiny letter shapes. This demo supplies a hollow box and draws it three times, then switches back to ordinary letters. It tests one shape, not a complete downloadable font.

**What you should see:** Row 6 says ASCII: !!! with ordinary exclamation marks. Row 8 says Custom: followed by three hollow rectangular boxes, not exclamation marks. The boxes have seven dot columns and ten dot rows before the emulator scales them to its font. Row 10 says Back to ASCII: !!! with ordinary punctuation again.

![Drawing a small downloaded hollow box on libghostty-vt, Ghostty's terminal library (no window) (test scored)](../media/95/95720c4a74df35d0842d54ee2052b8d700f3eb5e25119533cf4fdb7fd4049ca4.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test scored)</summary>

```
24 rows x 80 columns; cursor at row 10, column 19
+--------------------------------------------------------------------------------+
|Drawing a small downloaded hollow box                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|ASCII: !!!                                                                      |
|                                                                                |
|Custom: !!!                                                                     |
|                                                                                |
|Back to ASCII: !!!                                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

![Drawing a small downloaded hollow box on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/95/95720c4a74df35d0842d54ee2052b8d700f3eb5e25119533cf4fdb7fd4049ca4.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 19
+--------------------------------------------------------------------------------+
|Drawing a small downloaded hollow box                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|ASCII: !!!                                                                      |
|                                                                                |
|Custom: !!!                                                                     |
|                                                                                |
|Back to ASCII: !!!                                                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: This library does not render the terminal display.
- Test *demo*: This library does not render the terminal display.

[Compare with the original](../../library/dec-vt220/rendering/decdld-loads-custom-glyph/README.md)

<sub>`dec-vt220/rendering/decdld-loads-custom-glyph` · status draft · tests `dec-vt220/rendering/decdld-loads-custom-glyph#scored` incomparable, `dec-vt220/rendering/decdld-loads-custom-glyph#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot custom-glyph: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot custom-glyph: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot custom-glyph: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot custom-glyph: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-da2-reply-shape"></a>

## ✅ Asking the terminal for its model number and version

Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. The answer is a short coded reply with a few numbers, which programs use to work around known quirks of particular models.

**What you should see:** The terminal was asked for its model number and version. The line "Terminal answered:" shows its reply character by character: ESC \[ &gt;, at least two numbers separated by ; and a final c, like the example on the line "Correct answer:" (a VT220 sends 1 as its first number and three numbers in all; the version and options vary). "(no answer)", a reply without the &gt;, or one with fewer than two numbers, is a failure.

![Asking the terminal for its model number and version on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/46/46dfc78d962ff055452d3ac00bfa98b0c8661a1e1d1b1eb99e27e972f259df25.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Asking the terminal for its model number and version                            |
|                                                                                |
|The terminal was asked for its model number, version and options.               |
|                                                                                |
|Terminal answered:   ESC [ > 1 ; 0 ; 0 c                                        |
|Correct answer:      ESC [ > 1 ; 1 0 ; 0 c  (VT220 version 1.0)                 |
|                                                                                |
|Any ESC [ > with two or more numbers and a final c is a correct shape;          |
|the first number is the model (1 for a VT220), the second the version.          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reports/da2-reply-shape/README.md)

<sub>`dec-vt220/reports/da2-reply-shape` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/reports/da2-reply-shape#no-parameter` ✅, `dec-vt220/reports/da2-reply-shape#zero-parameter` ✅, `dec-vt220/reports/da2-reply-shape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-printer-status-answered"></a>

## 🚫 Asking whether a printer is attached

A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. The terminal answers with one of three coded replies: ready, not ready, or no printer. (Later DEC terminals that can serve two sessions at once have two more: busy, and in use by the other session.)

**What you should see:** The terminal was asked about its printer. The line "Terminal answered:" must show one of the answers listed under it: ESC \[ ? 1 0 n (ready), ESC \[ ? 1 1 n (not ready) or ESC \[ ? 1 3 n (no printer), or the two-session answers ESC \[ ? 1 8 n and ESC \[ ? 1 9 n; a terminal with no printer port at all would normally say ESC \[ ? 1 3 n. "(no answer)" or anything else is a failure.

![Asking whether a printer is attached on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/a8/a851a5a5427a4617bcb204aae3e2e0e37bebb8d1f2929270b6d242a65427d5fa.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Asking whether a printer is attached                                            |
|                                                                                |
|The terminal was asked about its printer.                                       |
|                                                                                |
|Terminal answered:   (no answer)                                                |
|Correct answer:      ESC [ ? 1 0 n   printer ready, or                          |
|                     ESC [ ? 1 1 n   printer not ready, or                      |
|                     ESC [ ? 1 3 n   no printer, or                             |
|                     ESC [ ? 1 8 n / ESC [ ? 1 9 n   busy (two-session models)  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-printer-status-answered/README.md)

<sub>`dec-vt220/reports/dsr-printer-status-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-printer-status-answered#answered` 🚫, `dec-vt220/reports/dsr-printer-status-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/reports/dsr-printer-status-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-printer-status-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-udk-status-answered"></a>

## 🚫 Asking whether the programmable keys are locked

On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. A program asks first whether the keys are locked, and the terminal answers with one of two coded replies: unlocked or locked.

**What you should see:** The terminal was asked whether its programmable keys are locked. The line "Terminal answered:" must show ESC \[ ? 2 0 n (unlocked) or ESC \[ ? 2 1 n (locked), as listed under it. "(no answer)" or anything else is a failure.

![Asking whether the programmable keys are locked on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ee/ee1ce040313413b9b25902d8aaf4f7baa32360f4733d2a1fffdd06734d321f0f.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 1
+--------------------------------------------------------------------------------+
|Asking whether the programmable keys are locked                                 |
|                                                                                |
|The terminal was asked whether its programmable keys are locked.                |
|                                                                                |
|Terminal answered:   (no answer)                                                |
|Correct answer:      ESC [ ? 2 0 n   keys unlocked, or                          |
|                     ESC [ ? 2 1 n   keys locked                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-udk-status-answered/README.md)

<sub>`dec-vt220/reports/dsr-udk-status-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-udk-status-answered#answered` 🚫, `dec-vt220/reports/dsr-udk-status-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/reports/dsr-udk-status-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-udk-status-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-keyboard-language-answered"></a>

## 🚫 Asking which keyboard language is set

DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. The terminal answers with a coded reply that carries a number for the language, such as 1 for North American or 7 for German.

**What you should see:** The terminal was asked for its keyboard language. The line "Terminal answered:" must start with ESC \[ ? 2 7 ; followed by a language number and end in n, like the example under it (1 is North American); later terminals add more numbers before the n. "(no answer)" or a reply that does not start ESC \[ ? 2 7 is a failure.

![Asking which keyboard language is set on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/5e/5e4e8766cb679aad8f6bbd659c35bd2cb2115b4309153fa5940b1d3302f1b168.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|Asking which keyboard language is set                                           |
|                                                                                |
|The terminal was asked for its keyboard language.                               |
|                                                                                |
|Terminal answered:   (no answer)                                                |
|Correct answer:      ESC [ ? 2 7 ; 1 n   (1 = North American)                   |
|                                                                                |
|This check reads the reply shape, not whether the language number is valid.     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-keyboard-language-answered/README.md)

<sub>`dec-vt220/reports/dsr-keyboard-language-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-keyboard-language-answered#answered` 🚫, `dec-vt220/reports/dsr-keyboard-language-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/reports/dsr-keyboard-language-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-keyboard-language-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-keeps-cursor-position"></a>

## ⏸️ A soft reset does not move the cursor

A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. Unlike a full reset, it must leave the cursor where it was, so a program can tidy up the terminal's settings in the middle of drawing and carry on writing at the same place.

**What you should see:** The cursor was put on the dot after "Soft reset here -&gt;" in row 8, and then the terminal got a soft reset. A \* was written straight after the reset, so it should cover that dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 8, column 41", the place just after the \*. A terminal that sends the cursor home on a soft reset puts the \* in the top-left corner over the first letter of the title, and answers row 1, column 2.

![A soft reset does not move the cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/5d/5d70ad3ac6e12f578ba7594c2d36cf43fc4a5f88b19e1e0057ae8e2a5c626161.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 1
+--------------------------------------------------------------------------------+
|A soft reset does not move the cursor                                           |
|                                                                                |
|The cursor was put on the dot below, then the terminal got a soft reset.        |
|A * was written straight after the reset: it should cover the dot.              |
|                                                                                |
|                                                                                |
|                                                                                |
|                   Soft reset here ->  *                                        |
|                                                                                |
|                                                                                |
|After the * was written, the terminal was asked where the cursor is.            |
|Correct answer:      row 8, column 41                                           |
|Terminal answered:   row 8, column 41                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“A soft reset undoes a scrolling region and relative addressing”](#dec-vt220-reset-decstr-resets-origin-mode-and-margins), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-keeps-cursor-position/README.md)

<sub>`dec-vt220/reset/decstr-keeps-cursor-position` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-keeps-cursor-position#mid-screen` ⏸️, `dec-vt220/reset/decstr-keeps-cursor-position#bottom-right` ⏸️, `dec-vt220/reset/decstr-keeps-cursor-position#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-origin-mode-and-margins"></a>

## ❌ A soft reset undoes a scrolling region and relative addressing

Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. A soft reset must undo both, so the next program finds the whole screen scrolling and row numbers counted from the top of the screen.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal got a soft reset. The A covers the dot at the start of row 12 (counted from the top of the screen), and the B covers the dot at the start of row 11, because a line feed from row 10 simply moved down. The sentence on row 6 has not moved. If origin mode survived, the A lands on row 10 instead; if the scrolling region survived, the line feed scrolls rows 5 to 10 up, the sentence moves to row 5 and the B ends up on row 10.

![A soft reset undoes a scrolling region and relative addressing on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ea/ea3b96db352ced8389d5d10cf519890299afedb9e1493038d9852d862dcd1f3d.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 1
+--------------------------------------------------------------------------------+
|A soft reset undoes a scrolling region and relative addressing                  |
|                                                                                |
|Rows 5-10 became a scrolling region counted from its top; then a soft reset.    |
|                                                                                |
|This sentence is on row 6 and must not move.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|A                                                                               |
|B                                                                               |
|. <- B covers this dot: a line feed from row 10 must not scroll                 |
|. <- A covers this dot: row 12 counts from the top of the screen                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 6, column 1
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 6, column 2

One behaviour on this card relies on this one and was not scored: [A soft reset does not move the cursor](#dec-vt220-reset-decstr-keeps-cursor-position).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-origin-mode-and-margins/README.md)

<sub>`dec-vt220/reset/decstr-resets-origin-mode-and-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-resets-origin-mode-and-margins#origin-mode` ❌, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#margins` ❌, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-turns-autowrap-off"></a>

## ❌ A soft reset turns automatic wrapping off

With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. DEC's terminals switch wrapping off on a soft reset, so a program that wants wrapping after a soft reset has to turn it back on.

**What you should see:** After the soft reset, the letters ABCDE were written starting in column 77 of row 5. With wrapping off, the row ends in ABCE: D and then E both land in the last column, E on top of D, and the dot at the start of row 6 stays visible. A terminal that leaves wrapping on shows ABCD at the end of row 5 and puts the E over the dot on row 6.

![A soft reset turns automatic wrapping off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/0e/0e60f1c1b942638a48292d44b425b221698c5585c256040e55797085ea760b70.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 1
+--------------------------------------------------------------------------------+
|A soft reset turns automatic wrapping off                                       |
|                                                                                |
|Wrapping was on; after a soft reset ABCDE was written from column 77.           |
|                                                                                |
|With wrapping off this row ends ABCE, at the far right ->                   ABCD|
|E <- this dot stays: E must not wrap onto this row                              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *last-column-overwrites*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 2
- Test *demo*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-turns-autowrap-off/README.md)

<sub>`dec-vt220/reset/decstr-turns-autowrap-off` · status draft · tests `dec-vt220/reset/decstr-turns-autowrap-off#last-column-overwrites` ❌, `dec-vt220/reset/decstr-turns-autowrap-off#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-insert-mode"></a>

## ❌ A soft reset switches typing over back on

In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. A soft reset must put the terminal back into replace mode, or every later program would scramble its lines by pushing old text along.

**What you should see:** Row 7 first held 0123456789. Insert mode was turned on, the terminal got a soft reset, and ABC was written at the start of row 7. Row 7 must read ABC3456789: the letters replaced 0, 1 and 2. If insert mode survived the reset, the row reads ABC0123456789 instead.

![A soft reset switches typing over back on on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/82/822207b924885e6653cb0b56c037648bab36b276debd8a005071dc9649664cbf.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|A soft reset switches typing over back on                                       |
|                                                                                |
|Row 7 held 0123456789. Insert mode was turned on, then a soft reset,            |
|then ABC was written at the start of row 7.                                     |
|                                                                                |
|                                                                                |
|ABC0123456789                                                                   |
|                                                                                |
|Row 7 must read ABC3456789 (insert mode would give ABC0123456789).              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *overwrites*: expected row 3 to read “Xbcd”; row 3 read “Xabcd”
- Test *demo*: expected row 7 to read “ABC3456789”; row 7 read “ABC0123456789”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-insert-mode/README.md)

<sub>`dec-vt220/reset/decstr-resets-insert-mode` · status draft · tests `dec-vt220/reset/decstr-resets-insert-mode#overwrites` ❌, `dec-vt220/reset/decstr-resets-insert-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-character-attributes"></a>

## ❌ A soft reset makes new text plain and erasable again

Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. A soft reset must switch both off, so text written after it looks plain and can be erased.

**What you should see:** The word BLINKING on row 14 was written before the soft reset and flashes on and off. Row 6, written after the reset, reads "This line must be plain, not in reverse video." in ordinary, steady characters. Row 8 has been selectively erased and is empty. The reset must clear styles for new text, not change the blinking text already drawn.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![A soft reset makes new text plain and erasable again on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/a9/a919b9a30f0884db14d76a30980181368e52e61e579f2f602f4d85fbd0facd4a.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 13, column 1
+--------------------------------------------------------------------------------+
|A soft reset makes new text plain and erasable again                            |
|                                                                                |
|Bold, underline, blink, reverse and erase protection were switched on,          |
|then a soft reset; everything written after it is plain and erasable.           |
|                                                                                |
|This line must be plain, not in reverse video.                                  |
|                                                                                |
|This text must be erased by the selective erase.                                |
|                                                                                |
|Row 8 held text written after the reset; it was selectively erased              |
|and must be empty.                                                              |
|                                                                                |
|                                                                                |
|BLINKING                                                                        |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *protection*: expected the cell at row 3, column 1 to hold an empty cell; the cell at row 3, column 1 held “a”; expected the cell at row 3, column 2 to hold an empty cell; the cell at row 3, column 2 held “b”; expected the cell at row 3, column 3 to hold an empty cell; the cell at row 3, column 3 held “c”
- Test *rendition*: expected the cell at row 3, column 1 to hold “R”; the cell at row 3, column 1 held “R”
- Test *demo*: expected row 8 to read “”; row 8 read “This text must be erased by the selective erase.”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-attributes/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-attributes` · status draft · tests `dec-vt220/reset/decstr-resets-character-attributes#protection` ❌, `dec-vt220/reset/decstr-resets-character-attributes#rendition` ❌, `dec-vt220/reset/decstr-resets-character-attributes#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/reset/decstr-resets-character-attributes#rendition`: Readback: screen checksum (DECRQCRA) read through libghostty-vt's cell attributes; Readback: screen checksum (DECRQCRA) read through libghostty-vt's cell attributes; Readback: screen grid attributes
- Note from test `dec-vt220/reset/decstr-resets-character-attributes#demo`: No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="dec-vt220-reset-decstr-resets-saved-cursor"></a>

## ❌ A soft reset forgets a saved cursor position

A program can save the cursor position and later jump back to it. A soft reset must forget the saved position, so a later "jump back" goes to the top-left corner instead of to a place some earlier program chose.

**What you should see:** The cursor position was saved on the dot after "saved here -&gt;" in row 5, the terminal got a soft reset, and then the cursor was told to go back to the saved position. It should go to the top-left corner. The line "Terminal answered:" must match the line above it, "Correct answer: row 1, column 1". A terminal that kept the saved position answers row 5, column 30.

![A soft reset forgets a saved cursor position on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/cd/cd01a004da0af4951139a39961368e8cfd5130b0cb93f9f6642055bc4bd6f39a.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 13, column 1
+--------------------------------------------------------------------------------+
|A soft reset forgets a saved cursor position                                    |
|                                                                                |
|The cursor position was saved on the dot below, then a soft reset;              |
|after it the cursor was told to go back to the saved position.                  |
|             saved here ->   .                                                  |
|                                                                                |
|                                                                                |
|It should go to the top-left corner, as if nothing had been saved.              |
|                                                                                |
|Correct answer:      row 1, column 1                                            |
|Terminal answered:   row 5, column 30                                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *restore-goes-home*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 10
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-saved-cursor/README.md)

<sub>`dec-vt220/reset/decstr-resets-saved-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-resets-saved-cursor#restore-goes-home` ❌, `dec-vt220/reset/decstr-resets-saved-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-character-sets"></a>

## ❌ A soft reset brings back ordinary letters

Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. A soft reset must switch back to the ordinary alphabet, or a program that crashed while drawing boxes would leave every later letter turned into lines.

**What you should see:** Row 2 contains a small box top: the letters lqqk as they look while the line-drawing alphabet is on, before any reset. Rows 4 and 5 must both show the plain letters lqqk. Row 4 was typed after a soft reset that followed redefining the normal alphabet; row 5 after another soft reset that followed switching to a second alphabet. A terminal that keeps the line-drawing alphabet draws box pieces on row 4 or row 5 instead.

![A soft reset brings back ordinary letters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/c1/c14ffca4365f5460c6e74f8675359c611dc796e7e0c05e367e43a78da74c42c3.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 5, column 5
+--------------------------------------------------------------------------------+
|A soft reset brings back ordinary letters                                       |
|With line drawing on, lqqk draws ┌──┐. Rows 4 and 5: lqqk typed after a reset.  |
|                                                                                |
|┌──┐                                                                            |
|┌──┐                                                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *g0-designation*: expected row 3 to read “qx”; row 3 read “─│”
- Test *locking-shift*: expected row 3 to read “qx”; row 3 read “─│”
- Test *designation-and-shift*: expected row 8 to read “lqqk”; row 8 read “┌──┐”; expected row 9 to read “lqqk”; row 9 read “┌──┐”
- Test *demo*: expected row 4 to read “lqqk”; row 4 read “┌──┐”; expected row 5 to read “lqqk”; row 5 read “┌──┐”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-sets` · status draft · tests `dec-vt220/reset/decstr-resets-character-sets#g0-designation` ❌, `dec-vt220/reset/decstr-resets-character-sets#locking-shift` ❌, `dec-vt220/reset/decstr-resets-character-sets#designation-and-shift` ❌, `dec-vt220/reset/decstr-resets-character-sets#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt220/reset/decstr-resets-character-sets#g0-designation`: Readback: screen grid
- Note from test `dec-vt220/reset/decstr-resets-character-sets#locking-shift`: Readback: screen grid
- Note from test `dec-vt220/reset/decstr-resets-character-sets#designation-and-shift`: Readback: screen grid
- Note from test `dec-vt220/reset/decstr-resets-character-sets#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-keyboard-decnkm-selects-keypad-encoding"></a>

## ❌ Two ways to switch the keypad

The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. Four trials compare the mode commands and the older commands using actual keypad keys.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Two ways to switch the keypad on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/f1/f1ef7c731e7126d98a4c17f9094e19c29eb1d1cfa4449e3236edf7ab8e0f09f9.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 17, column 62
+--------------------------------------------------------------------------------+
|Two ways to switch the keypad                                                   |
|                                                                                |
|Gesture: KP-1 after mode set                                                    |
|Expected escaped bytes: ESC O q                                                 |
|Observed escaped bytes: 1 (fail)                                                |
|                                                                                |
|Gesture: KP-ENTER after mode reset                                              |
|Expected escaped bytes: 0x0D                                                    |
|Observed escaped bytes: (not checked: an earlier step failed)                   |
|                                                                                |
|Gesture: KP-ENTER after ESC =                                                   |
|Expected escaped bytes: ESC O M                                                 |
|Observed escaped bytes: (not checked: an earlier step failed)                   |
|                                                                                |
|Gesture: KP-1 after ESC >                                                       |
|Expected escaped bytes: 1                                                       |
|Observed escaped bytes: (not checked: an earlier step failed)                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *scored*: expected the terminal to send `ESC O q`; it sent `1`
- Test *demo*: expected the terminal to send `ESC O q`; it sent `1`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/keyboard/decnkm-selects-keypad-encoding/README.md)

<sub>`dec-vt320/keyboard/decnkm-selects-keypad-encoding` · status draft · tests `dec-vt320/keyboard/decnkm-selects-keypad-encoding#scored` ❌, `dec-vt320/keyboard/decnkm-selects-keypad-encoding#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Exact check for test `dec-vt320/keyboard/decnkm-selects-keypad-encoding#scored`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `1 (fail) [hex: 31] (gui)`
- Exact check for test `dec-vt320/keyboard/decnkm-selects-keypad-encoding#demo`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `1 (fail) [hex: 31] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-level-da1-keeps-level-three-after-decscl"></a>

## ⏸️ Imitating a VT100 does not change what the terminal says it is

A VT320 can be told to behave like the older VT100, so that old programs work on it. When asked what kind of terminal it is, it should still give its own identity, Level 3, because the answer describes what the terminal can do, not the mode it happens to be in; a program that wants the current mode asks a different question.

**What you should see:** The terminal was told to behave like a VT100 and then asked what kind of device it is. The line "Terminal answered:" must start ESC \[ ? 6 3, like the correct answer above it; the numbers after 63 list optional features and may differ. An answer starting ESC \[ ? 1 ; or ESC \[ ? 6 1 means the terminal changed its identity with the mode; "(no answer)" means it did not reply.

![Imitating a VT100 does not change what the terminal says it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/3b/3b17b260bf85d284ca729f8d581ce2709c06be1ac782dea81589432cd3cd7ed8.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Imitating a VT100 does not change what the terminal says it is                  |
|                                                                                |
|The terminal was told to behave like a VT100, then asked what kind of           |
|device it is. 63 means a Level 3 (VT300-series) terminal.                       |
|                                                                                |
|Correct answer:      ESC [ ? 6 3 ; ... c                                        |
|Terminal answered:   ESC [ ? 6 2 ; 2 2 c                                        |
|                                                                                |
|The terminal's answer should start with ESC [ ? 6 3; the numbers after it       |
|list optional features and may differ.                                          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/level/da1-keeps-level-three-after-decscl/README.md)

<sub>`dec-vt320/level/da1-keeps-level-three-after-decscl` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/level/da1-keeps-level-three-after-decscl#vt100-mode` ⏸️, `dec-vt320/level/da1-keeps-level-three-after-decscl#back-to-level-three` ⏸️, `dec-vt320/level/da1-keeps-level-three-after-decscl#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/level/da1-keeps-level-three-after-decscl#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-level-decscl-sixty-one-drops-vt300-reports"></a>

## ⏸️ In VT100 mode the newer questions go unanswered

When a VT320 is told to behave like a VT100, it should act like one, including not answering questions a VT100 never knew, such as "is this switch on?" or "give me the full cursor report". Old programs written for the VT100 can then run on it unchanged, and the absence of an answer tells newer programs which mode is in force.

**What you should see:** The terminal was told to behave like a VT100, then asked for the full cursor report and whether automatic wrapping is on. Both "Terminal answered:" lines must read "(no answer)", like the correct answers above them. A reply spelled out on either line means the terminal still answers a question that only exists outside VT100 mode. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![In VT100 mode the newer questions go unanswered on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/84/84b9a952e8bfa7bd16e24d517a209cad6b7ff39eeb2bc5e046052b94646b39c5.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 17, column 1
+--------------------------------------------------------------------------------+
|In VT100 mode the newer questions go unanswered                                 |
|                                                                                |
|The terminal was told to behave like a VT100, then asked for its full           |
|cursor report, which a VT100 does not have.                                     |
|                                                                                |
|Correct answer:      (no answer)                                                |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|Then it was asked whether automatic wrapping is on, which a VT100 cannot        |
|answer either.                                                                  |
|                                                                                |
|Correct answer:      (no answer)                                                |
|Terminal answered:   ESC [ ? 7 ; 1 $ y                                          |
|                                                                                |
|Each "Terminal answered" line should match the line above it.                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/level/decscl-sixty-one-drops-vt300-reports/README.md)

<sub>`dec-vt320/level/decscl-sixty-one-drops-vt300-reports` · status draft · tests `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqpsr` ⏸️, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqm-dec` ⏸️, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqm-ansi` ⏸️, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-ansi-mode-reports-set-or-reset"></a>

## 🚫 Asking whether a standard switch is on or off

Terminals have on/off switches called modes; insert mode, for example, makes new text push the rest of the line to the right instead of writing over it. A program can ask whether such a switch is on, so that it can change it for a while and afterwards put it back exactly as it found it.

**What you should see:** Insert mode (switch number 4) was switched on and the terminal was asked about it: the line "Terminal answered:" must match the line above it, "Correct answer: DECRQM says 4 is set (1)". Then it was switched off and asked about again, and the second pair of lines must match too, ending in "reset (2)". A terminal that reports the wrong state shows the other word and number; "(no answer)" means it did not answer the question at all. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether a standard switch is on or off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/3d/3dd3df4b18e9802cb67034d8ca8ca4d9ab34612758fd7bddd8deaa67fd9a1808.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 17, column 1
+--------------------------------------------------------------------------------+
|Asking whether a standard switch is on or off                                   |
|                                                                                |
|Insert mode (switch number 4) was switched on, then the terminal was asked      |
|about it. 1 means on.                                                           |
|                                                                                |
|Correct answer:      DECRQM says 4 is set (1)                                   |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|Insert mode was switched off again and the terminal was asked once more.        |
|2 means off.                                                                    |
|                                                                                |
|Correct answer:      DECRQM says 4 is reset (2)                                 |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|Each "Terminal answered" line should match the line above it.                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *irm*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *lnm*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#irm` 🚫, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#lnm` 🚫, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#irm`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#lnm`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset"></a>

## ✅ Asking whether one of DEC's own switches is on or off

Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. A program can ask whether each is on, so that it can restore the terminal exactly as it found it when it finishes.

**What you should see:** Automatic wrapping (DEC switch number 7) was switched off and the terminal was asked about it: the line "Terminal answered:" must match "Correct answer: DECRQM says ?7 is reset (2)" above it. Then wrapping was switched back on and the second pair of lines must match, ending in "set (1)". The wrong word or number means the terminal reports the switch wrongly; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether one of DEC's own switches is on or off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/89/89a53d2cb7b5ca2782ac52ce3a5d71e835dc6e0297d430aa9ec6b23b159f7275.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 17, column 1
+--------------------------------------------------------------------------------+
|Asking whether one of DEC's own switches is on or off                           |
|                                                                                |
|Automatic wrapping (DEC switch number 7) was switched off, then the             |
|terminal was asked about it. 2 means off.                                       |
|                                                                                |
|Correct answer:      DECRQM says ?7 is reset (2)                                |
|Terminal answered:   DECRQM says ?7 is reset (2)                                |
|                                                                                |
|Wrapping was switched back on and the terminal was asked once more.             |
|1 means on.                                                                     |
|                                                                                |
|Correct answer:      DECRQM says ?7 is set (1)                                  |
|Terminal answered:   DECRQM says ?7 is set (1)                                  |
|                                                                                |
|Each "Terminal answered" line should match the line above it.                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decom` ✅, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decawm` ✅, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-unknown-mode-answers-zero"></a>

## 🚫 Asking about a switch the terminal does not have

When a program asks about a switch the terminal has never heard of, the terminal should still answer, saying it does not know that switch. Programs use this to find out which switches exist, and a terminal that stays silent leaves them waiting for an answer that never comes.

**What you should see:** The terminal was asked about standard switch number 99 and DEC switch number 9999, neither of which exists. Each "Terminal answered:" line must match the line above it, ending in "not recognised (0)". "(no answer)" means the terminal ignored the question; any other word means it claimed to know a switch that does not exist. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking about a switch the terminal does not have on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/d1/d1d75a39f0b42e5ec3086f5e79cf24c021210e2ee4d32cb8c4af6149c36518b4.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 16, column 1
+--------------------------------------------------------------------------------+
|Asking about a switch the terminal does not have                                |
|                                                                                |
|The terminal was asked about standard switch 99, which does not exist.          |
|0 means "I do not know this switch".                                            |
|                                                                                |
|Correct answer:      DECRQM says 99 is not recognised (0)                       |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|Then it was asked about DEC switch 9999, which does not exist either.           |
|                                                                                |
|Correct answer:      DECRQM says ?9999 is not recognised (0)                    |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|Each "Terminal answered" line should match the line above it.                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *ansi*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-unknown-mode-answers-zero/README.md)

<sub>`dec-vt320/reports/decrqm-unknown-mode-answers-zero` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-unknown-mode-answers-zero#ansi` 🚫, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#dec` ✅, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/decrqm-unknown-mode-answers-zero#ansi`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-unknown-mode-answers-zero#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-hem-answers-permanently-reset"></a>

## 🚫 A switch the terminal cannot turn on says it is fixed off

Some standard switches describe features a terminal does not have. Asked about such a switch, the terminal should say it is off and cannot be turned on, rather than just "off", so a program knows there is no point trying. The VT320 answers this way for switch number 10, which would change the direction in which inserted characters push the rest of the line.

**What you should see:** The terminal was asked about standard switch 10, then told to turn it on and asked again. Both "Terminal answered:" lines must match the lines above them, ending in "permanently reset (4)". "reset (2)" means the terminal does not say the switch is fixed; "set (1)" means it claims to have turned on a feature the VT320 does not have; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![A switch the terminal cannot turn on says it is fixed off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ac/ac285f09b35d2a2491b81bee0202f2e616873404620a228f75fe42b23816bdf1.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 16, column 1
+--------------------------------------------------------------------------------+
|A switch the terminal cannot turn on says it is fixed off                       |
|                                                                                |
|The terminal was asked about standard switch 10. 4 means "off, and it           |
|cannot be turned on".                                                           |
|                                                                                |
|Correct answer:      DECRQM says 10 is permanently reset (4)                    |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|Then it was told to turn switch 10 on, and asked again.                         |
|                                                                                |
|Correct answer:      DECRQM says 10 is permanently reset (4)                    |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|Each "Terminal answered" line should match the line above it.                   |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *asked*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *after-set*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-hem-answers-permanently-reset/README.md)

<sub>`dec-vt320/reports/decrqm-hem-answers-permanently-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-hem-answers-permanently-reset#asked` 🚫, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#after-set` 🚫, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#asked`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#after-set`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-top-and-bottom-margins"></a>

## ✅ Asking where the scrolling area is

A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. It can also ask the terminal where that area currently is, which lets it borrow the screen, change the area, and put it back afterwards.

**What you should see:** The scrolling area was set to rows 6 to 12, shown by the bracket on the right, and the terminal was asked where it is: the line "Terminal answered:" must start with "DECRQSS "r" answered "6;12r"", like the correct answer above it (a "(flag …)" number after it is not part of this check). Other numbers mean the terminal reports the wrong area; "answered nothing" or "(no answer)" means it did not report it.

![Asking where the scrolling area is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/c0/c01166b743c34d6ac823662ce9a7969d785da19bf364b26358ca602095b6173a.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 19, column 1
+--------------------------------------------------------------------------------+
|Asking where the scrolling area is                                              |
|                                                                                |
|The scrolling area was set to rows 6 to 12 (the bracket on the right),          |
|then the terminal was asked where it is.                                        |
|                                                                                |
|                                                           +- row 6, top        |
|                                                           |                    |
|                                                           |                    |
|                                                           |  scrolling         |
|                                                           |  area              |
|                                                           |                    |
|                                                           +- row 12, bottom    |
|                                                                                |
|Correct answer:      DECRQSS "r" answered "6;12r"                               |
|Terminal answered:   DECRQSS "r" answered "6;12r" (flag 1)                      |
|                                                                                |
|The terminal's answer should start the same way as the correct answer.          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-top-and-bottom-margins/README.md)

<sub>`dec-vt320/reports/decrqss-reports-top-and-bottom-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#three-to-ten` ✅, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#five-to-twenty` ✅, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-graphic-rendition"></a>

## ✅ Asking which text style is switched on

Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. A program can ask which styles are on at the moment, so that it can write something in its own style and then return to the one that was in use.

**What you should see:** The word "Sample" is written bold, underlined and in reverse colours, and the terminal was asked which styles were on while it was written. The line "Terminal answered:" must name the same numbers as the correct answer above it, 0, 1, 4 and 7, in any order (a "(flag …)" number after it is not part of this check). Missing or extra numbers mean the terminal reports styles wrongly; "answered nothing" or "(no answer)" means it did not report them.

![Asking which text style is switched on on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/df/dffc88eaebf42bfcc9cbdfcbae5d7cc554e32bc2f16ac97a82c691f677c67980.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 13, column 1
+--------------------------------------------------------------------------------+
|Asking which text style is switched on                                          |
|                                                                                |
|Bold (1), underline (4) and reverse colours (7) were switched on, the           |
|word below was written, and the terminal was asked which styles were on.        |
|                                                                                |
|Correct answer:      DECRQSS "m" answered "0;1;4;7m"                            |
|Terminal answered:   DECRQSS "m" answered "0;1;4;7m" (flag 1)                   |
|                                                                                |
|The terminal's answer should list the same numbers, in any order.               |
|                                                                                |
|Written in those styles: Sample                                                 |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/decrqss-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-graphic-rendition#bold-underline-reverse` ✅, `dec-vt320/reports/decrqss-reports-graphic-rendition#blink` ✅, `dec-vt320/reports/decrqss-reports-graphic-rendition#normal` ✅, `dec-vt320/reports/decrqss-reports-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-conformance-level"></a>

## ⏸️ Asking which terminal generation the terminal is imitating

A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. Asking which one is in force tells the program which features it can use right now, because the answer to "what kind of terminal are you" names only the newest generation the terminal is capable of.

**What you should see:** The terminal was switched to VT300 behaviour with 7-bit replies, then asked which level is in force. The line "Terminal answered:" must start with "DECRQSS "\\"p" answered "63;1\\"p"", like the correct answer above it: 63 is Level 3 and 1 means 7-bit replies (a "(flag …)" number after it is not part of this check). A different first number means the terminal reports another level; "answered nothing" or "(no answer)" means it did not report it.

![Asking which terminal generation the terminal is imitating on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/dc/dca9051694afcde858aeadc1ba354f62e24ec0e6691215f913c8a2c06aee2c26.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Asking which terminal generation the terminal is imitating                      |
|                                                                                |
|The terminal was told to behave as a VT300-series terminal (Level 3) and to     |
|send 7-bit replies, then asked which level is in force.                         |
|                                                                                |
|Correct answer:      DECRQSS "\"p" answered "63;1\"p"                           |
|Terminal answered:   DECRQSS "\"p" answered nothing (flag 0)                    |
|                                                                                |
|63 means Level 3 and 1 means 7-bit replies. The terminal's answer should        |
|start the same way as the correct answer.                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-conformance-level/README.md)

<sub>`dec-vt320/reports/decrqss-reports-conformance-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit` ⏸️, `dec-vt320/reports/decrqss-reports-conformance-level#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#demo`: DECRQSS cannot report this setting; reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-character-protection"></a>

## 🚫 Asking whether new text is protected from erasing

A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. The program can ask whether that protection is switched on for the text it writes next.

**What you should see:** Protection was switched on and the terminal was asked about it: the line "Terminal answered:" must start with "DECRQSS "\\"q" answered "1\\"q"". Protection was then switched off and the second answer must start with "0\\"q" (or "2\\"q", which means the same). A "(flag …)" number after either is not part of this check. Swapped numbers mean the terminal reports protection wrongly; "answered nothing" or "(no answer)" means it did not report it. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether new text is protected from erasing on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/09/094443ea951a65158348a964d9856bac4b10a32e5aef8483ff7c2de780faab8b.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 16, column 1
+--------------------------------------------------------------------------------+
|Asking whether new text is protected from erasing                               |
|                                                                                |
|Protection was switched on, then the terminal was asked about it.               |
|                                                                                |
|Correct answer:      DECRQSS "\"q" answered "1\"q"                              |
|Terminal answered:   DECRQSS "\"q" answered nothing (flag 0)                    |
|                                                                                |
|Protection was switched off, then the terminal was asked again.                 |
|                                                                                |
|Correct answer:      DECRQSS "\"q" answered "0\"q"                              |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|1 means protected, 0 (or 2) means not. Each answer should start the same        |
|way as the correct answer above it.                                             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *on*: The terminal replied that it cannot report the character protection setting (DECRQSS status 0).
- Test *off*: The terminal replied that it cannot report the character protection setting (DECRQSS status 0).
- Test *demo*: The terminal replied that it cannot report the character protection setting (DECRQSS status 0).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-character-protection/README.md)

<sub>`dec-vt320/reports/decrqss-reports-character-protection` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-character-protection#on` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#off` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#on`: DECRQSS cannot report this setting
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#off`: DECRQSS cannot report this setting
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#demo`: DECRQSS cannot report this setting
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-unknown-request-has-no-data"></a>

## ✅ Asking about a setting the terminal cannot report

When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. Programs rely on that to tell "not supported" apart from a real value, and to avoid waiting for an answer that never comes.

**What you should see:** The terminal was asked for a setting named "z", which no DEC terminal has. The line "Terminal answered:" must read "DECRQSS "z" answered nothing", like the correct answer above it; the "(flag …)" number after it is not part of this check. Any quoted text after "answered" means the terminal invented a value; "(no answer)" means it did not reply at all.

![Asking about a setting the terminal cannot report on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ac/ac3479a9387d79134fef06b812199f5a112046a6238b09d575950933439ec14c.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 11, column 1
+--------------------------------------------------------------------------------+
|Asking about a setting the terminal cannot report                               |
|                                                                                |
|The terminal was asked for a setting named "z", which does not exist.           |
|It should answer, but with an empty report.                                     |
|                                                                                |
|Correct answer:      DECRQSS "z" answered nothing                               |
|Terminal answered:   DECRQSS "z" answered nothing (flag 0)                      |
|                                                                                |
|The terminal's answer should start the same way as the correct answer.          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqss-unknown-request-has-no-data/README.md)

<sub>`dec-vt320/reports/decrqss-unknown-request-has-no-data` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final` ✅, `dec-vt320/reports/decrqss-unknown-request-has-no-data#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrpss-valid-flag-is-zero"></a>

## ❌ The first digit of a settings report says whether the question made sense

Every answer to a settings question starts with a digit saying whether the question was understood. The VT320's manuals say 0 means understood and 1 means not; later DEC documents, the VT420 and xterm use the opposite. A program that reads the digit has to know which convention the terminal follows.

**What you should see:** The terminal was asked for the text style, a setting it knows, and then for a setting named "z", which it does not know. Following the VT320 manuals, the first answer must start ESC P 0 $ r and the second must be exactly ESC P 1 $ r ESC \\, matching the correct answers above them. A terminal that follows DEC's later documents and xterm shows 1 in the first answer; its second line then reads "(not checked: an earlier step failed)", because checking stops at the first wrong answer. "(no answer)" means the terminal did not reply.

![The first digit of a settings report says whether the question made sense on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/7e/7ecb5ca8f3a6b61b421cc1d633f84487266c360cbac28caabdc7532e0a06d8ba.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 17, column 1
+--------------------------------------------------------------------------------+
|The first digit of a settings report says whether the question made sense       |
|                                                                                |
|The terminal was asked for the text style, which it knows. Per the VT320        |
|manuals the answer starts with 0 ("understood"):                                |
|                                                                                |
|Correct answer:      ESC P 0 $ r 0 m ESC \                                      |
|Terminal answered:   ESC P 1 $ r 0 m ESC \                                      |
|                                                                                |
|Then it was asked for a setting named "z", which it does not know; per the      |
|VT320 manuals the answer is 1 ("not understood") and nothing else:              |
|                                                                                |
|Correct answer:      ESC P 1 $ r ESC \                                          |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|DEC's later documents and xterm swap the two digits; this is disputed.          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *valid*: expected an answer like `ESC P … ESC \ (ST terminator)`; it answered `ESC P 1 $ r 0 m ESC \`
- Test *invalid*: expected an answer like `ESC P ESC \ (ST terminator)`; it answered `ESC P 0 $ r ESC \`
- Test *demo*: expected an answer like `ESC P … ESC \ (ST terminator)`; it answered `ESC P 1 $ r 0 m ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrpss-valid-flag-is-zero/README.md)

<sub>`dec-vt320/reports/decrpss-valid-flag-is-zero` · status disputed · tests `dec-vt320/reports/decrpss-valid-flag-is-zero#valid` ❌, `dec-vt320/reports/decrpss-valid-flag-is-zero#invalid` ❌, `dec-vt320/reports/decrpss-valid-flag-is-zero#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-cursor-position"></a>

## 🚫 Asking for the saved-cursor details: the position

Besides the ordinary "where is the cursor" question, a VT320 can send a fuller report of everything that saving the cursor would remember: its position, the text style, the character sets in use and a few flags. A program uses it to save that state and restore it later. This behaviour checks the position part of the report.

**What you should see:** The cursor was put in the gap of the brackets on row 8, column 31, and the terminal was asked for the fuller report. The line "Terminal answered:" must match "Correct answer: DECCIR reports row 8, col 31, page 1" above it. Other numbers mean the report gives the wrong place; "(no answer)" means the terminal does not send this report.

![Asking for the saved-cursor details: the position on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/93/93ccd0f33739c201828e5412427ae5780f8b71b62638f4c4529744766ce4d753.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 16, column 1
+--------------------------------------------------------------------------------+
|Asking for the saved-cursor details: the position                               |
|                                                                                |
|The cursor was put in the gap of these brackets (row 8, column 31) and the      |
|terminal was asked for its full cursor report.                                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                             [ ]  <- the cursor was here                        |
|                                                                                |
|                                                                                |
|Correct answer:      DECCIR reports row 8, col 31, page 1                       |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|The two lines above should match.                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *mid-screen*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *bottom-right*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-cursor-position/README.md)

<sub>`dec-vt320/reports/deccir-reports-cursor-position` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-cursor-position#mid-screen` 🚫, `dec-vt320/reports/deccir-reports-cursor-position#bottom-right` 🚫, `dec-vt320/reports/deccir-reports-cursor-position#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#mid-screen`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#bottom-right`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-origin-and-wrap-flags"></a>

## 🚫 Asking for the saved-cursor details: origin mode and the waiting wrap

The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. A program that saves and restores the cursor through this report loses those details if the flags are wrong.

**What you should see:** X was written in the last column of row 5 and the terminal was asked for the report at once: the first "Terminal answered:" line must match "DECCIR reports pending-wrap T" (T means yes). Then origin mode was switched on and the report requested again: the second line must match "DECCIR reports origin T". NIL instead of T means the flag is missing from the report; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: origin mode and the waiting wrap on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/33/337f3f443fbb31b9a377fac9067938029d92d2c5d143631c27b012c0eb65d12c.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 18, column 1
+--------------------------------------------------------------------------------+
|Asking for the saved-cursor details: origin mode and the waiting wrap           |
|                                                                                |
|X was written in the last column of row 5, so the cursor waits there to         |
|wrap; then the terminal was asked for its full cursor report.                   |
|X should be in the last column of this row ->                                  X|
|                                                                                |
|Correct answer:      DECCIR reports pending-wrap T                              |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|Then origin mode (positions counted from the scrolling area) was switched       |
|on and the report requested again.                                              |
|                                                                                |
|Correct answer:      DECCIR reports origin T                                    |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|T means yes, NIL means no. Each answer should match the line above it.          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *pending-ss2*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *pending-ss3*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *pending-wrap*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *origin*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-origin-and-wrap-flags/README.md)

<sub>`dec-vt320/reports/deccir-reports-origin-and-wrap-flags` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss2` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss3` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-wrap` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#origin` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss2`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss3`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-wrap`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#origin`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-graphic-rendition"></a>

## 🚫 Asking for the saved-cursor details: the text style

The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. A program that saves the cursor through this report and later restores it needs these styles reported correctly, or the text it writes afterwards changes appearance.

**What you should see:** Bold and underline were switched on and the report requested: the first "Terminal answered:" line must match "DECCIR reports attrs (:BOLD :UNDERLINE)". Then blinking and reverse colours alone were switched on: the second line must match "DECCIR reports attrs (:BLINK :REVERSE)". A missing or extra name means the report gets the styles wrong; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: the text style on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/ef/ef3312c8bef8a088afc352db5c2a41feb71796fa4a68dc2131ebfbf0b5aac17d.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 1
+--------------------------------------------------------------------------------+
|Asking for the saved-cursor details: the text style                             |
|                                                                                |
|Bold and underline were switched on, then the full cursor report requested.     |
|                                                                                |
|Correct answer:      DECCIR reports attrs (:BOLD :UNDERLINE)                    |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|Then only blinking and reverse colours were switched on, and asked again.       |
|                                                                                |
|Correct answer:      DECCIR reports attrs (:BLINK :REVERSE)                     |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|Each answer should match the line above it.                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *bold-underline*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *blink-reverse*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *normal*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/deccir-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-graphic-rendition#bold-underline` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#blink-reverse` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#normal` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#bold-underline`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#blink-reverse`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#normal`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-sets"></a>

## 🚫 Asking for the saved-cursor details: the character sets

A terminal keeps up to four character sets loaded, such as ordinary letters and the line-drawing set used for boxes, and switches between them. The fuller cursor report says which sets are loaded and which one is in use, so a program can put them back after borrowing the line-drawing set.

**What you should see:** The line-drawing set was loaded as the second set and switched in, which turns the letters l, q and k into the top of a box on row 6. The report was requested then: the line "Terminal answered:" must match "DECCIR reports gl 1, g0 "B", g1 "0"" (set 1 in use; ordinary letters in set 0, line drawing in set 1). Other values mean the report gets the sets wrong; "(no answer)" means the terminal does not send this report.

![Asking for the saved-cursor details: the character sets on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/5d/5d116a241bf268dfe9c7d3f0cc76782eef69ae5324cd68f587c0e79b20756628.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 14, column 1
+--------------------------------------------------------------------------------+
|Asking for the saved-cursor details: the character sets                         |
|                                                                                |
|The line-drawing set was loaded as set 1 and switched in, so the letters        |
|below draw the top of a box; then the full report was requested.                |
|                                                                                |
|┌──────────┐                                                                    |
|                                                                                |
|Correct answer:      DECCIR reports gl 1, g0 "B", g1 "0"                        |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|gl 1: set 1 is in use. g0 "B": set 0 holds ordinary letters. g1 "0": set 1      |
|holds line drawing. The two lines above should match.                           |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *g1-line-drawing*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-sets/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-sets` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing` 🚫, `dec-vt320/reports/deccir-reports-character-sets#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-character-sets#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-dectabsr-lists-tab-stops"></a>

## 🚫 Asking where the tab stops are

The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. It can also ask the terminal for the list of stops, so it can set its own for a table and put the original ones back afterwards.

**What you should see:** All tab stops were cleared and new ones set at columns 5, 12 and 30, marked by dots on row 6. On row 7 the letters A, B and C were written after tabs and sit under the dots. The line "Terminal answered:" must match "Correct answer: tab stops at 5, 12, 30" above it. Other numbers mean the report lists the wrong stops; "(no answer)" means the terminal does not send this report.

![Asking where the tab stops are on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/c6/c64984c174888ffe239639f828d23d263a3d782c7637aec45806b2f0e88972b6.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 1
+--------------------------------------------------------------------------------+
|Asking where the tab stops are                                                  |
|                                                                                |
|All tab stops were cleared and new ones set at columns 5, 12 and 30 (the        |
|dots). A, B and C were written after tabs and should sit under the dots.        |
|                                                                                |
|    .      .                 .                                                  |
|    A      B                 C                                                  |
|                                                                                |
|Then the terminal was asked for its list of tab stops.                          |
|Correct answer:      tab stops at 5, 12, 30                                     |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|The two lines above should match.                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *three-stops*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Test *none*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/dectabsr-lists-tab-stops/README.md)

<sub>`dec-vt320/reports/dectabsr-lists-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/dectabsr-lists-tab-stops#three-stops` 🚫, `dec-vt320/reports/dectabsr-lists-tab-stops#none` 🚫, `dec-vt320/reports/dectabsr-lists-tab-stops#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/dectabsr-lists-tab-stops#three-stops`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Note from test `dec-vt320/reports/dectabsr-lists-tab-stops#none`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Note from test `dec-vt320/reports/dectabsr-lists-tab-stops#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrsps-restores-tab-stops"></a>

## ❌ Putting back a saved list of tab stops

A program that has asked for the list of tab stops can later send the same list back, and the terminal sets exactly those stops again. This lets a program use its own tab stops for a while and then leave the terminal as it found it.

**What you should see:** All tab stops were cleared, then a saved list naming columns 5, 12 and 30 was sent back. On row 7 the letters A, B and C were written after tabs and must sit under the three dots on row 6. The cursor was then asked where it is after a further tab from column 12: the line "Terminal answered:" must match "Correct answer: row 8, column 30". Letters past the dots, or "row 8, column 80", mean the list was not taken; the letters bunch up at the right edge when no stops were set at all.

![Putting back a saved list of tab stops on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/fc/fc9472eaa5c04f536222097876b1ec9dc609e334612d160c083dc0ea77adb8b7.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 17, column 1
+--------------------------------------------------------------------------------+
|Putting back a saved list of tab stops                                          |
|                                                                                |
|All tab stops were cleared, then a saved list of stops at columns 5, 12         |
|and 30 was sent back. A, B and C, written after tabs, should sit under          |
|the dots.                                                                       |
|    .      .                 .                                                  |
|                                                                               A|
|B                                                                              C|
|                                                                                |
|On row 8 the cursor was put at column 12 and moved one tab; then the            |
|terminal was asked where it is.                                                 |
|Correct answer:      row 8, column 30                                           |
|Terminal answered:   row 8, column 80                                           |
|                                                                                |
|The two lines above should match.                                               |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *tab-walk*: expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80
- Test *reported*: expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80
- Test *demo*: expected the terminal to report the cursor at row 8, column 30; it reported row 8, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrsps-restores-tab-stops/README.md)

<sub>`dec-vt320/reports/decrsps-restores-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrsps-restores-tab-stops#tab-walk` ❌, `dec-vt320/reports/decrsps-restores-tab-stops#reported` ❌, `dec-vt320/reports/decrsps-restores-tab-stops#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/decrsps-restores-tab-stops#reported`: After restoring the stops, Tab reached column 80. After explicitly setting a stop at column 5, the same Tab reached column 5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqupss-reports-supplemental-set"></a>

## 🚫 Asking which set of accented letters the user prefers

A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. A program can ask which one is picked, so that it sends accented letters in the codes the terminal will show correctly.

**What you should see:** The terminal, with its factory settings, was asked which extra character set the user prefers. The line "Terminal answered:" must match the correct answer above it, ESC P 0 ! u % 5 ESC \\, which names DEC's own set. ESC P 1 ! u A ESC \\ names the equally valid Latin-1 preference; any other letters after the u name a set that is not a supplemental set at all; "(no answer)" means the terminal does not answer the question.

![Asking which set of accented letters the user prefers on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/9a/9aabde3faeabd1e9b4058ee2536e084594a38f9162f67c9341d879b1a2a738ee.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|Asking which set of accented letters the user prefers                           |
|                                                                                |
|The terminal was asked which extra character set the user prefers. With         |
|factory settings the answer names DEC's own set (% 5).                          |
|                                                                                |
|Correct answer:      ESC P 0 ! u % 5 ESC \                                      |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|ESC P 1 ! u A ESC \ would name the Latin-1 set instead; any other letters       |
|after the u name no supplemental set at all.                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *factory-default*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqupss-reports-supplemental-set/README.md)

<sub>`dec-vt320/reports/decrqupss-reports-supplemental-set` · status draft · tests `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default` 🚫, `dec-vt320/reports/decrqupss-reports-supplemental-set#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrqupss-reports-supplemental-set#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-protection"></a>

## 🚫 Asking whether saved-cursor text is protected from erasing

The full cursor report includes whether newly written text is protected from selective erasing. A program saving this report needs that flag to restore the protection correctly.

**What you should see:** Protection is switched on and then off. The two answers should say protected T and protected NIL respectively. A second T means the report kept protection switched on after it was cleared.

![Asking whether saved-cursor text is protected from erasing on libghostty-vt, Ghostty's terminal library (no window) (test demo)](../media/b4/b4f33b521891f1ae761f6e35ce14199af443d178c2ad9463c090d0f4b766ce67.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 59
+--------------------------------------------------------------------------------+
|Asking whether saved-cursor text is protected from erasing                      |
|                                                                                |
|Protection switched on, then off; the report should follow it.                  |
|                                                                                |
|Correct answer:      DECCIR reports protected T                                 |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|Correct answer:      DECCIR reports protected NIL                               |
|Terminal answered:   (not checked: an earlier step failed)                      |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *on-and-off*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-protection/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-protection` · status draft · tests `dec-vt320/reports/deccir-reports-character-protection#on-and-off` 🚫, `dec-vt320/reports/deccir-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131053Z-23b3`, reference run, recorded 2026-12-22T13:10:53Z.
- Terminal `ghostty-vt 0.1.0-unstable-2026-08-06` · backend `ghostty-vt` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Legacy capture: rendering environment unpinned.
- Note from test `dec-vt320/reports/deccir-reports-character-protection#on-and-off`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-character-protection#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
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
| dec-vt320 | 72.7% (117/161) | 88.0% (161/183) | 184 | 117 | 30 | 0 | 14 | 22 | 1 | 0 |
| dec-vt320 (own) | 22.2% (4/18) | 85.7% (18/21) | 21 | 4 | 3 | 0 | 11 | 3 | 0 | 0 |
| dec-vt220 (own) | 44% (11/25) | 80.6% (25/31) | 32 | 11 | 11 | 0 | 3 | 6 | 1 | 0 |
| dec-vt102 (own) | 81.8% (9/11) | 73.3% (11/15) | 15 | 9 | 2 | 0 | 0 | 4 | 0 | 0 |
| dec-vt100 (own) | 90.4% (47/52) | 88.1% (52/59) | 59 | 47 | 5 | 0 | 0 | 7 | 0 | 0 |
| ecma-48 (own) | 97.4% (38/39) | 100% (39/39) | 39 | 38 | 1 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (8/8, n<10) | 100% (8/8) | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt52 (own) | — (0/8, n<10) | 80% (8/10) | 10 | 0 | 8 | 0 | 0 | 2 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 85.3% (99/116) | 89.9% (116/129) | 129 | 99 | 17 | 0 | 0 | 13 | 0 | 0 |
| L2 dec-vt220 | 50% (14/28) | 82.4% (28/34) | 35 | 14 | 11 | 0 | 3 | 6 | 1 | 0 |
| L3 dec-vt320 (not claimed on the wire) | 23.5% (4/17) | 85% (17/20) | 20 | 4 | 2 | 0 | 11 | 3 | 0 | 0 |
| cumulative L1–L3 | 72.7% (117/161) | 88.0% (161/183) | 184 | 117 | 30 | 0 | 14 | 22 | 1 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt320 | 95.7% (22/23) | 100% (23/23) | 23 | 22 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt320 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | 95.2% (20/21) | 100% (21/21) | 21 | 20 | 1 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 95.7% (22/23) | 100% (23/23) | 23 | 22 | 1 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L3 | 95.7% (22/23) | 100% (23/23) | 23 | 22 | 1 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T131053Z-23b3`: reference run · no level limit · 185 behaviours
- device attributes (DA1): `?62;22c`
- secondary device attributes (DA2): `>1;0;0c`
- version (XTVERSION): `libghostty`
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- ttest reads the screen contents straight from the terminal library, so screen-content checks need no report from the terminal.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.

</details>
