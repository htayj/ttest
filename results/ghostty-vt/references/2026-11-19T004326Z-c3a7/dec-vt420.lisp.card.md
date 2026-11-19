# How libghostty-vt, Ghostty's terminal library (no window) did against DEC VT420 (DEC Level 4)

The terminal-emulation library from the Ghostty project, driven directly by ttest with no window and no tty. It is not the Ghostty application, so these results say nothing about Ghostty itself. Its pictures are drawn by ttest from the library's screen contents, not screenshots.

218 behaviours were scored: 126 pass, 40 fail, 8 unsupported, 44 unobservable.

<sub>ttest scorecard · terminal `ghostty-vt` 0.1.0-unstable-2026-08-06 · standard `dec-vt420` · run `2026-11-19T004326Z-c3a7`</sub>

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
| ✅ pass | [Scrolling the screen content up](#ecma-48-scroll-su-moves-content-up) | A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. |
| ✅ pass | [Scrolling the screen content down](#ecma-48-scroll-sd-moves-content-down) | A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. |
| ✅ pass | [Scrolling the content leaves the cursor where it was](#ecma-48-scroll-su-sd-leave-cursor-in-place) | When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. |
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
| ❔ unobservable | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. |
| ❌ fail | [The VT52 reverse line feed moves up a row](#dec-vt52-cursor-esc-i-moves-cursor-up) | The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping. |
| ❌ fail | [The VT52 erase to the end of the screen](#dec-vt52-erase-esc-j-erases-to-end-of-screen) | The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. |
| ❌ fail | [The VT52 erase to the end of the line](#dec-vt52-erase-esc-k-erases-to-end-of-line) | The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. |
| ❔ unobservable | [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. |
| 🚫 unsupported | [Identifying VT52 compatibility mode](#dec-vt52-reports-esc-z-identifies-as-vt52) | A program can ask whether a terminal is using the older VT52 commands. |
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
| ❔ unobservable | [Saving and restoring the text style](#dec-vt100-cursor-decsc-saves-graphic-rendition) | Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. |
| ✅ pass | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |
| ✅ pass | [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode) | When origin mode is on, cursor jumps count from the top of the scrolling region. |
| ✅ pass | [Erasing part of the screen leaves the cursor where it is](#dec-vt100-erase-ed-leaves-cursor-in-place) | A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. |
| ✅ pass | [Clearing the whole screen does not move the cursor](#dec-vt100-erase-ed-two-leaves-cursor-in-place) | Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. |
| ✅ pass | [Erasing part of a line leaves the cursor where it is](#dec-vt100-erase-el-leaves-cursor-in-place) | A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. |
| ✅ pass | [Arrow keys switch their reports](#dec-vt100-keyboard-decckm-selects-cursor-encoding) | The four arrow keys send cursor movements in normal mode and application reports in application mode. |
| ❌ fail | [The keypad can send application reports](#dec-vt100-keyboard-deckpam-selects-application-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. |
| ✅ pass | [The keypad returns to numbers](#dec-vt100-keyboard-deckpnm-restores-numeric-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ❌ fail | [Double-height lines hold half as many characters](#dec-vt100-lines-decdhl-halves-line-width) | A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. |
| ❔ unobservable | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. |
| ❌ fail | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ❔ unobservable | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. |
| ✅ pass | [New-line mode also applies to vertical tab and form feed](#dec-vt100-modes-lnm-applies-to-vt-and-ff) | On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. |
| ✅ pass | [Switching the whole screen to dark-on-light](#dec-vt100-modes-decscnm-is-a-mode) | A DEC terminal can turn its whole screen to dark letters on a light background and back. |
| ❌ fail | [Switching to the older VT52 command set](#dec-vt100-modes-decanm-reset-enters-vt52-mode) | A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. |
| ❔ unobservable | [Reversing the screen colours](#dec-vt100-rendering-decscnm-reverses-screen) | Screen reversal exchanges the foreground and background for the whole page. |
| ❔ unobservable | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows. |
| ❔ unobservable | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ❌ fail | [Identifying as a VT420](#dec-vt100-reports-da1-vt100-parameters) | A VT420 answers a device-identification question with 64, followed by numbers for its optional features. |
| ✅ pass | [A full reset removes the scrolling region](#dec-vt100-reset-ris-resets-margins-and-origin-mode) | The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. |
| ✅ pass | [The screen-alignment test pattern](#dec-vt100-reset-decaln-fills-screen-with-e) | DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. |
| ✅ pass | [The test pattern also removes the scrolling region](#dec-vt100-reset-decaln-resets-margins-and-origin-mode) | Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [A scrolling region must be at least two rows](#dec-vt100-scroll-decstbm-rejects-single-line-region) | The smallest scrolling region a DEC terminal accepts is two rows. |
| ✅ pass | [Leaving out the region's limits means the whole screen](#dec-vt100-scroll-decstbm-defaults-to-full-screen) | When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. |
| ✅ pass | [Index: moving down one row](#dec-vt100-scroll-ind-moves-down-one-line) | With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. |
| ✅ pass | [Moving down at the bottom of the region keeps the cursor there](#dec-vt100-scroll-ind-stays-on-bottom-margin) | When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. |
| ✅ pass | [Scrolling up moves only the rows of the scrolling region](#dec-vt100-scroll-ind-scrolls-only-the-region) | When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. |
| ✅ pass | [Moving up at the top of the region keeps the cursor there](#dec-vt100-scroll-ri-stays-on-top-margin) | Reverse index moves the cursor up one row. |
| ✅ pass | [Scrolling down moves only the rows of the scrolling region](#dec-vt100-scroll-ri-scrolls-only-the-region) | Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. |
| ✅ pass | [Outside the scrolling region nothing scrolls](#dec-vt100-scroll-index-outside-region-never-scrolls) | Once a scrolling region is set, only the region scrolls. |
| ❔ unobservable | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. |
| ❔ unobservable | [A text style stays on when the cursor moves](#dec-vt100-sgr-sgr-persists-across-cursor-moves) | Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. |
| ❔ unobservable | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. |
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
| ❔ unobservable | [Printing the displayed page](#dec-vt102-printer-mc-zero-prints-screen) | The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. |
| ❔ unobservable | [Sending raw text to the printer](#dec-vt102-printer-mc-five-routes-to-printer) | Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text. |
| ❔ unobservable | [Returning from the printer to the screen](#dec-vt102-printer-mc-four-resumes-display) | After one raw print, printer-controller mode is turned off and DISPLAY is written to the screen. |
| ❔ unobservable | [Printing the margin region or the whole page](#dec-vt102-printer-decpex-selects-print-extent) | OUT is outside a two-row margin region and IN is inside. |
| ❔ unobservable | [Ending a printed page with form feed](#dec-vt102-printer-decpff-controls-form-feed) | The same page is printed twice. |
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
| ❔ unobservable | [Asking for a compatibility level that does not exist changes nothing](#dec-vt220-level-decscl-ignores-unsupported-level) | If a program asks a terminal for a compatibility level it does not have, the request must be ignored, not half-obeyed: in particular the terminal must not reset its settings. |
| ❔ unobservable | [In VT100 mode the soft reset is ignored](#dec-vt220-level-decstr-ignored-at-level-one) | When a VT220 is told to behave like a VT100, it must also ignore the VT220's own commands, because a real VT100 does not know them. |
| ❌ fail | [The one-byte form of the command prefix works](#dec-vt220-level-c1-csi-byte-starts-control-sequence) | Most terminal commands start with the two characters ESC and \[. |
| ❔ unobservable | [Seven-bit replies use a two-byte command prefix](#dec-vt220-level-s7c1t-selects-seven-bit-replies) | A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. |
| ❌ fail | [Eight-bit replies use a one-byte command prefix](#dec-vt220-level-s8c1t-selects-eight-bit-replies) | A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. |
| ❌ fail | [The compatibility command chooses the reply prefix](#dec-vt220-level-decscl-pc-selects-reply-form) | A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. |
| ✅ pass | [Hiding and showing the cursor](#dec-vt220-modes-dectcem-is-a-mode) | Programs that draw animations, progress bars or full-screen pictures often hide the blinking cursor so it does not flicker around the screen, and show it again when they are done. |
| ❌ fail | [Switching between national and international alphabets](#dec-vt220-modes-decnrcm-is-a-mode) | VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. |
| ❔ unobservable | [Hiding the text cursor](#dec-vt220-rendering-dectcem-hides-cursor) | The cursor is positioned between two square brackets and switched off. |
| ❔ unobservable | [Drawing a small downloaded hollow box](#dec-vt220-rendering-decdld-loads-custom-glyph) | A program can supply its own tiny letter shapes. |
| ✅ pass | [Asking the terminal for its model number and version](#dec-vt220-reports-da2-reply-shape) | Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. |
| 🚫 unsupported | [Asking whether a printer is attached](#dec-vt220-reports-dsr-printer-status-answered) | A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. |
| 🚫 unsupported | [Asking whether the programmable keys are locked](#dec-vt220-reports-dsr-udk-status-answered) | On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. |
| 🚫 unsupported | [Asking which keyboard language is set](#dec-vt220-reports-dsr-keyboard-language-answered) | DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. |
| ❔ unobservable | [A soft reset does not move the cursor](#dec-vt220-reset-decstr-keeps-cursor-position) | A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. |
| ❌ fail | [A soft reset undoes a scrolling region and relative addressing](#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. |
| ❌ fail | [A soft reset turns automatic wrapping off](#dec-vt220-reset-decstr-turns-autowrap-off) | With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. |
| ❌ fail | [A soft reset switches typing over back on](#dec-vt220-reset-decstr-resets-insert-mode) | In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. |
| ❌ fail | [A soft reset makes new text plain and erasable again](#dec-vt220-reset-decstr-resets-character-attributes) | Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. |
| ❌ fail | [A soft reset forgets a saved cursor position](#dec-vt220-reset-decstr-resets-saved-cursor) | A program can save the cursor position and later jump back to it. |
| ❌ fail | [A soft reset brings back ordinary letters](#dec-vt220-reset-decstr-resets-character-sets) | Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. |
| ❌ fail | [Two ways to switch the keypad](#dec-vt320-keyboard-decnkm-selects-keypad-encoding) | The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. |
| ❔ unobservable | [An older operating mode does not change the VT420's identity](#dec-vt320-level-da1-keeps-level-three-after-decscl) | A VT420 can run programs written for older terminals without concealing which terminal it really is. |
| ❔ unobservable | [In VT100 mode the newer questions go unanswered](#dec-vt320-level-decscl-sixty-one-drops-vt300-reports) | When a VT320 is told to behave like a VT100, it should act like one, including not answering questions a VT100 never knew, such as "is this switch on?" or "give me the full cursor report". |
| ❔ unobservable | [Asking whether a standard switch is on or off](#dec-vt320-reports-decrqm-ansi-mode-reports-set-or-reset) | Terminals have on/off switches called modes; insert mode, for example, makes new text push the rest of the line to the right instead of writing over it. |
| ✅ pass | [Asking whether one of DEC's own switches is on or off](#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. |
| ❔ unobservable | [Asking about a switch the terminal does not have](#dec-vt320-reports-decrqm-unknown-mode-answers-zero) | When a program asks about a switch the terminal has never heard of, the terminal should still answer, saying it does not know that switch. |
| ❔ unobservable | [A switch the terminal cannot turn on says it is fixed off](#dec-vt320-reports-decrqm-hem-answers-permanently-reset) | Some standard switches describe features a terminal does not have. |
| ✅ pass | [Asking where the scrolling area is](#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. |
| ✅ pass | [Asking which text style is switched on](#dec-vt320-reports-decrqss-reports-graphic-rendition) | Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. |
| ❔ unobservable | [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level) | A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. |
| 🚫 unsupported | [Asking whether new text is protected from erasing](#dec-vt320-reports-decrqss-reports-character-protection) | A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. |
| ✅ pass | [Asking about a setting the terminal cannot report](#dec-vt320-reports-decrqss-unknown-request-has-no-data) | When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. |
| ❌ fail | [The first digit of a settings report says whether the question made sense](#dec-vt320-reports-decrpss-valid-flag-is-zero) | Every answer to a settings question starts with a digit saying whether the question was understood. |
| ❔ unobservable | [Asking for the saved-cursor details: the position](#dec-vt320-reports-deccir-reports-cursor-position) | Besides the ordinary "where is the cursor" question, a VT320 can send a fuller report of everything that saving the cursor would remember: its position, the text style, the character sets in use and a few flags. |
| ❔ unobservable | [Asking for the saved-cursor details: origin mode and the waiting wrap](#dec-vt320-reports-deccir-reports-origin-and-wrap-flags) | The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. |
| ❔ unobservable | [Asking for the saved-cursor details: the text style](#dec-vt320-reports-deccir-reports-graphic-rendition) | The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. |
| ❔ unobservable | [Asking for the saved-cursor details: the character sets](#dec-vt320-reports-deccir-reports-character-sets) | A terminal keeps up to four character sets loaded, such as ordinary letters and the line-drawing set used for boxes, and switches between them. |
| ❔ unobservable | [Asking where the tab stops are](#dec-vt320-reports-dectabsr-lists-tab-stops) | The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. |
| ❌ fail | [Putting back a saved list of tab stops](#dec-vt320-reports-decrsps-restores-tab-stops) | A program that has asked for the list of tab stops can later send the same list back, and the terminal sets exactly those stops again. |
| 🚫 unsupported | [Asking which set of accented letters the user prefers](#dec-vt320-reports-decrqupss-reports-supplemental-set) | A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. |
| ❔ unobservable | [Asking whether saved-cursor text is protected from erasing](#dec-vt320-reports-deccir-reports-character-protection) | The full cursor report includes whether newly written text is protected from selective erasing. |
| ❔ unobservable | [Asking for a checksum of part of the screen](#dec-vt420-checksum-decrqcra-echoes-request-id) | A program can ask the terminal for a checksum, a single number computed from the characters in a block of the screen, and tag the question with a number of its own; the answer carries the same tag, so the program can match answers to questions. |
| ❔ unobservable | [The same text gives the same checksum](#dec-vt420-checksum-decrqcra-same-text-same-sum) | A checksum is only useful if the same screen contents always give the same number. |
| ❔ unobservable | [A single changed letter changes the checksum](#dec-vt420-checksum-decrqcra-one-cell-changes-sum) | A checksum is only useful if it notices changes. |
| ❌ fail | [Inserting blank columns](#dec-vt420-edit-decic-inserts-columns) | A program can open a blank column, or several, down the whole height of the scrolling area in one request: everything to the right of the cursor column shifts right on every line at once. |
| ❌ fail | [Deleting columns](#dec-vt420-edit-decdc-deletes-columns) | A program can remove a column, or several, down the whole height of the scrolling area in one request: everything to the right closes up on every line at once. |
| ❌ fail | [Setting the page width to 80 or 132 columns without clearing the screen](#dec-vt420-geometry-decscpp-selects-132-columns) | A program can ask for a wide screen of 132 columns, for tables and listings with long lines, and for the usual 80 columns again afterwards. |
| ❌ fail | [Making the page taller](#dec-vt420-geometry-decslpp-sets-lines-per-page) | A program can ask for pages with more lines than the usual 24, for example 36, so that more text fits on one page. |
| ❔ unobservable | [Showing more lines on the screen](#dec-vt420-geometry-decsnls-sets-lines-per-screen) | A VT420 can fit more lines on the screen by switching to a smaller font. |
| ✅ pass | [Backarrow can send Backspace or Delete](#dec-vt420-keyboard-decbkm-selects-backarrow-byte) | The demo taps Backspace twice. |
| ❔ unobservable | [Choosing to work as a VT420](#dec-vt420-level-decscl-sixty-four-selects-level-four) | A VT420 can imitate older DEC terminals. |
| ✅ pass | [Side margins only work after they are switched on](#dec-vt420-margins-declrmm-gates-left-right-margins) | A VT420 can keep text inside a band of columns between a left and a right margin, but only after a program has switched that feature on; until then a request for side margins is ignored, and switching the feature off puts the margins back at the screen edges. |
| ✅ pass | [Setting the left and right margins](#dec-vt420-margins-decslrm-sets-left-and-right-margins) | Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. |
| ✅ pass | [Setting side margins sends the cursor home](#dec-vt420-margins-decslrm-homes-cursor) | When a program sets the left and right margins, the cursor jumps to the top-left corner of the screen. |
| ✅ pass | [Impossible side margins are ignored](#dec-vt420-margins-decslrm-ignores-invalid-margins) | If a program asks for a left margin that is not to the left of the right margin, the terminal ignores the request and keeps the margins it had. |
| ✅ pass | [With origin mode, rows and columns count from the margins](#dec-vt420-margins-cup-honours-left-right-margins) | In origin mode a program gives positions relative to the top-left corner of its margin area instead of the whole screen, and the cursor cannot leave that area. |
| ✅ pass | [Text wraps at the right margin, back to the left margin](#dec-vt420-margins-decawm-wraps-at-right-margin) | With side margins set and automatic wrapping on, text that reaches the right margin carries on at the left margin of the next line, not at the edge of the screen. |
| ✅ pass | [Carriage return goes back to the left margin](#dec-vt420-margins-cr-returns-to-left-margin) | A carriage return sends the cursor back to the start of the line. |
| ✅ pass | [Scrolling stays inside the margin box](#dec-vt420-margins-ind-scrolls-only-margin-box) | When the cursor moves down past the bottom margin, the terminal scrolls up only the text inside the box formed by the four margins; text to the left and right of the box stays where it is. |
| ✅ pass | [Inserting and deleting characters stays inside the side margins](#dec-vt420-margins-ich-dch-stay-inside-margins) | When a program inserts or deletes characters in a line, the rest of the line shifts right or left, but only as far as the right margin: characters pushed past it are lost, gaps open at it, and text beyond it does not move. |
| ✅ pass | [Inserting and deleting lines stays inside the side margins](#dec-vt420-margins-il-dl-stay-inside-margins) | When a program inserts or deletes a line, the lines below move down or up; with side margins set, only the part of each line between the margins moves and the text to the left and right stays put. |
| ❔ unobservable | [Turning to the next page of the terminal's memory](#dec-vt420-pages-np-moves-to-home-of-next-page) | A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. |
| ❔ unobservable | [Turning back to the previous page of the terminal's memory](#dec-vt420-pages-pp-moves-to-home-of-preceding-page) | A VT420 keeps several pages of text in its memory. |
| ❌ fail | [Copying a block of text to another place](#dec-vt420-rectangles-deccra-copies-rectangle) | A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. |
| ❌ fail | [Filling a block of the screen with one character](#dec-vt420-rectangles-decfra-fills-rectangle) | A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character. |
| ❌ fail | [Erasing a block of the screen](#dec-vt420-rectangles-decera-erases-rectangle) | A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. |
| ❌ fail | [Erasing a block but keeping protected text](#dec-vt420-rectangles-decsera-skips-protected-cells) | Text can be marked as protected when it is written. |
| ❔ unobservable | [Highlighting a block of text that is already on the screen](#dec-vt420-rectangles-deccara-changes-attributes) | A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. |
| ❔ unobservable | [Flipping highlighting on and off over a block of text](#dec-vt420-rectangles-decrara-reverses-attributes) | A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. |
| ❔ unobservable | [Highlighting a rectangle or a run of text](#dec-vt420-rectangles-decsace-selects-rectangle-or-stream) | When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose. |
| 🚫 unsupported | [Asking how much of the page is on view](#dec-vt420-reports-decrqde-reports-displayed-extent) | A program can ask the terminal how many lines and columns of the current page are on the screen, which part of the page is showing, and which page it is. |
| 🚫 unsupported | [Asking where the cursor is, including the page](#dec-vt420-reports-decxcpr-reports-page) | Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory. |
| ✅ pass | [Asking for the terminal's unit number](#dec-vt420-reports-da3-reports-unit-id) | Each VT420 carries a factory-set identification number, and a program can ask for it to tell terminals on a system apart. |
| ❌ fail | [Stepping right, or scrolling sideways at the right margin](#dec-vt420-scroll-decfi-scrolls-left-at-right-margin) | This request moves the cursor one column to the right; when the cursor is already at the right margin, the text inside the margins slides one column to the left instead, so a program can scroll a wide document sideways through a window. |
| ❌ fail | [Stepping left, or scrolling sideways at the left margin](#dec-vt420-scroll-decbi-scrolls-right-at-left-margin) | This request moves the cursor one column to the left; when the cursor is already at the left margin, the text inside the margins slides one column to the right instead, so a program can scroll a wide document sideways back through a window. |

<a id="ecma-48-controls-bs-moves-back-one-position"></a>

## ✅ Moving back one character

In this left-to-right example, a backspace moves the cursor left without printing a character. A program can then replace the character it has just written.

**What you should see:** A covers the dot at row 8, column 19. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 19. If the move fails, the dot remains and A lands elsewhere.

![Moving back one character on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/controls/bs-moves-back-one-position--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/controls/bs-moves-back-one-position/README.md)

<sub>`ecma-48/controls/bs-moves-back-one-position` · status verified · tests `ecma-48/controls/bs-moves-back-one-position#interior` ✅, `ecma-48/controls/bs-moves-back-one-position#demo` ✅</sub>

<a id="ecma-48-controls-cr-moves-to-line-home"></a>

## ✅ Returning to the start of a line

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**What you should see:** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

![Returning to the start of a line on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/controls/cr-moves-to-line-home--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/controls/cr-moves-to-line-home/README.md)

<sub>`ecma-48/controls/cr-moves-to-line-home` · status verified · tests `ecma-48/controls/cr-moves-to-line-home#interior` ✅, `ecma-48/controls/cr-moves-to-line-home#demo` ✅</sub>

<a id="ecma-48-controls-lf-moves-to-following-line"></a>

## ✅ Moving down without returning left

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**What you should see:** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

![Moving down without returning left on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/controls/lf-moves-to-following-line--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/controls/lf-moves-to-following-line/README.md)

<sub>`ecma-48/controls/lf-moves-to-following-line` · status verified · tests `ecma-48/controls/lf-moves-to-following-line#interior` ✅, `ecma-48/controls/lf-moves-to-following-line#demo` ✅</sub>

<a id="ecma-48-controls-vt-preserves-character-position"></a>

## ✅ Keeping the column during a vertical tab

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a vertical tab on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/controls/vt-preserves-character-position--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/controls/vt-preserves-character-position/README.md)

<sub>`ecma-48/controls/vt-preserves-character-position` · status verified · tests `ecma-48/controls/vt-preserves-character-position#column` ✅, `ecma-48/controls/vt-preserves-character-position#demo` ✅</sub>

<a id="ecma-48-controls-ff-preserves-character-position"></a>

## ✅ Keeping the column during a form feed

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a form feed on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/controls/ff-preserves-character-position--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/controls/ff-preserves-character-position/README.md)

<sub>`ecma-48/controls/ff-preserves-character-position` · status verified · tests `ecma-48/controls/ff-preserves-character-position#column` ✅, `ecma-48/controls/ff-preserves-character-position#demo` ✅</sub>

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/cursor/cup--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<a id="ecma-48-cursor-cup-default-parameters"></a>

## ✅ Leaving out the row or column of a cursor jump

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**What you should see:** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Leaving out the row or column of a cursor jump on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/cursor/cup-default-parameters--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/cursor/cup-default-parameters/README.md)

<sub>`ecma-48/cursor/cup-default-parameters` · status verified · tests `ecma-48/cursor/cup-default-parameters#no-parameters` ✅, `ecma-48/cursor/cup-default-parameters#empty-line` ✅, `ecma-48/cursor/cup-default-parameters#empty-column` ✅, `ecma-48/cursor/cup-default-parameters#trailing-column-omitted` ✅, `ecma-48/cursor/cup-default-parameters#demo` ✅</sub>

<a id="ecma-48-cursor-cuu-moves-cursor-up"></a>

## ✅ Moving the cursor up

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**What you should see:** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor up on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/cursor/cuu-moves-cursor-up--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/cursor/cuu-moves-cursor-up/README.md)

<sub>`ecma-48/cursor/cuu-moves-cursor-up` · status verified · tests `ecma-48/cursor/cuu-moves-cursor-up#by-count` ✅, `ecma-48/cursor/cuu-moves-cursor-up#no-parameter` ✅, `ecma-48/cursor/cuu-moves-cursor-up#demo` ✅</sub>

<a id="ecma-48-cursor-cud-moves-cursor-down"></a>

## ✅ Moving the cursor down

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**What you should see:** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor down on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/cursor/cud-moves-cursor-down--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/cursor/cud-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/cud-moves-cursor-down` · status verified · tests `ecma-48/cursor/cud-moves-cursor-down#by-count` ✅, `ecma-48/cursor/cud-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/cud-moves-cursor-down#demo` ✅</sub>

<a id="ecma-48-cursor-cuf-moves-cursor-right"></a>

## ✅ Moving the cursor right

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**What you should see:** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/cursor/cuf-moves-cursor-right--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/cursor/cuf-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/cuf-moves-cursor-right` · status verified · tests `ecma-48/cursor/cuf-moves-cursor-right#by-count` ✅, `ecma-48/cursor/cuf-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/cuf-moves-cursor-right#demo` ✅</sub>

<a id="ecma-48-cursor-cub-moves-cursor-left"></a>

## ✅ Moving the cursor left

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**What you should see:** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor left on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/cursor/cub-moves-cursor-left--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/cursor/cub-moves-cursor-left/README.md)

<sub>`ecma-48/cursor/cub-moves-cursor-left` · status verified · tests `ecma-48/cursor/cub-moves-cursor-left#by-count` ✅, `ecma-48/cursor/cub-moves-cursor-left#no-parameter` ✅, `ecma-48/cursor/cub-moves-cursor-left#demo` ✅</sub>

<a id="ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

## ✅ Jumping the cursor to a row and column (second form)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**What you should see:** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Jumping the cursor to a row and column (second form) on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/cursor/hvp-moves-cursor-to-line-and-column--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

<sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column` · status verified · tests `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#positions` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#no-parameters` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#empty-line` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#column-omitted` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#demo` ✅</sub>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ✅ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status verified-provisional · tests `ecma-48/edit/ich-inserts-blank-characters#by-count` ✅, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ✅, `ecma-48/edit/ich-inserts-blank-characters#demo` ✅</sub>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ✅ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Deleting characters from a row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/edit/dch-deletes-characters--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status verified-provisional · tests `ecma-48/edit/dch-deletes-characters#by-count` ✅, `ecma-48/edit/dch-deletes-characters#no-parameter` ✅, `ecma-48/edit/dch-deletes-characters#demo` ✅</sub>

<a id="ecma-48-edit-il-inserts-blank-lines"></a>

## ✅ Inserting blank rows

A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below.

**What you should see:** Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height.

![Inserting blank rows on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/edit/il-inserts-blank-lines--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/edit/il-inserts-blank-lines/README.md)

<sub>`ecma-48/edit/il-inserts-blank-lines` · status verified-provisional · tests `ecma-48/edit/il-inserts-blank-lines#by-count` ✅, `ecma-48/edit/il-inserts-blank-lines#no-parameter` ✅, `ecma-48/edit/il-inserts-blank-lines#demo` ✅</sub>

<a id="ecma-48-edit-dl-deletes-lines"></a>

## ✅ Deleting rows

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**What you should see:** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Deleting rows on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/edit/dl-deletes-lines/README.md)

<sub>`ecma-48/edit/dl-deletes-lines` · status verified-provisional · tests `ecma-48/edit/dl-deletes-lines#by-count` ✅, `ecma-48/edit/dl-deletes-lines#no-parameter` ✅, `ecma-48/edit/dl-deletes-lines#demo` ✅</sub>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ✅ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Typing in insert mode on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/edit/irm-inserts-written-characters--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status verified-provisional · tests `ecma-48/edit/irm-inserts-written-characters#insert` ✅, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ✅, `ecma-48/edit/irm-inserts-written-characters#demo` ✅</sub>

<a id="ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

## ✅ Erasing from the cursor to the end of the screen

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Erasing from the cursor to the end of the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/erase/ed-zero-erases-to-end-of-screen--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

<sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen` · status verified-provisional · tests `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo` ✅</sub>

<a id="ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

## ✅ Erasing from the top of the screen to the cursor

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Erasing from the top of the screen to the cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/erase/ed-one-erases-from-start-of-screen--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

<sub>`ecma-48/erase/ed-one-erases-from-start-of-screen` · status verified-provisional · tests `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before` ✅, `ecma-48/erase/ed-one-erases-from-start-of-screen#demo` ✅</sub>

<a id="ecma-48-erase-ed-two-erases-whole-screen"></a>

## ✅ Clearing the whole screen

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Clearing the whole screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/erase/ed-two-erases-whole-screen--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/erase/ed-two-erases-whole-screen/README.md)

<sub>`ecma-48/erase/ed-two-erases-whole-screen` · status verified-provisional · tests `ecma-48/erase/ed-two-erases-whole-screen#erases-all` ✅, `ecma-48/erase/ed-two-erases-whole-screen#demo` ✅</sub>

<a id="ecma-48-erase-el-zero-erases-to-end-of-line"></a>

## ✅ Erasing from the cursor to the end of the row

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Erasing from the cursor to the end of the row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/erase/el-zero-erases-to-end-of-line--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

<sub>`ecma-48/erase/el-zero-erases-to-end-of-line` · status verified-provisional · tests `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#demo` ✅</sub>

<a id="ecma-48-erase-el-one-erases-from-start-of-line"></a>

## ✅ Erasing from the start of the row to the cursor

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Erasing from the start of the row to the cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/erase/el-one-erases-from-start-of-line--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/erase/el-one-erases-from-start-of-line/README.md)

<sub>`ecma-48/erase/el-one-erases-from-start-of-line` · status verified-provisional · tests `ecma-48/erase/el-one-erases-from-start-of-line#erases-before` ✅, `ecma-48/erase/el-one-erases-from-start-of-line#demo` ✅</sub>

<a id="ecma-48-erase-el-two-erases-whole-line"></a>

## ✅ Erasing the whole row

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Erasing the whole row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/erase/el-two-erases-whole-line--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/erase/el-two-erases-whole-line/README.md)

<sub>`ecma-48/erase/el-two-erases-whole-line` · status verified-provisional · tests `ecma-48/erase/el-two-erases-whole-line#erases-line` ✅, `ecma-48/erase/el-two-erases-whole-line#demo` ✅</sub>

<a id="ecma-48-erase-ech-erases-characters-at-cursor"></a>

## ✅ Blanking out a few characters

A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it.

**What you should see:** Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left.

![Blanking out a few characters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/erase/ech-erases-characters-at-cursor--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/erase/ech-erases-characters-at-cursor/README.md)

<sub>`ecma-48/erase/ech-erases-characters-at-cursor` · status verified-provisional · tests `ecma-48/erase/ech-erases-characters-at-cursor#by-count` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#demo` ✅</sub>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/reports/cpr-reply--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<a id="ecma-48-reports-da-request-answered"></a>

## ✅ Asking the terminal what kind of device it is

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**What you should see:** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Asking the terminal what kind of device it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/reports/da-request-answered--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/reports/da-request-answered/README.md)

<sub>`ecma-48/reports/da-request-answered` · status verified · tests `ecma-48/reports/da-request-answered#no-parameter` ✅, `ecma-48/reports/da-request-answered#zero-parameter` ✅, `ecma-48/reports/da-request-answered#demo` ✅</sub>

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/reports/dsr-five-answered-with-status--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<a id="ecma-48-scroll-su-moves-content-up"></a>

## ✅ Scrolling the screen content up

A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. Programs that show a scrolling log or chat in part of the screen use it to make room for new lines without moving the cursor.

**What you should see:** Four lines, each saying which row it was written on (rows 10, 12, 14 and 24), were written and the screen content was then moved up 3 rows. Each line now sits 3 rows higher, next to a marker on its right that names the row it is on: row 7, 9, 11 and 21. Rows 22 to 24 are new and empty. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll in the wrong direction or by the wrong amount leaves them next to blank space.

![Scrolling the screen content up on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 17, column 1
+--------------------------------------------------------------------------------+
|Scrolling the screen content up                                                 |
|Lines were written on rows 10, 12, 14 and 24, then everything on the screen     |
|was moved up 3 rows. Each line should sit next to the marker on its right       |
|naming the row it is on now, 3 rows above the row it was written on.            |
|                                                                                |
|                                                                                |
|This line was written on row 10        <- row 7                                 |
|                                                                                |
|This line was written on row 12        <- row 9                                 |
|                                                                                |
|This line was written on row 14        <- row 11                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|This line was written on row 24        <- row 21                                |
|                                       <- row 22, new and empty                 |
|                                       <- row 23, new and empty                 |
|                                       <- row 24, new and empty                 |
+--------------------------------------------------------------------------------+
```

</details>

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/scroll/su-moves-content-up/README.md)

<sub>`ecma-48/scroll/su-moves-content-up` · status verified-provisional · tests `ecma-48/scroll/su-moves-content-up#by-count` ✅, `ecma-48/scroll/su-moves-content-up#no-parameter` ✅, `ecma-48/scroll/su-moves-content-up#demo` ✅</sub>

<a id="ecma-48-scroll-sd-moves-content-down"></a>

## ✅ Scrolling the screen content down

A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. Pagers and editors use it when you scroll back towards the start of a file, so that only the new top rows have to be drawn.

**What you should see:** Four lines, each saying which row it was written on (rows 5, 7, 9 and 23), were written and the screen content was then moved down 3 rows. The first three lines now sit 3 rows lower, next to markers on their right naming rows 8, 10 and 12; the line written on row 23 was pushed off the bottom and is gone. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll the wrong way or by the wrong amount leaves them next to blank space.

![Scrolling the screen content down on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 17, column 1
+--------------------------------------------------------------------------------+
|Scrolling the screen content down                                               |
|Lines were written on rows 5, 7, 9 and 23, then everything on the screen        |
|was moved down 3 rows. Each line should sit next to the marker on its right;    |
|the line written on row 23 was pushed off the bottom and should be gone.        |
|                                                                                |
|                                                                                |
|                                                                                |
|This line was written on row 5         <- row 8                                 |
|                                                                                |
|This line was written on row 7         <- row 10                                |
|                                                                                |
|This line was written on row 9         <- row 12                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/scroll/sd-moves-content-down/README.md)

<sub>`ecma-48/scroll/sd-moves-content-down` · status verified-provisional · tests `ecma-48/scroll/sd-moves-content-down#by-count` ✅, `ecma-48/scroll/sd-moves-content-down#no-parameter` ✅, `ecma-48/scroll/sd-moves-content-down#demo` ✅</sub>

<a id="ecma-48-scroll-su-sd-leave-cursor-in-place"></a>

## ✅ Scrolling the content leaves the cursor where it was

When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. Programs rely on this to keep writing at the place they expect after scrolling part of the display.

**What you should see:** The cursor was put on row 12, column 40, the content was moved up 5 rows, and the terminal was asked where the cursor is: the line "Terminal answered:" matches "Correct answer: row 12, column 40". Then the content was moved up 3 and down 3 rows and an X was written at the cursor; the X sits between the brackets, which were drawn afterwards around row 12, column 40. When the scroll drags the cursor along, the answer names another row and the X lands above or below the brackets.

![Scrolling the content leaves the cursor where it was on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 20, column 1
+--------------------------------------------------------------------------------+
|Scrolling the content leaves the cursor where it was                            |
|                                                                                |
|The cursor was put on row 12, column 40 and the screen content was moved;       |
|afterwards the terminal was asked where the cursor is, and an X was written.    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                      [X]  <- X should be between the brackets  |
|                                                                                |
|                                                                                |
|Correct answer:      row 12, column 40                                          |
|Terminal answered:   row 12, column 40                                          |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/scroll/su-sd-leave-cursor-in-place/README.md)

<sub>`ecma-48/scroll/su-sd-leave-cursor-in-place` · status verified-provisional · tests `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-up` ✅, `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-down` ✅, `ecma-48/scroll/su-sd-leave-cursor-in-place#demo` ✅</sub>

<a id="ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

## ✅ Going to the start of the next row in one step

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**What you should see:** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Going to the start of the next row in one step on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/scroll/nel-moves-to-start-of-next-line--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

<sub>`ecma-48/scroll/nel-moves-to-start-of-next-line` · status verified · tests `ecma-48/scroll/nel-moves-to-start-of-next-line#one-step` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#two-steps` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#demo` ✅</sub>

<a id="ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

## ✅ Stepping the cursor up one row

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**What you should see:** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Stepping the cursor up one row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/scroll/ri-moves-cursor-up-one-line--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

<sub>`ecma-48/scroll/ri-moves-cursor-up-one-line` · status verified · tests `ecma-48/scroll/ri-moves-cursor-up-one-line#one-step` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#three-steps` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#demo` ✅</sub>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ✅ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/sgr/sgr-one-selects-bold--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status verified-provisional · tests `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ✅, `ecma-48/sgr/sgr-one-selects-bold#demo` ✅</sub>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ✅ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status verified-provisional · tests `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ✅, `ecma-48/sgr/sgr-four-selects-underline#demo` ✅</sub>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ✅ Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

(:route :decrqss); No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Blinking text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/sgr/sgr-five-selects-blink--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable. |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status verified-provisional · tests `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ✅, `ecma-48/sgr/sgr-five-selects-blink#demo` ✅</sub>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ✅ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/sgr/sgr-seven-selects-negative-image--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status verified-provisional · tests `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ✅, `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ✅</sub>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ✅ Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

(:route :decrqss); No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Switching all text styles off at once on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/sgr/sgr-zero-cancels-all-renditions--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable. |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status verified-provisional · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ✅</sub>

<a id="ecma-48-sgr-sgr-cancel-codes-clear-one-rendition"></a>

## ✅ Switching one text style off

A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over.

**What you should see:** Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain.

(:route :decrqss); No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Switching one text style off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/sgr/sgr-cancel-codes-clear-one-rendition--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable. |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)

<sub>`ecma-48/sgr/sgr-cancel-codes-clear-one-rendition` · status verified-provisional · tests `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo` ✅</sub>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/tabs/hts-sets-tab-stop--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status verified · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<a id="ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

## ✅ Removing one tab stop

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/tabs/tbc-zero-clears-stop-at-cursor--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

<sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor` · status verified · tests `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#zero-parameter` ✅, `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#demo` ✅</sub>

<a id="ecma-48-tabs-tbc-no-parameter-means-zero"></a>

## ❌ Removing one tab stop with the short form

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop with the short form on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/tabs/tbc-no-parameter-means-zero--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

<sub>`ecma-48/tabs/tbc-no-parameter-means-zero` · status verified · tests `ecma-48/tabs/tbc-no-parameter-means-zero#no-parameter` ❌, `ecma-48/tabs/tbc-no-parameter-means-zero#demo` ❌</sub>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-48/tabs/tbc-three-clears-all-stops--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status verified · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-35/designation/scs-into-g0-takes-effect-at-once--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status verified-provisional · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-35/designation/scs-into-g1-waits-for-shift-out--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status verified-provisional · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅</sub>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-35/designation/locking-shifts-invoke-g0-and-g1--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status verified-provisional · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-35/designation/designation-survives-locking-shifts--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status verified-provisional · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅</sub>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ✅ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-35/invocation/ls2-invokes-g2-until-shift-in--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ✅, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ✅</sub>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ✅ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-35/invocation/ss2-invokes-g2-for-one-character--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ✅, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ✅</sub>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ✅ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-35/invocation/ls3-invokes-g3-until-shift-in--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ✅, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ✅</sub>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ✅ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/ecma-35/invocation/ss3-invokes-g3-for-one-character--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ✅, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ✅</sub>

<a id="dec-vt52-cursor-cursor-moves-stop-at-edges"></a>

## ❌ VT52 arrow commands move one step and stop at the edge

The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. At the edge of the screen the cursor simply stays put, so a program can push it against an edge without wrapping or scrolling.

**What you should see:** A plus sign marks the middle of a small cross; the letters U, D, R and L cover the dots directly above, below, right and left of it, each written after one VT52 move from the plus sign. The letter E covers the dot in the top-right corner of the screen: it was moved up and right three times each from row 2, column 78, more than there was room for. When the moves do nothing, the letters pile up on the plus sign; when they do not stop at the edge, E is missing from its corner.

![VT52 arrow commands move one step and stop at the edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt52/cursor/cursor-moves-stop-at-edges--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt52/cursor/cursor-moves-stop-at-edges/README.md)

<sub>`dec-vt52/cursor/cursor-moves-stop-at-edges` · status verified-provisional · tests `dec-vt52/cursor/cursor-moves-stop-at-edges#up` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#down` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#right` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#left` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#top-left-edge` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#bottom-right-edge` ❌, `dec-vt52/cursor/cursor-moves-stop-at-edges#demo` ❌</sub>

<a id="dec-vt52-cursor-esc-h-homes-cursor"></a>

## ❌ The VT52 home command

The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. Programs written for it use it before redrawing the screen.

**What you should see:** The letter H covers the dot in the top-left corner: it was written after the VT52 home command, sent with the cursor near the bottom of the screen. When the command is ignored, H appears near the bottom instead and the dot stays visible.

![The VT52 home command on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt52/cursor/esc-h-homes-cursor--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt52/cursor/esc-h-homes-cursor/README.md)

<sub>`dec-vt52/cursor/esc-h-homes-cursor` · status verified-provisional · tests `dec-vt52/cursor/esc-h-homes-cursor#from-middle` ❌, `dec-vt52/cursor/esc-h-homes-cursor#demo` ❌</sub>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ❌ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt52/cursor/esc-y-addresses-line-and-column--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt52/cursor/esc-y-addresses-line-and-column/README.md)

<sub>`dec-vt52/cursor/esc-y-addresses-line-and-column` · status verified-provisional · tests `dec-vt52/cursor/esc-y-addresses-line-and-column#middle` ❌, `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces` ❌, `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right` ❌, `dec-vt52/cursor/esc-y-addresses-line-and-column#demo` ❌</sub>

<a id="dec-vt52-cursor-esc-y-ignores-out-of-range-values"></a>

## ❔ A VT52 jump past the edge keeps that coordinate

If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. This differs from the ANSI cursor jump, which stops at the edge.

**What you should see:** The letter A covers the dot on row 6, column 30: the cursor was on row 6 when a VT52 jump asked for row 25 (one past the bottom) and column 30, so only the column changed. The letter B covers the dot on row 9, column 31: a jump asked for row 9 and column 81 (one past the right edge), so only the row changed. When the terminal stops at the edge instead, A lands on the bottom row and B in the last column.

![A VT52 jump past the edge keeps that coordinate on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt52/cursor/esc-y-ignores-out-of-range-values--demo.svg)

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

- Test *demo*: reprobed after DECSCL: level 2

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md)

<sub>`dec-vt52/cursor/esc-y-ignores-out-of-range-values` · status verified-provisional · tests `dec-vt52/cursor/esc-y-ignores-out-of-range-values#line-out-of-range` ❔, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#column-out-of-range` ❔, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo` ❔</sub>

<a id="dec-vt52-cursor-esc-i-moves-cursor-up"></a>

## ❌ The VT52 reverse line feed moves up a row

The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping.

**What you should see:** The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot.

![The VT52 reverse line feed moves up a row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt52/cursor/esc-i-moves-cursor-up--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt52/cursor/esc-i-moves-cursor-up/README.md)

<sub>`dec-vt52/cursor/esc-i-moves-cursor-up` · status verified-provisional · tests `dec-vt52/cursor/esc-i-moves-cursor-up#one-line` ❌, `dec-vt52/cursor/esc-i-moves-cursor-up#demo` ❌</sub>

<a id="dec-vt52-erase-esc-j-erases-to-end-of-screen"></a>

## ❌ The VT52 erase to the end of the screen

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

**What you should see:** Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

![The VT52 erase to the end of the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt52/erase/esc-j-erases-to-end-of-screen--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md)

<sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen` · status draft · tests `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays` ❌, `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases` ❌, `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo` ❌</sub>

<a id="dec-vt52-erase-esc-k-erases-to-end-of-line"></a>

## ❌ The VT52 erase to the end of the line

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

**What you should see:** Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

![The VT52 erase to the end of the line on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt52/erase/esc-k-erases-to-end-of-line--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt52/erase/esc-k-erases-to-end-of-line/README.md)

<sub>`dec-vt52/erase/esc-k-erases-to-end-of-line` · status draft · tests `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays` ❌, `dec-vt52/erase/esc-k-erases-to-end-of-line#erases` ❌, `dec-vt52/erase/esc-k-erases-to-end-of-line#demo` ❌</sub>

<a id="dec-vt52-modes-esc-less-than-returns-to-ansi-mode"></a>

## ❔ Leaving VT52 mode

A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. Without it, a program that switched to VT52 commands could never get the normal commands back.

**What you should see:** The letter A covers the dot on row 6, column 11. The terminal was switched to VT52 commands, the cursor placed on row 6, column 10 with a VT52 jump, the terminal switched back with the VT52 "enter ANSI mode" command, and the cursor moved right one column with the normal command before A was written. When the switch back fails, the normal command shows up as stray characters and A is elsewhere.

![Leaving VT52 mode on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt52/modes/esc-less-than-returns-to-ansi-mode--demo.svg)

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

- Test *demo*: reprobed after DECSCL: level 2

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md)

<sub>`dec-vt52/modes/esc-less-than-returns-to-ansi-mode` · status verified-provisional · tests `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#ansi-cuf-works` ❔, `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo` ❔</sub>

<a id="dec-vt52-reports-esc-z-identifies-as-vt52"></a>

## 🚫 Identifying VT52 compatibility mode

A program can ask whether a terminal is using the older VT52 commands. A VT100 in that compatibility mode answers with a fixed three-character code. A physical VT52 has a different identifier.

**What you should see:** The terminal was switched to VT52 commands and asked to identify itself. The line "Terminal answered:" shows ESC / Z, matching the correct compatibility-mode answer printed above it. "(no answer)" or a different code does not match the VT100's VT52-mode reply.

![Identifying VT52 compatibility mode on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt52/reports/esc-z-identifies-as-vt52--demo.svg)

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
|Terminal answered:   (no answer)                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *answered*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt52/reports/esc-z-identifies-as-vt52/README.md)

<sub>`dec-vt52/reports/esc-z-identifies-as-vt52` · status verified-provisional · tests `dec-vt52/reports/esc-z-identifies-as-vt52#answered` 🚫, `dec-vt52/reports/esc-z-identifies-as-vt52#demo` 🚫</sub>

<a id="dec-vt52-scroll-esc-i-at-top-scrolls-down"></a>

## ❌ The VT52 reverse line feed scrolls back at the top

On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. Programs use it to scroll back through text.

**What you should see:** The top row is empty except for an S written there after the scroll, and the line "was on row 1" now sits on row 2, "was on row 2" on row 3. When the command does not scroll, the title and those lines stay where they were and S overwrites the title's first letter.

![The VT52 reverse line feed scrolls back at the top on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt52/scroll/esc-i-at-top-scrolls-down--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md)

<sub>`dec-vt52/scroll/esc-i-at-top-scrolls-down` · status verified-provisional · tests `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls` ❌, `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo` ❌</sub>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ✅ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/charset/special-graphics-draws-lines--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ✅, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ✅, `dec-vt100/charset/special-graphics-draws-lines#demo` ✅</sub>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ✅ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "Price: £5" followed by "(ABC unchanged)": the line was written with the British set selected, using # for the pound sign. When the set is not supported, it reads "Price: #5".

![The British character set shows a pound sign for # on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/charset/scs-uk-set-shows-pound--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 1
+--------------------------------------------------------------------------------+
|The British character set shows a pound sign for #                              |
|                                                                                |
|The next line was written with the British (United Kingdom) set selected,       |
|using # for the pound sign. It should read: Price: (pound sign)5                |
|                                                                                |
|Price: £5   (ABC unchanged)                                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status verified-provisional · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ✅, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ✅</sub>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/cup-clamps-to-screen--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status verified · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<a id="dec-vt100-cursor-cup-zero-parameter-means-one"></a>

## ✅ A zero row or column in a cursor jump means 1

DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this.

**What you should see:** On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![A zero row or column in a cursor jump means 1 on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/cup-zero-parameter-means-one--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/cup-zero-parameter-means-one/README.md)

<sub>`dec-vt100/cursor/cup-zero-parameter-means-one` · status verified · tests `dec-vt100/cursor/cup-zero-parameter-means-one#both-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#line-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#column-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#demo` ✅</sub>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/cup-honours-origin-mode--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status verified · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<a id="dec-vt100-cursor-cuu-stops-at-top-margin"></a>

## ✅ Moving the cursor up stops at the top of the scrolling region

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Moving the cursor up stops at the top of the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/cuu-stops-at-top-margin--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

<sub>`dec-vt100/cursor/cuu-stops-at-top-margin` · status verified · tests `dec-vt100/cursor/cuu-stops-at-top-margin#inside-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#screen-top` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#above-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#demo` ✅</sub>

<a id="dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

## ✅ Moving the cursor down stops at the bottom of the scrolling region

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Moving the cursor down stops at the bottom of the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/cud-stops-at-bottom-margin--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

<sub>`dec-vt100/cursor/cud-stops-at-bottom-margin` · status verified · tests `dec-vt100/cursor/cud-stops-at-bottom-margin#inside-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#screen-bottom` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#below-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#demo` ✅</sub>

<a id="dec-vt100-cursor-cuf-stops-at-right-margin"></a>

## ✅ Moving the cursor right stops at the right edge

When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. Programs use this to reach the right edge without knowing how wide the screen is.

**What you should see:** The letters A and B sit in the last column of rows 5 and 7, at the far right, each at the end of the arrow that points to its place. A was moved right 200 columns from the start of its row, B 40 columns from column 60. When the cursor wraps instead of stopping, the letters land at the start of rows 6 and 8, under the arrows.

![Moving the cursor right stops at the right edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/cuf-stops-at-right-margin--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/cuf-stops-at-right-margin/README.md)

<sub>`dec-vt100/cursor/cuf-stops-at-right-margin` · status verified · tests `dec-vt100/cursor/cuf-stops-at-right-margin#from-start-of-line` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#near-the-edge` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#demo` ✅</sub>

<a id="dec-vt100-cursor-cub-stops-at-left-margin"></a>

## ✅ Moving the cursor left stops at the left edge

When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. Programs rely on this to return to the start of a line without counting.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was moved left 99 columns from column 40, B 3 columns from column 2. When the cursor wraps back instead of stopping, a letter lands at the end of the row above and its dot stays visible.

![Moving the cursor left stops at the left edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/cub-stops-at-left-margin--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/cub-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/cub-stops-at-left-margin` · status verified · tests `dec-vt100/cursor/cub-stops-at-left-margin#far-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#just-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#demo` ✅</sub>

<a id="dec-vt100-cursor-cursor-moves-treat-zero-as-one"></a>

## ✅ A cursor move of zero steps moves one step

DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. Software written for DEC terminals sometimes sends 0, and on a terminal that reads it literally the cursor would not move at all.

**What you should see:** A plus sign marks the middle of a small cross on row 10. The letters U, D, R and L cover the dots directly above, below, right and left of it: each was written after moving the cursor 0 steps from the plus sign. When 0 means no movement, the letters all land on the plus sign itself (only the last, L, stays visible there) and the four dots remain.

![A cursor move of zero steps moves one step on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/cursor-moves-treat-zero-as-one--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md)

<sub>`dec-vt100/cursor/cursor-moves-treat-zero-as-one` · status verified · tests `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuu-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cud-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuf-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cub-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#demo` ✅</sub>

<a id="dec-vt100-cursor-cursor-moves-never-scroll"></a>

## ✅ Moving the cursor never scrolls the screen

Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. Only line feeds and the index commands scroll; full-screen programs depend on this to move around without disturbing what is drawn.

**What you should see:** The title stays on the top row and the line "bottom row: this text must stay on row 24" stays on the bottom row, with the letters T and B covering the dots that mark where the cursor ended after moving 5 rows up from the top and 5 rows down from the bottom. When cursor movement scrolls, the title or the bottom line moves off its row and a blank row appears.

![Moving the cursor never scrolls the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/cursor-moves-never-scroll--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-never-scroll/README.md)

<sub>`dec-vt100/cursor/cursor-moves-never-scroll` · status verified-provisional · tests `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#demo` ✅</sub>

<a id="dec-vt100-cursor-bs-stops-at-left-margin"></a>

## ✅ Backspace in the first column stays put

Backspace moves the cursor one place to the left. In the first column there is nowhere to go, so a DEC terminal leaves the cursor where it is instead of jumping to the end of the line above; programs that send extra backspaces to be sure they reached the start of a line depend on it.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was written after five backspaces from column 3, B after three backspaces from column 1. When backspace wraps to the line above, a letter turns up at the end of the row above its dot and the dot stays visible.

![Backspace in the first column stays put on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/bs-stops-at-left-margin--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/bs-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/bs-stops-at-left-margin` · status verified · tests `dec-vt100/cursor/bs-stops-at-left-margin#at-column-one` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#several-past-the-edge` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#demo` ✅</sub>

<a id="dec-vt100-cursor-vt-and-ff-act-as-line-feed"></a>

## ✅ Vertical tab and form feed act as a line feed

Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. A DEC terminal simply moves the cursor down one row for each of them, as for an ordinary line feed, so text meant for a printer still comes out readable on the screen.

**What you should see:** The letters V and F cover the dots on rows 6 and 9, column 20: each was written after one vertical tab or form feed sent from the row above, column 20. The legend stays on screen. When form feed clears the screen, everything above F disappears; when either control jumps elsewhere, its letter lands on another row and its dot stays visible.

![Vertical tab and form feed act as a line feed on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/vt-and-ff-act-as-line-feed--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md)

<sub>`dec-vt100/cursor/vt-and-ff-act-as-line-feed` · status verified · tests `dec-vt100/cursor/vt-and-ff-act-as-line-feed#vt` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo` ✅</sub>

<a id="dec-vt100-cursor-decsc-saves-cursor-position"></a>

## ✅ Saving and restoring the cursor position

A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly.

**What you should see:** The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write "far away". When restoring fails, A appears right after "far away" in the bottom-right corner, or at the top-left corner, and the dot stays visible.

![Saving and restoring the cursor position on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/decsc-saves-cursor-position--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-cursor-position/README.md)

<sub>`dec-vt100/cursor/decsc-saves-cursor-position` · status verified · tests `dec-vt100/cursor/decsc-saves-cursor-position#restores-position` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#after-writing` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#demo` ✅</sub>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ❔ Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

attribute expectations skipped: the grid backend reports no attributes; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Saving and restoring the text style on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/decsc-saves-graphic-rendition--demo.svg)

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

**Why this could not be scored**

- Test *restores-blink*: this could not be checked: no route: needs one of :checksum
- Test *restores-reverse*: this could not be checked: no route: needs one of :checksum
- Test *restores-plain*: this could not be checked: no route: needs one of :checksum

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable. |

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink` ❔, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse` ❔, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain` ❔, `dec-vt100/cursor/decsc-saves-graphic-rendition#demo` ✅</sub>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ✅ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/decsc-saves-character-set--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ✅, `dec-vt100/cursor/decsc-saves-character-set#demo` ✅</sub>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ✅ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

![Saving and restoring origin mode on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/cursor/decsc-saves-origin-mode--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status verified · tests `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#demo` ✅</sub>

<a id="dec-vt100-erase-ed-leaves-cursor-in-place"></a>

## ✅ Erasing part of the screen leaves the cursor where it is

A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. The cursor does not move, so the program can carry on writing at the same place.

**What you should see:** The rows above row 8 and the start of row 8 were erased, then the letter B was written: it sits right after the arrow on row 8. Rows 9 to 15 still show their x's. Everything after row 16, column 40 was erased, then A was written: it sits right after the arrow on row 16. When an erase moves the cursor, B or A appears somewhere else, often in a corner.

![Erasing part of the screen leaves the cursor where it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/erase/ed-leaves-cursor-in-place--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/erase/ed-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-leaves-cursor-in-place` · status verified · tests `dec-vt100/erase/ed-leaves-cursor-in-place#ed-default` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-zero` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-one` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#demo` ✅</sub>

<a id="dec-vt100-erase-ed-two-leaves-cursor-in-place"></a>

## ✅ Clearing the whole screen does not move the cursor

Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. Some other terminals (the IBM PC's ANSI.SYS, for one) do move it home, so a program that relies on either behaviour can draw in the wrong place.

**What you should see:** The screen was full of x's and was cleared while the cursor was on row 12, column 40; then the letter A was written. A sits right after the arrow on row 12. When clearing moves the cursor home, A appears in the top-left corner (overwriting the title's first letter) and nothing follows the arrow.

![Clearing the whole screen does not move the cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/erase/ed-two-leaves-cursor-in-place--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-two-leaves-cursor-in-place` · status verified · tests `dec-vt100/erase/ed-two-leaves-cursor-in-place#mid-screen` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#last-line` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo` ✅</sub>

<a id="dec-vt100-erase-el-leaves-cursor-in-place"></a>

## ✅ Erasing part of a line leaves the cursor where it is

A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. The cursor stays where it was, so the program can write straight away.

**What you should see:** Rows 6, 8 and 10 were full of x's. On row 6 everything from column 40 on was erased, on row 8 everything up to column 40, and row 10 completely, each time with the cursor on column 40; then A, B and C were written. A follows the remaining x's on row 6; B and C sit right after their arrows on rows 8 and 10. When an erase moves the cursor, the letter appears at the start or end of its row instead.

![Erasing part of a line leaves the cursor where it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/erase/el-leaves-cursor-in-place--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/erase/el-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/el-leaves-cursor-in-place` · status verified · tests `dec-vt100/erase/el-leaves-cursor-in-place#el-zero` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-one` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-two` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#demo` ✅</sub>

<a id="dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

## ✅ Arrow keys switch their reports

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Arrow keys switch their reports on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/keyboard/decckm-selects-cursor-encoding--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

<sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding` · status draft · tests `dec-vt100/keyboard/decckm-selects-cursor-encoding#scored` ✅, `dec-vt100/keyboard/decckm-selects-cursor-encoding#demo` ✅</sub>

<a id="dec-vt100-keyboard-deckpam-selects-application-keypad"></a>

## ❌ The keypad can send application reports

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. They send short escape reports instead of a number and carriage return.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad can send application reports on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/keyboard/deckpam-selects-application-keypad--demo.svg)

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

- Test *scored*: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `1 (fail) [hex: 31] (gui)`
- Test *demo*: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `1 (fail) [hex: 31] (gui)`

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/keyboard/deckpam-selects-application-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpam-selects-application-keypad` · status draft · tests `dec-vt100/keyboard/deckpam-selects-application-keypad#scored` ❌, `dec-vt100/keyboard/deckpam-selects-application-keypad#demo` ❌</sub>

<a id="dec-vt100-keyboard-deckpnm-restores-numeric-keypad"></a>

## ✅ The keypad returns to numbers

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad returns to numbers on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/keyboard/deckpnm-restores-numeric-keypad--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpnm-restores-numeric-keypad` · status draft · tests `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored` ✅, `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo` ✅</sub>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/lines/decdwl-halves-line-width--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status verified · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<a id="dec-vt100-lines-decdhl-halves-line-width"></a>

## ❌ Double-height lines hold half as many characters

A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. Each of those rows holds only half as many characters as an ordinary line.

**What you should see:** Rows 5 and 6 together show "BIG" in double-height letters (the top halves on row 5, the bottom halves on row 6), each row ending in half of a big Z at the right edge of the screen. When double height is not supported, "BIG" appears twice in ordinary letters and each Z sits in column 40, the middle of the screen.

![Double-height lines hold half as many characters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/lines/decdhl-halves-line-width--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/lines/decdhl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdhl-halves-line-width` · status verified · tests `dec-vt100/lines/decdhl-halves-line-width#top-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#bottom-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#demo` ❌</sub>

<a id="dec-vt100-lines-erase-restores-single-width"></a>

## ❔ Clearing the screen makes wide lines normal again

When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. A program that clears the screen therefore starts with ordinary lines everywhere and does not inherit a heading's double width.

**What you should see:** Row 5 was a double-width line before the screen was cleared. After the clear, "ordinary again" on row 5 is in normal-width letters and a Z, written after a jump to column 999 on that row, is at the far right of the screen. When the line stays double-width, the text is wide and Z sits where column 40 ends.

![Clearing the screen makes wide lines normal again on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/lines/erase-restores-single-width--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/lines/erase-restores-single-width/README.md)

<sub>`dec-vt100/lines/erase-restores-single-width` · status verified · tests `dec-vt100/lines/erase-restores-single-width#ed-two` ❔, `dec-vt100/lines/erase-restores-single-width#ed-zero-from-above` ❔, `dec-vt100/lines/erase-restores-single-width#demo` ❔</sub>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ❌ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/modes/deccolm-selects-column-count--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status verified · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ❌, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ❌</sub>

<a id="dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

## ❔ Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**What you should see:** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

![Switching the line width clears the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/modes/deccolm-clears-screen-and-homes--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status verified-provisional · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ❔, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ❔, `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ❔, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ❔</sub>

<a id="dec-vt100-modes-lnm-applies-to-vt-and-ff"></a>

## ✅ New-line mode also applies to vertical tab and form feed

On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. The terminal treats vertical tab and form feed as line feeds, so in this mode they too go to the start of the next line.

**What you should see:** The letters V and F cover the dots at the start of rows 6 and 9: each was written after one vertical tab or form feed sent from column 30 of the row above, with new-line mode on. When new-line mode does not apply to them, the letters land in column 30 of those rows and the dots stay visible.

![New-line mode also applies to vertical tab and form feed on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/modes/lnm-applies-to-vt-and-ff--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md)

<sub>`dec-vt100/modes/lnm-applies-to-vt-and-ff` · status verified · tests `dec-vt100/modes/lnm-applies-to-vt-and-ff#vt` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#ff` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#demo` ✅</sub>

<a id="dec-vt100-modes-decscnm-is-a-mode"></a>

## ✅ Switching the whole screen to dark-on-light

A DEC terminal can turn its whole screen to dark letters on a light background and back. Programs use it as a visual bell, flashing the screen instead of beeping. This checks that the terminal keeps track of the setting; how the screen actually looks is checked from the pictures.

**What you should see:** The whole screen is light with dark letters, and the text says so. When the screen stays dark with light letters, the setting was ignored.

![Switching the whole screen to dark-on-light on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/modes/decscnm-is-a-mode--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/modes/decscnm-is-a-mode/README.md)

<sub>`dec-vt100/modes/decscnm-is-a-mode` · status verified-provisional · tests `dec-vt100/modes/decscnm-is-a-mode#set` ✅, `dec-vt100/modes/decscnm-is-a-mode#reset` ✅, `dec-vt100/modes/decscnm-is-a-mode#demo` ✅</sub>

<a id="dec-vt100-modes-decanm-reset-enters-vt52-mode"></a>

## ❌ Switching to the older VT52 command set

A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. After the switch, a VT52 command such as "cursor up" is obeyed; switching back restores the normal commands.

**What you should see:** The letter A covers the dot on row 8, column 20. It was written after the switch to VT52 commands, two VT52 "cursor up" commands from row 10, and the switch back. When the switch is ignored, the VT52 commands do nothing and A lands on row 10, under the dot; stray characters may also appear there.

![Switching to the older VT52 command set on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/modes/decanm-reset-enters-vt52-mode--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/modes/decanm-reset-enters-vt52-mode/README.md)

<sub>`dec-vt100/modes/decanm-reset-enters-vt52-mode` · status verified · tests `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up` ❌, `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo` ❌</sub>

<a id="dec-vt100-rendering-decscnm-reverses-screen"></a>

## ❔ Reversing the screen colours

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**What you should see:** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Reversing the screen colours on libghostty-vt, Ghostty's terminal library (no window) (test scored)](dec-vt420.lisp.evidence/dec-vt100/rendering/decscnm-reverses-screen--scored-appearance.svg)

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

![Reversing the screen colours on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/rendering/decscnm-reverses-screen--demo-appearance.svg)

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

- Test *scored*: visual-unconfirmed
- Test *demo*: visual-unconfirmed

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| appearance | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| appearance | visual-unconfirmed | capture has no reviewed regression comparison |
| appearance | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| appearance | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/rendering/decscnm-reverses-screen/README.md)

<sub>`dec-vt100/rendering/decscnm-reverses-screen` · status draft · tests `dec-vt100/rendering/decscnm-reverses-screen#scored` incomparable, `dec-vt100/rendering/decscnm-reverses-screen#demo` incomparable</sub>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ❔ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

![A line of wider letters on libghostty-vt, Ghostty's terminal library (no window) (test scored)](dec-vt420.lisp.evidence/dec-vt100/rendering/decdwl-doubles-glyph-width--scored-appearance.svg)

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

![A line of wider letters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/rendering/decdwl-doubles-glyph-width--demo-appearance.svg)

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

- Test *scored*: visual-unconfirmed
- Test *demo*: visual-unconfirmed

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| appearance | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| appearance | visual-unconfirmed | capture has no reviewed regression comparison |
| appearance | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| appearance | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#scored` incomparable, `dec-vt100/rendering/decdwl-doubles-glyph-width#demo` incomparable</sub>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ❔ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

![Two rows make one tall line on libghostty-vt, Ghostty's terminal library (no window) (test scored)](dec-vt420.lisp.evidence/dec-vt100/rendering/decdhl-draws-two-halves--scored-appearance.svg)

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

![Two rows make one tall line on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/rendering/decdhl-draws-two-halves--demo-appearance.svg)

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

- Test *scored*: visual-unconfirmed
- Test *demo*: visual-unconfirmed

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| appearance | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| appearance | visual-unconfirmed | capture has no reviewed regression comparison |
| appearance | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| appearance | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#scored` incomparable, `dec-vt100/rendering/decdhl-draws-two-halves#demo` incomparable</sub>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/reports/cpr-honours-origin-mode--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status verified · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT420

A VT420 answers a device-identification question with 64, followed by numbers for its optional features. This tells programs which generation of terminal they are using.

**What you should see:** The terminal's answer starts with ESC \[ ? 6 4, like the correct answer above it. Numbers after 64 describe optional features and may differ.

![Identifying as a VT420 on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/reports/da1-vt100-parameters--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|Identifying as a VT420                                                          |
|                                                                                |
|The terminal was asked what kind of device it is.                               |
|                                                                                |
|Correct answer:      ESC [ ? 6 4 ; ... c                                        |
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

- Test *da1*: expected an answer like `ESC [ ? 6 4 ; … c`; it answered `ESC [ ? 6 2 ; 2 2 c`
- Test *demo*: expected an answer like `ESC [ ? 6 4 ; … c`; it answered `ESC [ ? 6 2 ; 2 2 c`

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt420)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status verified · overridden in dec-vt420 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<a id="dec-vt100-reset-ris-resets-margins-and-origin-mode"></a>

## ✅ A full reset removes the scrolling region

The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. Settings the user chose in the terminal's setup screen (such as automatic wrapping and tab stops) come back from that setup, so they are not checked here.

**What you should see:** The screen was reset with a scrolling region (rows 5 to 10) and origin mode on; afterwards this explanation was drawn and the letter A written after a jump to row 99. A covers the dot at the start of the bottom row. When the region or origin mode survives the reset, A lands on row 10 or is mixed into the explanation, and the dot stays visible.

![A full reset removes the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/reset/ris-resets-margins-and-origin-mode--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/ris-resets-margins-and-origin-mode` · status verified-provisional · tests `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#demo` ✅</sub>

<a id="dec-vt100-reset-decaln-fills-screen-with-e"></a>

## ✅ The screen-alignment test pattern

DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. Terminal test suites use the same command to fill the screen quickly, so emulators are expected to support it.

**What you should see:** The whole screen is filled with the letter E, except for a box in the middle holding this explanation. A star sits in the top-left corner: it was written right after the pattern was drawn, so the cursor was at home. When the pattern is not supported, the screen is empty around the box; when the cursor stays where it was, the star is elsewhere.

![The screen-alignment test pattern on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/reset/decaln-fills-screen-with-e--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/reset/decaln-fills-screen-with-e/README.md)

<sub>`dec-vt100/reset/decaln-fills-screen-with-e` · status verified-provisional · tests `dec-vt100/reset/decaln-fills-screen-with-e#homes` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#fills` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#demo` ✅</sub>

<a id="dec-vt100-reset-decaln-resets-margins-and-origin-mode"></a>

## ✅ The test pattern also removes the scrolling region

Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. Test programs use the pattern as a quick way to start from a known screen, so the cursor rules afterwards must be the ordinary ones.

**What you should see:** The screen is full of E's except a box in the middle holding this explanation. The bottom-left corner shows the letter A instead of an E: before the pattern, rows 5 to 10 were a scrolling region with origin mode on, and A was written after a jump to row 99 once the pattern had been drawn. When the region or origin mode survives, A replaces an E at the start of row 10 instead and the bottom-left corner shows E.

![The test pattern also removes the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/reset/decaln-resets-margins-and-origin-mode--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/decaln-resets-margins-and-origin-mode` · status verified · tests `dec-vt100/reset/decaln-resets-margins-and-origin-mode#origin-mode-reset` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#margins-removed` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#demo` ✅</sub>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner (or at the top of the region when origin mode is on), so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark a region, rows 5 to 10, and the letter O covers the dot at the start of row 5: it was written after the region was set again with origin mode on. When setting a region leaves the cursor where it was, H and O appear near the bottom of the screen and the dots stay visible.

![Setting a scrolling region sends the cursor home on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/scroll/decstbm-homes-cursor--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 16, column 1
+--------------------------------------------------------------------------------+
|H  Setting a scrolling region sends the cursor home                             |
|^ H belongs on this dot: the first region was set from near the bottom          |
|                                                                                |
|======================= scrolling region: rows 5 to 10 =======================  |
|O  <- O belongs here: the region was set again with origin mode on              |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|======================= end of the scrolling region ==========================  |
|                                                                                |
|Before each region was set, the cursor was near the bottom-right corner.        |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-set` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<a id="dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

## ✅ A scrolling region must be at least two rows

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

![A scrolling region must be at least two rows on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/scroll/decstbm-rejects-single-line-region--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

<sub>`dec-vt100/scroll/decstbm-rejects-single-line-region` · status verified · tests `dec-vt100/scroll/decstbm-rejects-single-line-region#one-line` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#bottom-above-top` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#demo` ✅</sub>

<a id="dec-vt100-scroll-decstbm-defaults-to-full-screen"></a>

## ✅ Leaving out the region's limits means the whole screen

When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. Sending it with no numbers at all is how programs switch the region off again before they exit.

**What you should see:** The letters A and B cover the dots on the bottom row and C covers the dot on row 10. Each was written after moving the cursor down 99 rows: after a region was cleared with no limits (A), after a region with only a top row, 5 (B), and after a region with only a bottom row, 10 (C). When a missing limit is not taken as the edge of the screen, a letter stops on an earlier row and its dot stays visible.

![Leaving out the region's limits means the whole screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/scroll/decstbm-defaults-to-full-screen--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md)

<sub>`dec-vt100/scroll/decstbm-defaults-to-full-screen` · status verified · tests `dec-vt100/scroll/decstbm-defaults-to-full-screen#no-parameters` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#top-only` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#bottom-only` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#demo` ✅</sub>

<a id="dec-vt100-scroll-ind-moves-down-one-line"></a>

## ✅ Index: moving down one row

With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. Later DEC terminals keep that column even with the setting on, but the VT100 is documented as an exception, so this check uses the setting off.

**What you should see:** The letters A and B cover the dots on rows 6 and 10, column 20: A was written after one index from row 5, B after two from row 8. When index does not move the cursor, the letters land on rows 5 and 8; when it also returns to the first column, they land at the start of the row.

![Index: moving down one row on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/scroll/ind-moves-down-one-line--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/scroll/ind-moves-down-one-line/README.md)

<sub>`dec-vt100/scroll/ind-moves-down-one-line` · status verified · tests `dec-vt100/scroll/ind-moves-down-one-line#one-step` ✅, `dec-vt100/scroll/ind-moves-down-one-line#two-steps` ✅, `dec-vt100/scroll/ind-moves-down-one-line#demo` ✅</sub>

<a id="dec-vt100-scroll-ind-stays-on-bottom-margin"></a>

## ✅ Moving down at the bottom of the region keeps the cursor there

When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. This is how a terminal keeps showing new output at the bottom of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region, ending with 3 on row 10, the region's last row: each digit was written after an index at the bottom row, so the earlier ones moved up with the scroll. Nothing is below the lower bar. When the cursor leaves the region, the digits land below the lower bar.

![Moving down at the bottom of the region keeps the cursor there on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/scroll/ind-stays-on-bottom-margin--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/scroll/ind-stays-on-bottom-margin/README.md)

<sub>`dec-vt100/scroll/ind-stays-on-bottom-margin` · status verified · tests `dec-vt100/scroll/ind-stays-on-bottom-margin#ind` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#nel` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#lf` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#screen-bottom` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#demo` ✅</sub>

<a id="dec-vt100-scroll-ind-scrolls-only-the-region"></a>

## ✅ Scrolling up moves only the rows of the scrolling region

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

![Scrolling up moves only the rows of the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/scroll/ind-scrolls-only-the-region--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ind-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ind-scrolls-only-the-region#ind` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#nel` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#lf` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#demo` ✅</sub>

<a id="dec-vt100-scroll-ri-stays-on-top-margin"></a>

## ✅ Moving up at the top of the region keeps the cursor there

Reverse index moves the cursor up one row. When the cursor is already on the first row of the scrolling region, the region's text scrolls down instead and the cursor stays on that first row, which is how programs insert a line at the top of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region going up to 3 on row 5, the region's first row: each was written after a reverse index on that row, so the earlier ones moved down with the scroll. Nothing is above the upper bar. When the cursor leaves the region, the digits land above the upper bar.

![Moving up at the top of the region keeps the cursor there on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/scroll/ri-stays-on-top-margin--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/scroll/ri-stays-on-top-margin/README.md)

<sub>`dec-vt100/scroll/ri-stays-on-top-margin` · status verified · tests `dec-vt100/scroll/ri-stays-on-top-margin#at-top-margin` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#screen-top` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#demo` ✅</sub>

<a id="dec-vt100-scroll-ri-scrolls-only-the-region"></a>

## ✅ Scrolling down moves only the rows of the scrolling region

Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. Editors use it to scroll a window backwards while keeping their header and status line fixed.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them rows 5 and 6 are empty and "region row 5" to "region row 8" now sit on rows 7 to 10, because the region scrolled down twice. When the whole screen scrolls instead, the outside lines move down too; when nothing scrolls, the region still starts with "region row 5" on row 5.

![Scrolling down moves only the rows of the scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/scroll/ri-scrolls-only-the-region--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/scroll/ri-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ri-scrolls-only-the-region` · status verified-provisional · tests `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#demo` ✅</sub>

<a id="dec-vt100-scroll-index-outside-region-never-scrolls"></a>

## ✅ Outside the scrolling region nothing scrolls

Once a scrolling region is set, only the region scrolls. If the cursor has been placed on a row outside the region, for example on a status line at the bottom, line feeds and reverse index move it but never scroll anything: at the edge of the screen the cursor simply stays put.

**What you should see:** The title stays on the top row and the line "bottom row: must stay on row 24" stays on the bottom row. The letter L covers the dot at the end of the bottom row (written after a line feed there) and R covers the dot at the end of the top row (written after a reverse index there). Two bars of = mark the region, rows 5 to 10, which must be unchanged. When the screen scrolls, the title or the bottom line moves and a letter lands one row away from its dot.

![Outside the scrolling region nothing scrolls on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/scroll/index-outside-region-never-scrolls--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/scroll/index-outside-region-never-scrolls/README.md)

<sub>`dec-vt100/scroll/index-outside-region-never-scrolls` · status verified · tests `dec-vt100/scroll/index-outside-region-never-scrolls#lf-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ind-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ri-above-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#demo` ✅</sub>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ❔ Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

attribute expectations skipped: the grid backend reports no attributes; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Text styles add up on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/sgr/sgr-attributes-combine--demo.svg)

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

**Why this could not be scored**

- Test *one-sgr*: this could not be checked: no route: needs one of :checksum
- Test *separate-sgrs*: this could not be checked: no route: needs one of :checksum

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable. |

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status verified-provisional · tests `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ❔, `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ❔, `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ❔ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![A text style stays on when the cursor moves on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/sgr/sgr-persists-across-cursor-moves--demo.svg)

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

**Why this could not be scored**

- Test *after-cup*: this could not be checked: no route: needs one of :checksum
- Test *after-cr-lf*: this could not be checked: no route: needs one of :checksum

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status verified-provisional · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ❔, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ❔, `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo` ✅</sub>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ❔ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/sgr/erase-leaves-cells-unattributed--demo.svg)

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

**Why this could not be scored**

- Test *el*: this could not be checked: no route: needs one of :checksum
- Test *ed*: this could not be checked: no route: needs one of :checksum

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status verified-provisional · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#demo` ✅</sub>

<a id="dec-vt100-tabs-ht-stops-at-last-column"></a>

## ✅ A tab past the last tab stop stops at the right edge

A tab moves the cursor to the next tab stop. When there are no more stops on the line, a DEC terminal moves the cursor to the last column and keeps it there, even with automatic wrapping on; it never continues onto the next line. Programs that line up columns with tabs depend on a tab never breaking a line.

**What you should see:** On row 6, with tab stops only at columns 20 and 40, the digits 1, 2 and 3 cover the dots at columns 20, 40 and 80 (the far right): each was written after one tab. On row 8 the digit 4 covers the dot at the far right: it was written after three tabs from column 75. Row 9 stays empty. When a tab past the last stop wraps, 3 or 4 turns up at the start of the next row.

![A tab past the last tab stop stops at the right edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/tabs/ht-stops-at-last-column--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/tabs/ht-stops-at-last-column/README.md)

<sub>`dec-vt100/tabs/ht-stops-at-last-column` · status verified · tests `dec-vt100/tabs/ht-stops-at-last-column#no-stops` ✅, `dec-vt100/tabs/ht-stops-at-last-column#past-last-stop` ✅, `dec-vt100/tabs/ht-stops-at-last-column#never-wraps` ✅, `dec-vt100/tabs/ht-stops-at-last-column#demo` ✅</sub>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/wrap/decawm-pending-wrap--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status verified · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<a id="dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion"></a>

## ✅ Moving the cursor away cancels a waiting wrap

After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line.

**What you should see:** Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with "YX": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead.

![Moving the cursor away cancels a waiting wrap on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md)

<sub>`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion` · status verified · tests `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cr` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cub` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cup-elsewhere` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo` ✅</sub>

<a id="dec-vt100-wrap-pending-wrap-survives-sgr"></a>

## ✅ Changing the text style keeps a waiting wrap

Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. Programs that write coloured text right up to the edge of the screen depend on the next character still starting the next line.

**What you should see:** Row 5 ends with X in the last column and row 6 starts with Y, covering the dot there: the style was switched between X and Y. When changing the style cancels the wrap, Y replaces X at the end of row 5 and the dot on row 6 stays visible.

![Changing the text style keeps a waiting wrap on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/wrap/pending-wrap-survives-sgr--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-survives-sgr/README.md)

<sub>`dec-vt100/wrap/pending-wrap-survives-sgr` · status verified · tests `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-zero` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-on-and-off` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#demo` ✅</sub>

<a id="dec-vt100-wrap-decawm-reset-overwrites-last-column"></a>

## ✅ With wrapping off, the last column is overwritten

With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. Programs switch wrapping off to write a long line without disturbing the rows below it.

**What you should see:** Row 5 ends with the letter Z in the last column: "XYZ" was written starting in that column with wrapping off, so Y replaced X and Z replaced Y. Row 6 starts with a dot that nothing covers. When the terminal wraps anyway, Y and Z appear at the start of row 6.

![With wrapping off, the last column is overwritten on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt100/wrap/decawm-reset-overwrites-last-column--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md)

<sub>`dec-vt100/wrap/decawm-reset-overwrites-last-column` · status verified · tests `dec-vt100/wrap/decawm-reset-overwrites-last-column#overwrites` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#long-line` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#demo` ✅</sub>

<a id="dec-vt102-edit-dch-clamps-at-line-end"></a>

## ✅ Deleting more characters than the line has left

A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. When it asks for more characters than the line still holds, the terminal deletes only up to the end of the line, leaving the rest of that line blank. Editors rely on this to clear the tail of a line with one large delete without disturbing the line below.

**What you should see:** Row 6 first held ABCD followed by a long run of x's reaching the right edge. The cursor went to the first x and the terminal was told to delete 99 characters, more than the row had left. Row 6 now reads only ABCD, every x is gone, and row 7 underneath is unchanged. A terminal that ignores an oversized count leaves the x's in place; one that carries the deletion onto the next row eats the start of row 7.

![Deleting more characters than the line has left on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/edit/dch-clamps-at-line-end--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt102/edit/dch-clamps-at-line-end/README.md)

<sub>`dec-vt102/edit/dch-clamps-at-line-end` · status verified · tests `dec-vt102/edit/dch-clamps-at-line-end#past-line-end` ✅, `dec-vt102/edit/dch-clamps-at-line-end#near-right-edge` ✅, `dec-vt102/edit/dch-clamps-at-line-end#demo` ✅</sub>

<a id="dec-vt102-edit-dch-leaves-cursor-in-place"></a>

## ✅ Deleting characters leaves the cursor where it was

When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. Editors depend on this: after deleting a word they type the replacement at the same spot without moving the cursor again.

**What you should see:** Row 8 first read "Hello, XXXXworld". The cursor went to the first X, the terminal deleted four characters, and a capital W was then written wherever the cursor had stopped. Row 8 now reads "Hello, World", and the line "Terminal answered:" matches "Correct answer: row 8, column 8" above it. A terminal that moves the cursor while deleting puts the W somewhere else on the row and answers a different position.

![Deleting characters leaves the cursor where it was on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/edit/dch-leaves-cursor-in-place--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt102/edit/dch-leaves-cursor-in-place/README.md)

<sub>`dec-vt102/edit/dch-leaves-cursor-in-place` · status verified · tests `dec-vt102/edit/dch-leaves-cursor-in-place#mid-line` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#past-line-end` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#last-column` ✅, `dec-vt102/edit/dch-leaves-cursor-in-place#demo` ✅</sub>

<a id="dec-vt102-edit-dch-il-dl-zero-means-one"></a>

## ❌ A count of zero deletes or inserts one

Commands that delete characters, insert lines or delete lines take a count. DEC terminals read a count of 0 the same as 1, so the command always does something. Programs that compute the count and send 0 for "just one" rely on this; a terminal that treats 0 as "do nothing" leaves their screens out of date.

**What you should see:** Each edit below was sent with a count of 0. On row 5 the X has been deleted, so the digits read 1234 without a gap. Under "Insert one blank line above B" a blank row now separates A from B, and C follows B. Under "Delete the X line" the X line is gone, so E sits directly under D. A terminal that treats 0 as "nothing" still shows 12X34, no blank row between A and B, and the X line between D and E.

![A count of zero deletes or inserts one on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/edit/dch-il-dl-zero-means-one--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt102/edit/dch-il-dl-zero-means-one/README.md)

<sub>`dec-vt102/edit/dch-il-dl-zero-means-one` · status draft · tests `dec-vt102/edit/dch-il-dl-zero-means-one#dch` ❌, `dec-vt102/edit/dch-il-dl-zero-means-one#il` ❌, `dec-vt102/edit/dch-il-dl-zero-means-one#dl` ❌, `dec-vt102/edit/dch-il-dl-zero-means-one#demo` ❌</sub>

<a id="dec-vt102-edit-il-dl-move-cursor-to-column-one"></a>

## ✅ Inserting or deleting a line sends the cursor to the start of the line

When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. A program that assumes this, and writes straight after inserting a line, puts its text in the wrong place on a terminal that leaves the cursor where it was.

**What you should see:** The cursor was placed in column 40 of row 18 and a blank line was inserted there; the letter I and its label were then written wherever the cursor stood, so they start in column 1 of row 18. Then a line was deleted from column 40 of row 21, and the letter D with its label starts in column 1 of row 21. Both "Terminal answered:" lines match the "Correct answer:" lines above them. A terminal that leaves the cursor in column 40 answers column 40 and writes the I and D lines halfway across the screen.

![Inserting or deleting a line sends the cursor to the start of the line on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/edit/il-dl-move-cursor-to-column-one--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt102/edit/il-dl-move-cursor-to-column-one/README.md)

<sub>`dec-vt102/edit/il-dl-move-cursor-to-column-one` · status draft · tests `dec-vt102/edit/il-dl-move-cursor-to-column-one#il` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#dl` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#il-inside-region` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#dl-inside-region` ✅, `dec-vt102/edit/il-dl-move-cursor-to-column-one#demo` ✅</sub>

<a id="dec-vt102-edit-il-stays-inside-scrolling-region"></a>

## ✅ Inserting lines inside a scrolling region

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**What you should see:** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

![Inserting lines inside a scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/edit/il-stays-inside-scrolling-region--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-stays-inside-scrolling-region` · status verified · tests `dec-vt102/edit/il-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/il-stays-inside-scrolling-region#demo` ✅</sub>

<a id="dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

## ✅ Deleting lines inside a scrolling region

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**What you should see:** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

![Deleting lines inside a scrolling region on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/edit/dl-stays-inside-scrolling-region--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

<sub>`dec-vt102/edit/dl-stays-inside-scrolling-region` · status verified · tests `dec-vt102/edit/dl-stays-inside-scrolling-region#two-lines` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#count-past-bottom-margin` ✅, `dec-vt102/edit/dl-stays-inside-scrolling-region#demo` ✅</sub>

<a id="dec-vt102-edit-il-dl-ignored-outside-scrolling-region"></a>

## ✅ Inserting or deleting lines outside the scrolling region does nothing

When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. Asking to insert or delete lines while the cursor is on one of those fixed rows is ignored, so the fixed rows can never be shifted by accident.

**What you should see:** Rows 6 to 9 formed a scrolling region and the cursor was on row 12, below it, in column 30. The terminal was told to insert one line and then to delete two. Rows 12, 13 and 14 still say they are on rows 12, 13 and 14, and the line "Terminal answered:" matches "Correct answer: row 12, column 30". A terminal that carries out the commands anyway moves or removes those lines and usually answers column 1.

![Inserting or deleting lines outside the scrolling region does nothing on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/edit/il-dl-ignored-outside-scrolling-region--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt102/edit/il-dl-ignored-outside-scrolling-region/README.md)

<sub>`dec-vt102/edit/il-dl-ignored-outside-scrolling-region` · status verified · tests `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-below` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-below` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#il-above` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#dl-above` ✅, `dec-vt102/edit/il-dl-ignored-outside-scrolling-region#demo` ✅</sub>

<a id="dec-vt102-edit-irm-drops-characters-past-right-edge"></a>

## ✅ Insert mode drops what is pushed off the right edge

In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it. Whatever is pushed past the right edge of the screen is thrown away; it does not reappear on the next line. Programs that insert text in the middle of a line count on the line below staying as it was.

**What you should see:** Row 7 ended in ABCDEFGH at the right edge of the screen. In insert mode, 1234 was written just before the A: the letters slid right, so row 7 now ends in 1234ABCD at the right edge, and EFGH were dropped. Row 8 is unchanged. A terminal without insert mode writes over the letters and shows 1234EFGH; one that wraps the pushed letters shows EFGH at the start of row 8.

![Insert mode drops what is pushed off the right edge on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/edit/irm-drops-characters-past-right-edge--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt102/edit/irm-drops-characters-past-right-edge/README.md)

<sub>`dec-vt102/edit/irm-drops-characters-past-right-edge` · status verified · tests `dec-vt102/edit/irm-drops-characters-past-right-edge#at-right-edge` ✅, `dec-vt102/edit/irm-drops-characters-past-right-edge#full-line` ✅, `dec-vt102/edit/irm-drops-characters-past-right-edge#demo` ✅</sub>

<a id="dec-vt102-edit-irm-cursor-advances-as-in-replace"></a>

## ✅ Insert mode moves the cursor along as it writes

In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. Programs rely on this to know where the cursor is after inserting a word, so they can carry on writing without asking.

**What you should see:** Row 8 read "In insert mode: \[\] &lt;- ..." and the cursor went to the \] before the word "inserted" was written in insert mode. The word now sits between the brackets, the \] and the rest of the sentence moved right, and the line "Terminal answered:" matches "Correct answer: row 8, column 26", the column of the \]. A terminal that does not move the cursor while inserting answers column 18; one without insert mode writes over the \] and the text after it.

![Insert mode moves the cursor along as it writes on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/edit/irm-cursor-advances-as-in-replace--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt102/edit/irm-cursor-advances-as-in-replace/README.md)

<sub>`dec-vt102/edit/irm-cursor-advances-as-in-replace` · status verified · tests `dec-vt102/edit/irm-cursor-advances-as-in-replace#advance` ✅, `dec-vt102/edit/irm-cursor-advances-as-in-replace#last-column` ✅, `dec-vt102/edit/irm-cursor-advances-as-in-replace#demo` ✅</sub>

<a id="dec-vt102-printer-mc-zero-prints-screen"></a>

## ❔ Printing the displayed page

The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings.

**What you should see:** SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows SCREEN followed by 24 line feeds from the xterm sink. Those line feeds are distinct from the raw carriage-return/line-feed pair in printer-controller mode.

![Printing the displayed page on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/printer/mc-zero-prints-screen--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 15, column 6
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

- Test *scored*: this could not be checked: printer byte observation is unavailable
- Test *demo*: this could not be checked: printer byte observation is unavailable

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt102/printer/mc-zero-prints-screen/README.md)

<sub>`dec-vt102/printer/mc-zero-prints-screen` · status draft · tests `dec-vt102/printer/mc-zero-prints-screen#scored` ❔, `dec-vt102/printer/mc-zero-prints-screen#demo` ❔</sub>

<a id="dec-vt102-printer-mc-five-routes-to-printer"></a>

## ❔ Sending raw text to the printer

Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.

**What you should see:** The printer sink line shows RAW then 0x0D 0x0A, not just a line feed. The explanatory text is drawn only after printer-controller mode is turned off.

![Sending raw text to the printer on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/printer/mc-five-routes-to-printer--demo.svg)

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

- Test *scored*: this could not be checked: printer byte observation is unavailable
- Test *demo*: this could not be checked: printer byte observation is unavailable

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt102/printer/mc-five-routes-to-printer/README.md)

<sub>`dec-vt102/printer/mc-five-routes-to-printer` · status draft · tests `dec-vt102/printer/mc-five-routes-to-printer#scored` ❔, `dec-vt102/printer/mc-five-routes-to-printer#demo` ❔</sub>

<a id="dec-vt102-printer-mc-four-resumes-display"></a>

## ❔ Returning from the printer to the screen

After one raw print, printer-controller mode is turned off and DISPLAY is written to the screen. The printer sink should contain only the earlier RAW line.

**What you should see:** DISPLAY appears at the top left. The observed printer bytes contain RAW and its carriage-return/line-feed pair, with no DISPLAY text.

![Returning from the printer to the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/printer/mc-four-resumes-display--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 74
+--------------------------------------------------------------------------------+
|RAW                                                                             |
|DISPLAY                                                                         |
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

- Test *scored*: this could not be checked: printer byte observation is unavailable
- Test *demo*: this could not be checked: printer byte observation is unavailable

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt102/printer/mc-four-resumes-display/README.md)

<sub>`dec-vt102/printer/mc-four-resumes-display` · status draft · tests `dec-vt102/printer/mc-four-resumes-display#scored` ❔, `dec-vt102/printer/mc-four-resumes-display#demo` ❔</sub>

<a id="dec-vt102-printer-decpex-selects-print-extent"></a>

## ❔ Printing the margin region or the whole page

OUT is outside a two-row margin region and IN is inside. One print selects only the region; the next selects the full page.

**What you should see:** OUT and IN remain on rows 1 and 2. The final sink observation contains both words for the full-page print; the separately scored first print contains only IN.

![Printing the margin region or the whole page on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/printer/decpex-selects-print-extent--demo.svg)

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

- Test *scored*: this could not be checked: printer byte observation is unavailable
- Test *demo*: this could not be checked: printer byte observation is unavailable

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt102/printer/decpex-selects-print-extent/README.md)

<sub>`dec-vt102/printer/decpex-selects-print-extent` · status draft · tests `dec-vt102/printer/decpex-selects-print-extent#scored` ❔, `dec-vt102/printer/decpex-selects-print-extent#demo` ❔</sub>

<a id="dec-vt102-printer-decpff-controls-form-feed"></a>

## ❔ Ending a printed page with form feed

The same page is printed twice. Form-feed mode is off for the first print and on for the second. Only the second print should end with byte 12.

**What you should see:** FORM remains at the top of the screen. The final printer observation ends in 0x0C after the line feeds; the earlier scored print has no 0x0C.

![Ending a printed page with form feed on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/printer/decpff-controls-form-feed--demo.svg)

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

- Test *scored*: this could not be checked: printer byte observation is unavailable
- Test *demo*: this could not be checked: printer byte observation is unavailable

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt102/printer/decpff-controls-form-feed/README.md)

<sub>`dec-vt102/printer/decpff-controls-form-feed` · status draft · tests `dec-vt102/printer/decpff-controls-form-feed#scored` ❔, `dec-vt102/printer/decpff-controls-form-feed#demo` ❔</sub>

<a id="dec-vt102-reset-ris-resets-insert-mode"></a>

## ✅ A full reset turns insert mode off

A full reset puts the terminal back to how it was when it was switched on. Insert mode cannot be chosen in the VT102's set-up screen, so after a reset it is always off and new characters type over old ones. A program that resets the terminal before it starts relies on this; if insert mode survived, everything it wrote over old text would push that text along instead.

**What you should see:** Insert mode was switched on, the terminal was fully reset (which also clears the screen), and then this explanation was drawn. Row 8 first read "XXXXX &lt;- HELLO must replace these five X's"; then HELLO was written at the start of row 8. Row 8 now reads "HELLO &lt;- HELLO must replace these five X's" with no X left. If insert mode survived the reset, the X's are pushed right and row 8 reads "HELLOXXXXX &lt;- ...".

![A full reset turns insert mode off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt102/reset/ris-resets-insert-mode--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt102/reset/ris-resets-insert-mode/README.md)

<sub>`dec-vt102/reset/ris-resets-insert-mode` · status verified · tests `dec-vt102/reset/ris-resets-insert-mode#replace-after-reset` ✅, `dec-vt102/reset/ris-resets-insert-mode#demo` ✅</sub>

<a id="dec-vt220-edit-ich-leaves-cursor-in-place"></a>

## ✅ Making room for characters leaves the cursor where it is

A program can open a gap of blank spaces at the cursor, pushing the rest of the line to the right, and then type into the gap. That only works if the cursor stays at the start of the gap, which is what DEC terminals do.

**What you should see:** Row 6 held 0123456789. With the cursor on the 3, a gap of three blanks was opened and then abc was typed. Row 6 must read 012abc3456789: the letters fill the gap exactly. After typing, the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 7", just after the c. A terminal that sends the cursor to the start of the line shows abc at the beginning of row 6, followed by the gap and 3456789, and answers column 4.

![Making room for characters leaves the cursor where it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/edit/ich-leaves-cursor-in-place--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt220/edit/ich-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/edit/ich-leaves-cursor-in-place` · status verified · tests `dec-vt220/edit/ich-leaves-cursor-in-place#cursor` ✅, `dec-vt220/edit/ich-leaves-cursor-in-place#demo` ✅</sub>

<a id="dec-vt220-edit-ich-zero-parameter-inserts-one"></a>

## ✅ Making room for "zero" characters makes room for one

When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. Programs that compute the size of the gap rely on this being consistent.

**What you should see:** Row 6 held 0123456789. With the cursor on the 4, a gap of "0" characters was opened. Row 6 must read 0123 456789: one blank before the 4, and the line one character longer. A terminal that takes zero literally leaves 0123456789 unchanged.

![Making room for "zero" characters makes room for one on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/edit/ich-zero-parameter-inserts-one--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt220/edit/ich-zero-parameter-inserts-one/README.md)

<sub>`dec-vt220/edit/ich-zero-parameter-inserts-one` · status verified · tests `dec-vt220/edit/ich-zero-parameter-inserts-one#zero` ✅, `dec-vt220/edit/ich-zero-parameter-inserts-one#demo` ✅</sub>

<a id="dec-vt220-erase-decsed-skips-protected-cells"></a>

## ✅ Selective erase of the screen spares protected text

A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen.

**What you should see:** The title, the explanation and the form labels "Name:" and "City:" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers "Ada Lovelace" and "London" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too.

![Selective erase of the screen spares protected text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/erase/decsed-skips-protected-cells--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt220/erase/decsed-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsed-skips-protected-cells` · status verified · tests `dec-vt220/erase/decsed-skips-protected-cells#below` ✅, `dec-vt220/erase/decsed-skips-protected-cells#above` ✅, `dec-vt220/erase/decsed-skips-protected-cells#all` ✅, `dec-vt220/erase/decsed-skips-protected-cells#demo` ✅</sub>

<a id="dec-vt220-erase-decsel-skips-protected-cells"></a>

## ✅ Selective erase of a line spares protected text

Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. A form-filling program uses it to clear one answer field without redrawing its label.

**What you should see:** Rows 6 and 7 each hold a protected label and an unprotected answer. Only row 6 was selectively erased. Row 6 must show just "Name:" and the protected "(required)" after the gap where the answer was; row 7 must still read "City: London", because erasing a line must not touch other lines. If "Ada Lovelace" is still on row 6, the erase did nothing; if "Name:" or "(required)" is gone, it erased protected text; if "London" is gone, it erased more than one line.

![Selective erase of a line spares protected text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/erase/decsel-skips-protected-cells--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt220/erase/decsel-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsel-skips-protected-cells` · status verified · tests `dec-vt220/erase/decsel-skips-protected-cells#to-end` ✅, `dec-vt220/erase/decsel-skips-protected-cells#from-start` ✅, `dec-vt220/erase/decsel-skips-protected-cells#whole-line` ✅, `dec-vt220/erase/decsel-skips-protected-cells#demo` ✅</sub>

<a id="dec-vt220-erase-ed-and-el-ignore-protection"></a>

## ✅ Ordinary erasing removes protected text too

Protecting text only shields it from the special "selective" erase. The ordinary erase-line and erase-screen commands must still remove everything, protected or not, so a program can always wipe the screen clean.

**What you should see:** Rows 6 and 8 held protected text. Row 6 was erased with an ordinary erase-line and everything from row 8 down with an ordinary erase-screen; both must be empty now, and only the title and the explanation remain. If you can read "PROTECTED TEXT" on row 6 or row 8, the terminal let the protection block an ordinary erase.

![Ordinary erasing removes protected text too on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/erase/ed-and-el-ignore-protection--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt220/erase/ed-and-el-ignore-protection/README.md)

<sub>`dec-vt220/erase/ed-and-el-ignore-protection` · status verified · tests `dec-vt220/erase/ed-and-el-ignore-protection#el` ✅, `dec-vt220/erase/ed-and-el-ignore-protection#ed` ✅, `dec-vt220/erase/ed-and-el-ignore-protection#demo` ✅</sub>

<a id="dec-vt220-erase-decsc-saves-protection-state"></a>

## ✅ Saving the cursor also saves whether new text is protected

When a program saves the cursor, the terminal also remembers whether text written next should be protected from selective erasing. Restoring the cursor brings that setting back, so a routine that saves the cursor, writes something elsewhere and restores it does not change how the main program's text is protected.

**What you should see:** Two words were written after restoring a saved cursor: KEPT on row 6, where protection was on when the cursor was saved, and "gone" on row 8, where it was off. After a selective erase of both rows, row 6 must still read KEPT and row 8 must be empty. If KEPT vanished, restoring the cursor did not bring protection back; if "gone" is still there, restoring the cursor left protection switched on.

![Saving the cursor also saves whether new text is protected on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/erase/decsc-saves-protection-state--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt220/erase/decsc-saves-protection-state/README.md)

<sub>`dec-vt220/erase/decsc-saves-protection-state` · status verified · tests `dec-vt220/erase/decsc-saves-protection-state#protection-restored` ✅, `dec-vt220/erase/decsc-saves-protection-state#erasable-restored` ✅, `dec-vt220/erase/decsc-saves-protection-state#demo` ✅</sub>

<a id="dec-vt220-erase-selective-erase-leaves-cursor-in-place"></a>

## ✅ Selective erasing leaves the cursor where it is

Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards.

**What you should see:** The cursor was put on the dot after "cursor here -&gt;" in row 6, and the rest of the line and then the rest of the screen were selectively erased. A \* was written afterwards and should cover the dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 6, column 40". A terminal whose erase moved the cursor puts the \* somewhere else and answers a different position.

![Selective erasing leaves the cursor where it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/erase/selective-erase-leaves-cursor-in-place--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt220/erase/selective-erase-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/erase/selective-erase-leaves-cursor-in-place` · status verified · tests `dec-vt220/erase/selective-erase-leaves-cursor-in-place#decsed` ✅, `dec-vt220/erase/selective-erase-leaves-cursor-in-place#decsel` ✅, `dec-vt220/erase/selective-erase-leaves-cursor-in-place#demo` ✅</sub>

<a id="dec-vt220-erase-ech-leaves-cursor-in-place"></a>

## ✅ Erasing a few characters leaves the cursor where it is

A program can blank out a few characters starting at the cursor, for example to clear the old contents of a short field before typing new ones. The cursor must stay at the start of the blanked area, so the new text goes where the old one was.

**What you should see:** Row 6 held 0123456789ABCDEF. The cursor was put on the 4, four characters were erased, and then a \* was written. Row 6 must read 0123\*   89ABCDEF: the \* sits where the 4 was, followed by three blanks. After the \* was written the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 6", just after the \*. A terminal that moved the cursor past the erased characters shows 0123    \*9ABCDEF and answers column 10.

![Erasing a few characters leaves the cursor where it is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/erase/ech-leaves-cursor-in-place--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt220/erase/ech-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/erase/ech-leaves-cursor-in-place` · status verified · tests `dec-vt220/erase/ech-leaves-cursor-in-place#cursor` ✅, `dec-vt220/erase/ech-leaves-cursor-in-place#demo` ✅</sub>

<a id="dec-vt220-erase-ech-zero-parameter-erases-one"></a>

## ✅ Erasing "zero" characters erases one

When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. Programs that compute the count and sometimes produce a zero rely on this being consistent.

**What you should see:** Row 6 held 0123456789. The cursor was put on the 4 and an erase of "0" characters was sent. Row 6 must read 0123 56789: exactly one blank where the 4 was. A terminal that takes zero literally leaves 0123456789 unchanged; one that misreads it may erase more.

![Erasing "zero" characters erases one on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/erase/ech-zero-parameter-erases-one--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt220/erase/ech-zero-parameter-erases-one/README.md)

<sub>`dec-vt220/erase/ech-zero-parameter-erases-one` · status verified · tests `dec-vt220/erase/ech-zero-parameter-erases-one#zero` ✅, `dec-vt220/erase/ech-zero-parameter-erases-one#demo` ✅</sub>

<a id="dec-vt220-keyboard-decudk-invokes-loaded-string"></a>

## ❌ A loaded Shift-function key sends its text

The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. Only one unlocked key definition is tested, not the whole programmable keyboard.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![A loaded Shift-function key sends its text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/keyboard/decudk-invokes-loaded-string--demo.svg)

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

- Test *scored*: expected `(:INPUT (:BYTES 85 68 75))`; input bytes `ESC [ 1 7 ; 2 ~ (fail) [hex: 1B 5B 31 37 3B 32 7E] (gui)`
- Test *demo*: expected `(:INPUT (:BYTES 85 68 75))`; input bytes `ESC [ 1 7 ; 2 ~ (fail) [hex: 1B 5B 31 37 3B 32 7E] (gui)`

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/keyboard/decudk-invokes-loaded-string/README.md)

<sub>`dec-vt220/keyboard/decudk-invokes-loaded-string` · status verified-provisional · tests `dec-vt220/keyboard/decudk-invokes-loaded-string#scored` ❌, `dec-vt220/keyboard/decudk-invokes-loaded-string#demo` ❌</sub>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ❌ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/level/decscl-performs-soft-reset--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status verified-provisional · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#demo` ❌</sub>

<a id="dec-vt220-level-decscl-ignores-unsupported-level"></a>

## ❔ Asking for a compatibility level that does not exist changes nothing

If a program asks a terminal for a compatibility level it does not have, the request must be ignored, not half-obeyed: in particular the terminal must not reset its settings. Programs written for newer terminals can then ask for their level without upsetting older ones.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, and the terminal was then asked for compatibility level 69, which no terminal has. Nothing should change: the cursor was then sent to "row 24", which inside the region means its last row, row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2", the position after A counted from the top of the region. A terminal that reset itself puts the A on row 24 instead and answers row 24.

![Asking for a compatibility level that does not exist changes nothing on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/level/decscl-ignores-unsupported-level--demo.svg)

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

- Test *demo*: reprobed after DECSCL: level 2

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/level/decscl-ignores-unsupported-level/README.md)

<sub>`dec-vt220/level/decscl-ignores-unsupported-level` · status verified-provisional · tests `dec-vt220/level/decscl-ignores-unsupported-level#keeps-origin-mode` ❔, `dec-vt220/level/decscl-ignores-unsupported-level#demo` ❔</sub>

<a id="dec-vt220-level-decstr-ignored-at-level-one"></a>

## ❔ In VT100 mode the soft reset is ignored

When a VT220 is told to behave like a VT100, it must also ignore the VT220's own commands, because a real VT100 does not know them. The soft reset is one of them, so in VT100 mode it must change nothing.

**What you should see:** The terminal was switched to VT100 mode, rows 5 to 10 were made a scrolling region with positions counted from its top, and then a soft reset was sent, which a VT100 does not know. The cursor was then sent to "row 24", which inside the region means row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2". A terminal that obeyed the soft reset puts the A on row 24 and answers row 24.

![In VT100 mode the soft reset is ignored on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/level/decstr-ignored-at-level-one--demo.svg)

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

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal and [“A soft reset undoes a scrolling region and relative addressing”](#dec-vt220-reset-decstr-resets-origin-mode-and-margins), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: reprobed after DECSCL: level 2

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/level/decstr-ignored-at-level-one/README.md)

<sub>`dec-vt220/level/decstr-ignored-at-level-one` · status draft · tests `dec-vt220/level/decstr-ignored-at-level-one#keeps-origin-mode` ❔, `dec-vt220/level/decstr-ignored-at-level-one#demo` ❔</sub>

<a id="dec-vt220-level-c1-csi-byte-starts-control-sequence"></a>

## ❌ The one-byte form of the command prefix works

Most terminal commands start with the two characters ESC and \[. VT220-class terminals also accept a single special byte that means the same thing, which 8-bit programs use to save a character per command. A terminal with this ability must treat the one-byte form exactly like the two-character one.

**What you should see:** The cursor was moved with the one-byte form of the command prefix to row 6, column 40, and a \* was written there, so it covers the dot after "one-byte jump here -&gt;". The line "Terminal answered:" must match "Correct answer: row 6, column 41", the place after the \*. A terminal that does not accept the one-byte form prints the rest of the command as text, "6;40H", near the top-left, and the \* lands next to it.

![The one-byte form of the command prefix works on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/level/c1-csi-byte-starts-control-sequence--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 12, column 1
+--------------------------------------------------------------------------------+
|The one-byte form of the command prefix works                                   |
|�6;40H*                                                                         |
|The cursor was moved with the one-byte command prefix, then a * written.        |
|                                                                                |
|                                                                                |
|                 one-byte jump here -> .                                        |
|                                                                                |
|                                                                                |
|Correct answer:      row 6, column 41                                           |
|Terminal answered:   row 2, column 8                                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *cup*: expected the terminal to report the cursor at row 5, column 10; it reported row 1, column 7
- Test *cuf*: expected the terminal to report the cursor at row 7, column 13; it reported row 7, column 5
- Test *demo*: expected the terminal to report the cursor at row 6, column 41; it reported row 2, column 8

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/level/c1-csi-byte-starts-control-sequence/README.md)

<sub>`dec-vt220/level/c1-csi-byte-starts-control-sequence` · status verified-provisional · tests `dec-vt220/level/c1-csi-byte-starts-control-sequence#cup` ❌, `dec-vt220/level/c1-csi-byte-starts-control-sequence#cuf` ❌, `dec-vt220/level/c1-csi-byte-starts-control-sequence#demo` ❌</sub>

<a id="dec-vt220-level-s7c1t-selects-seven-bit-replies"></a>

## ❔ Seven-bit replies use a two-byte command prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its two-byte ESC \[ prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![Seven-bit replies use a two-byte command prefix on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/level/s7c1t-selects-seven-bit-replies--demo.svg)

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

- Test *demo*: reprobed after DECSCL: level 2

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/level/s7c1t-selects-seven-bit-replies/README.md)

<sub>`dec-vt220/level/s7c1t-selects-seven-bit-replies` · status verified-provisional · tests `dec-vt220/level/s7c1t-selects-seven-bit-replies#reply-prefix` ❔, `dec-vt220/level/s7c1t-selects-seven-bit-replies#demo` ❔</sub>

<a id="dec-vt220-level-s8c1t-selects-eight-bit-replies"></a>

## ❌ Eight-bit replies use a one-byte command prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![Eight-bit replies use a one-byte command prefix on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/level/s8c1t-selects-eight-bit-replies--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/level/s8c1t-selects-eight-bit-replies/README.md)

<sub>`dec-vt220/level/s8c1t-selects-eight-bit-replies` · status verified-provisional · tests `dec-vt220/level/s8c1t-selects-eight-bit-replies#reply-prefix` ❌, `dec-vt220/level/s8c1t-selects-eight-bit-replies#demo` ❌</sub>

<a id="dec-vt220-level-decscl-pc-selects-reply-form"></a>

## ❌ The compatibility command chooses the reply prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![The compatibility command chooses the reply prefix on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/level/decscl-pc-selects-reply-form--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/level/decscl-pc-selects-reply-form/README.md)

<sub>`dec-vt220/level/decscl-pc-selects-reply-form` · status verified-provisional · tests `dec-vt220/level/decscl-pc-selects-reply-form#pc-1` ✅, `dec-vt220/level/decscl-pc-selects-reply-form#pc-0` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#pc-2` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#pc-omitted` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#demo` ❌</sub>

<a id="dec-vt220-modes-dectcem-is-a-mode"></a>

## ✅ Hiding and showing the cursor

Programs that draw animations, progress bars or full-screen pictures often hide the blinking cursor so it does not flicker around the screen, and show it again when they are done. The terminal keeps a single on/off switch for this.

**What you should see:** There should be no cursor block at the end of the arrow on row 6. On a terminal that can report the switch, "Terminal answered:" must say ?25 is reset, matching "Correct answer". A real VT220 cannot send that report, so an unavailable report does not mean hiding failed. The picture shows whether the cursor is hidden; the scored check only reads the switch.

![Hiding and showing the cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/modes/dectcem-is-a-mode--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt220/modes/dectcem-is-a-mode/README.md)

<sub>`dec-vt220/modes/dectcem-is-a-mode` · status verified · tests `dec-vt220/modes/dectcem-is-a-mode#round-trip` ✅, `dec-vt220/modes/dectcem-is-a-mode#demo` ✅</sub>

<a id="dec-vt220-modes-decnrcm-is-a-mode"></a>

## ❌ Switching between national and international alphabets

VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. A single switch selects between the two ways of working.

**What you should see:** The terminal was asked to switch to national alphabets. On a terminal that can report this switch, "Terminal answered:" should say ?42 is set, matching "Correct answer". A real VT220 cannot send this report. No alphabet sample is drawn here, so this picture does not demonstrate that any letters changed.

![Switching between national and international alphabets on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/modes/decnrcm-is-a-mode--demo.svg)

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

- Test *round-trip*: expected `(:MODE (:DEC 42) :SET)`; `(:MODE (:DEC 42) :NOT-RECOGNISED 0)`
- Test *demo*: expected `(:MODE (:DEC 42) :SET)`; `(:MODE (:DEC 42) :NOT-RECOGNISED 0)`

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/modes/decnrcm-is-a-mode/README.md)

<sub>`dec-vt220/modes/decnrcm-is-a-mode` · status draft · tests `dec-vt220/modes/decnrcm-is-a-mode#round-trip` ❌, `dec-vt220/modes/decnrcm-is-a-mode#demo` ❌</sub>

<a id="dec-vt220-rendering-dectcem-hides-cursor"></a>

## ❔ Hiding the text cursor

The cursor is positioned between two square brackets and switched off. The letters remain; only the cursor should disappear.

**What you should see:** Row 8 reads Cursor target: \[ \]. The blank inside the brackets has no visible cursor block or underline. A mode report alone cannot prove it vanished.

![Hiding the text cursor on libghostty-vt, Ghostty's terminal library (no window) (test scored)](dec-vt420.lisp.evidence/dec-vt220/rendering/dectcem-hides-cursor--scored-appearance.svg)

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

![Hiding the text cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/rendering/dectcem-hides-cursor--demo-appearance.svg)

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

- Test *scored*: visual-unconfirmed
- Test *demo*: visual-unconfirmed

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| appearance | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| appearance | visual-unconfirmed | capture has no reviewed regression comparison |
| appearance | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| appearance | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/rendering/dectcem-hides-cursor/README.md)

<sub>`dec-vt220/rendering/dectcem-hides-cursor` · status draft · tests `dec-vt220/rendering/dectcem-hides-cursor#scored` incomparable, `dec-vt220/rendering/dectcem-hides-cursor#demo` incomparable</sub>

<a id="dec-vt220-rendering-decdld-loads-custom-glyph"></a>

## ❔ Drawing a small downloaded hollow box

A program can supply its own tiny letter shapes. This demo supplies a hollow box and draws it three times, then switches back to ordinary letters. It tests one shape, not a complete downloadable font.

**What you should see:** Row 6 says ASCII: !!! with ordinary exclamation marks. Row 8 says Custom: followed by three hollow rectangular boxes, not exclamation marks. The boxes have seven dot columns and ten dot rows before the emulator scales them to its font. Row 10 says Back to ASCII: !!! with ordinary punctuation again.

![Drawing a small downloaded hollow box on libghostty-vt, Ghostty's terminal library (no window) (test scored)](dec-vt420.lisp.evidence/dec-vt220/rendering/decdld-loads-custom-glyph--scored-custom-glyph.svg)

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

![Drawing a small downloaded hollow box on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/rendering/decdld-loads-custom-glyph--demo-custom-glyph.svg)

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

- Test *scored*: visual-unconfirmed
- Test *demo*: visual-unconfirmed

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| custom-glyph | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| custom-glyph | visual-unconfirmed | capture has no reviewed regression comparison |
| custom-glyph | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| custom-glyph | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/rendering/decdld-loads-custom-glyph/README.md)

<sub>`dec-vt220/rendering/decdld-loads-custom-glyph` · status draft · tests `dec-vt220/rendering/decdld-loads-custom-glyph#scored` incomparable, `dec-vt220/rendering/decdld-loads-custom-glyph#demo` incomparable</sub>

<a id="dec-vt220-reports-da2-reply-shape"></a>

## ✅ Asking the terminal for its model number and version

Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. The answer is a short coded reply with a few numbers, which programs use to work around known quirks of particular models.

**What you should see:** The terminal was asked for its model number and version. The line "Terminal answered:" shows its reply character by character: ESC \[ &gt;, at least two numbers separated by ; and a final c, like the example on the line "Correct answer:" (a VT220 sends 1 as its first number and three numbers in all; the version and options vary). "(no answer)", a reply without the &gt;, or one with fewer than two numbers, is a failure.

![Asking the terminal for its model number and version on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reports/da2-reply-shape--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt220/reports/da2-reply-shape/README.md)

<sub>`dec-vt220/reports/da2-reply-shape` · status verified · tests `dec-vt220/reports/da2-reply-shape#no-parameter` ✅, `dec-vt220/reports/da2-reply-shape#zero-parameter` ✅, `dec-vt220/reports/da2-reply-shape#demo` ✅</sub>

<a id="dec-vt220-reports-dsr-printer-status-answered"></a>

## 🚫 Asking whether a printer is attached

A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. The terminal answers with one of three coded replies: ready, not ready, or no printer. (Later DEC terminals that can serve two sessions at once have two more: busy, and in use by the other session.)

**What you should see:** The terminal was asked about its printer. The line "Terminal answered:" must show one of the answers listed under it: ESC \[ ? 1 0 n (ready), ESC \[ ? 1 1 n (not ready) or ESC \[ ? 1 3 n (no printer), or the two-session answers ESC \[ ? 1 8 n and ESC \[ ? 1 9 n; a terminal with no printer port at all would normally say ESC \[ ? 1 3 n. "(no answer)" or anything else is a failure.

![Asking whether a printer is attached on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reports/dsr-printer-status-answered--demo.svg)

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

- Test *answered*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/reports/dsr-printer-status-answered/README.md)

<sub>`dec-vt220/reports/dsr-printer-status-answered` · status verified-provisional · tests `dec-vt220/reports/dsr-printer-status-answered#answered` 🚫, `dec-vt220/reports/dsr-printer-status-answered#demo` 🚫</sub>

<a id="dec-vt220-reports-dsr-udk-status-answered"></a>

## 🚫 Asking whether the programmable keys are locked

On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. A program asks first whether the keys are locked, and the terminal answers with one of two coded replies: unlocked or locked.

**What you should see:** The terminal was asked whether its programmable keys are locked. The line "Terminal answered:" must show ESC \[ ? 2 0 n (unlocked) or ESC \[ ? 2 1 n (locked), as listed under it. "(no answer)" or anything else is a failure.

![Asking whether the programmable keys are locked on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reports/dsr-udk-status-answered--demo.svg)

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

- Test *answered*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/reports/dsr-udk-status-answered/README.md)

<sub>`dec-vt220/reports/dsr-udk-status-answered` · status verified-provisional · tests `dec-vt220/reports/dsr-udk-status-answered#answered` 🚫, `dec-vt220/reports/dsr-udk-status-answered#demo` 🚫</sub>

<a id="dec-vt220-reports-dsr-keyboard-language-answered"></a>

## 🚫 Asking which keyboard language is set

DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. The terminal answers with a coded reply that carries a number for the language, such as 1 for North American or 7 for German.

**What you should see:** The terminal was asked for its keyboard language. The line "Terminal answered:" must start with ESC \[ ? 2 7 ; followed by a language number and end in n, like the example under it (1 is North American); later terminals add more numbers before the n. "(no answer)" or a reply that does not start ESC \[ ? 2 7 is a failure.

![Asking which keyboard language is set on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reports/dsr-keyboard-language-answered--demo.svg)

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

- Test *answered*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/reports/dsr-keyboard-language-answered/README.md)

<sub>`dec-vt220/reports/dsr-keyboard-language-answered` · status verified-provisional · tests `dec-vt220/reports/dsr-keyboard-language-answered#answered` 🚫, `dec-vt220/reports/dsr-keyboard-language-answered#demo` 🚫</sub>

<a id="dec-vt220-reset-decstr-keeps-cursor-position"></a>

## ❔ A soft reset does not move the cursor

A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. Unlike a full reset, it must leave the cursor where it was, so a program can tidy up the terminal's settings in the middle of drawing and carry on writing at the same place.

**What you should see:** The cursor was put on the dot after "Soft reset here -&gt;" in row 8, and then the terminal got a soft reset. A \* was written straight after the reset, so it should cover that dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 8, column 41", the place just after the \*. A terminal that sends the cursor home on a soft reset puts the \* in the top-left corner over the first letter of the title, and answers row 1, column 2.

![A soft reset does not move the cursor on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reset/decstr-keeps-cursor-position--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/reset/decstr-keeps-cursor-position/README.md)

<sub>`dec-vt220/reset/decstr-keeps-cursor-position` · status verified-provisional · tests `dec-vt220/reset/decstr-keeps-cursor-position#mid-screen` ❔, `dec-vt220/reset/decstr-keeps-cursor-position#bottom-right` ❔, `dec-vt220/reset/decstr-keeps-cursor-position#demo` ❔</sub>

<a id="dec-vt220-reset-decstr-resets-origin-mode-and-margins"></a>

## ❌ A soft reset undoes a scrolling region and relative addressing

Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. A soft reset must undo both, so the next program finds the whole screen scrolling and row numbers counted from the top of the screen.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal got a soft reset. The A covers the dot at the start of row 12 (counted from the top of the screen), and the B covers the dot at the start of row 11, because a line feed from row 10 simply moved down. The sentence on row 6 has not moved. If origin mode survived, the A lands on row 10 instead; if the scrolling region survived, the line feed scrolls rows 5 to 10 up, the sentence moves to row 5 and the B ends up on row 10.

![A soft reset undoes a scrolling region and relative addressing on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reset/decstr-resets-origin-mode-and-margins--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-origin-mode-and-margins/README.md)

<sub>`dec-vt220/reset/decstr-resets-origin-mode-and-margins` · status verified-provisional · tests `dec-vt220/reset/decstr-resets-origin-mode-and-margins#origin-mode` ❌, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#margins` ❌, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#demo` ❌</sub>

<a id="dec-vt220-reset-decstr-turns-autowrap-off"></a>

## ❌ A soft reset turns automatic wrapping off

With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. DEC's terminals switch wrapping off on a soft reset, so a program that wants wrapping after a soft reset has to turn it back on.

**What you should see:** After the soft reset, the letters ABCDE were written starting in column 77 of row 5. With wrapping off, the row ends in ABCE: D and then E both land in the last column, E on top of D, and the dot at the start of row 6 stays visible. A terminal that leaves wrapping on shows ABCD at the end of row 5 and puts the E over the dot on row 6.

![A soft reset turns automatic wrapping off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reset/decstr-turns-autowrap-off--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/reset/decstr-turns-autowrap-off/README.md)

<sub>`dec-vt220/reset/decstr-turns-autowrap-off` · status draft · tests `dec-vt220/reset/decstr-turns-autowrap-off#last-column-overwrites` ❌, `dec-vt220/reset/decstr-turns-autowrap-off#demo` ❌</sub>

<a id="dec-vt220-reset-decstr-resets-insert-mode"></a>

## ❌ A soft reset switches typing over back on

In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. A soft reset must put the terminal back into replace mode, or every later program would scramble its lines by pushing old text along.

**What you should see:** Row 7 first held 0123456789. Insert mode was turned on, the terminal got a soft reset, and ABC was written at the start of row 7. Row 7 must read ABC3456789: the letters replaced 0, 1 and 2. If insert mode survived the reset, the row reads ABC0123456789 instead.

![A soft reset switches typing over back on on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reset/decstr-resets-insert-mode--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-insert-mode/README.md)

<sub>`dec-vt220/reset/decstr-resets-insert-mode` · status draft · tests `dec-vt220/reset/decstr-resets-insert-mode#overwrites` ❌, `dec-vt220/reset/decstr-resets-insert-mode#demo` ❌</sub>

<a id="dec-vt220-reset-decstr-resets-character-attributes"></a>

## ❌ A soft reset makes new text plain and erasable again

Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. A soft reset must switch both off, so text written after it looks plain and can be erased.

**What you should see:** The word BLINKING on row 14 was written before the soft reset and flashes on and off. Row 6, written after the reset, reads "This line must be plain, not in reverse video." in ordinary, steady characters. Row 8 has been selectively erased and is empty. The reset must clear styles for new text, not change the blinking text already drawn.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![A soft reset makes new text plain and erasable again on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reset/decstr-resets-character-attributes--demo.svg)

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
- Test *demo*: expected row 8 to read “”; row 8 read “This text must be erased by the selective erase.”

**Why this could not be scored**

- Test *rendition*: this could not be checked: no route: needs one of :checksum

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable. |

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-attributes/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-attributes` · status draft · tests `dec-vt220/reset/decstr-resets-character-attributes#protection` ❌, `dec-vt220/reset/decstr-resets-character-attributes#rendition` ❔, `dec-vt220/reset/decstr-resets-character-attributes#demo` ❌</sub>

<a id="dec-vt220-reset-decstr-resets-saved-cursor"></a>

## ❌ A soft reset forgets a saved cursor position

A program can save the cursor position and later jump back to it. A soft reset must forget the saved position, so a later "jump back" goes to the top-left corner instead of to a place some earlier program chose.

**What you should see:** The cursor position was saved on the dot after "saved here -&gt;" in row 5, the terminal got a soft reset, and then the cursor was told to go back to the saved position. It should go to the top-left corner. The line "Terminal answered:" must match the line above it, "Correct answer: row 1, column 1". A terminal that kept the saved position answers row 5, column 30.

![A soft reset forgets a saved cursor position on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reset/decstr-resets-saved-cursor--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-saved-cursor/README.md)

<sub>`dec-vt220/reset/decstr-resets-saved-cursor` · status verified-provisional · tests `dec-vt220/reset/decstr-resets-saved-cursor#restore-goes-home` ❌, `dec-vt220/reset/decstr-resets-saved-cursor#demo` ❌</sub>

<a id="dec-vt220-reset-decstr-resets-character-sets"></a>

## ❌ A soft reset brings back ordinary letters

Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. A soft reset must switch back to the ordinary alphabet, or a program that crashed while drawing boxes would leave every later letter turned into lines.

**What you should see:** The before-reset picture shows the letters lqqk as the top of a small box on row 6; rows 8 and 9 are still blank. In after-reset, row 6 still shows the box top, while rows 8 and 9 must end in the plain letters lqqk after a soft reset. A terminal that keeps the line-drawing alphabet draws box pieces on row 8 or row 9 instead.

![A soft reset brings back ordinary letters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo-before-reset.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

![A soft reset brings back ordinary letters on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt220/reset/decstr-resets-character-sets--demo-after-reset.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 6, column 26
+--------------------------------------------------------------------------------+
|A soft reset brings back ordinary letters                                       |
|                                                                                |
|The line-drawing alphabet turns the letters lqqk into the top of a box:         |
|                                                                                |
|                                                                                |
|Line drawing on:     ┌──┐                                                       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 13, column 1
+--------------------------------------------------------------------------------+
|A soft reset brings back ordinary letters                                       |
|                                                                                |
|The line-drawing alphabet turns the letters lqqk into the top of a box:         |
|                                                                                |
|                                                                                |
|Line drawing on:     ┌──┐                                                       |
|                                                                                |
|After a soft reset:  ┌──┐                                                       |
|A±▒␋┼, ⎺┼ ⎼⎺┬ 9:     ┌──┐                                                       |
|                                                                                |
|R⎺┬⎽ 8 ▒┼␍ 9 └┤⎽├ ␊┼␍ ␋┼ ├␤␊ ⎻┌▒␋┼ ┌␊├├␊⎼⎽ ┌──┐, ┼⎺├ ␋┼ ␉⎺│ ⎻␋␊␌␊⎽.             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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
- Test *demo*: expected row 8 to read “After a soft reset:  lqqk”; row 8 read “After a soft reset:  ┌──┐”; expected row 9 to read “Again, on row 9:     lqqk”; row 9 read “A±▒␋┼, ⎺┼ ⎼⎺┬ 9:     ┌──┐”

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| before-reset | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| before-reset | visual-unconfirmed | capture has no reviewed regression comparison |
| after-reset | visual-unconfirmed | Baseline or capture unavailable, incompatible or invalid; no visual verdict. |
| after-reset | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-sets` · status draft · tests `dec-vt220/reset/decstr-resets-character-sets#g0-designation` ❌, `dec-vt220/reset/decstr-resets-character-sets#locking-shift` ❌, `dec-vt220/reset/decstr-resets-character-sets#demo` ❌</sub>

<a id="dec-vt320-keyboard-decnkm-selects-keypad-encoding"></a>

## ❌ Two ways to switch the keypad

The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. Four trials compare the mode commands and the older commands using actual keypad keys.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Two ways to switch the keypad on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/keyboard/decnkm-selects-keypad-encoding--demo.svg)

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

- Test *scored*: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `1 (fail) [hex: 31] (gui)`
- Test *demo*: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `1 (fail) [hex: 31] (gui)`

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/keyboard/decnkm-selects-keypad-encoding/README.md)

<sub>`dec-vt320/keyboard/decnkm-selects-keypad-encoding` · status draft · tests `dec-vt320/keyboard/decnkm-selects-keypad-encoding#scored` ❌, `dec-vt320/keyboard/decnkm-selects-keypad-encoding#demo` ❌</sub>

<a id="dec-vt320-level-da1-keeps-level-three-after-decscl"></a>

## ❔ An older operating mode does not change the VT420's identity

A VT420 can run programs written for older terminals without concealing which terminal it really is. Its identity answer should still start with 64 after selecting an older mode.

**What you should see:** After selecting VT100 mode, the terminal's answer starts with ESC \[ ? 6 4, like the correct answer above it. Numbers after 64 describe optional features and may differ.

![An older operating mode does not change the VT420's identity on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/level/da1-keeps-level-three-after-decscl--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 10, column 1
+--------------------------------------------------------------------------------+
|An older operating mode does not change the VT420's identity                    |
|                                                                                |
|VT100 mode was selected before asking for the terminal's identity.              |
|                                                                                |
|Correct answer:      ESC [ ? 6 4 ; ... c                                        |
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

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: reprobed after DECSCL: level 2

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/level/da1-keeps-level-three-after-decscl/README.md#in-dec-vt420)

<sub>`dec-vt320/level/da1-keeps-level-three-after-decscl` · status verified-provisional · overridden in dec-vt420 · tests `dec-vt320/level/da1-keeps-level-three-after-decscl#vt100-mode` ❔, `dec-vt320/level/da1-keeps-level-three-after-decscl#back-to-level-three` ❔, `dec-vt320/level/da1-keeps-level-three-after-decscl#demo` ❔</sub>

<a id="dec-vt320-level-decscl-sixty-one-drops-vt300-reports"></a>

## ❔ In VT100 mode the newer questions go unanswered

When a VT320 is told to behave like a VT100, it should act like one, including not answering questions a VT100 never knew, such as "is this switch on?" or "give me the full cursor report". Old programs written for the VT100 can then run on it unchanged, and the absence of an answer tells newer programs which mode is in force.

**What you should see:** The terminal was told to behave like a VT100, then asked for the full cursor report and whether automatic wrapping is on. Both "Terminal answered:" lines must read "(no answer)", like the correct answers above them. A reply spelled out on either line means the terminal still answers a question that only exists outside VT100 mode. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![In VT100 mode the newer questions go unanswered on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/level/decscl-sixty-one-drops-vt300-reports--demo.svg)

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

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal and [“Asking for the saved-cursor details: the position”](#dec-vt320-reports-deccir-reports-cursor-position), which came out unobservable on this terminal and [“Asking whether a standard switch is on or off”](#dec-vt320-reports-decrqm-ansi-mode-reports-set-or-reset), which came out unobservable on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: reprobed after DECSCL: level 2

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/level/decscl-sixty-one-drops-vt300-reports/README.md)

<sub>`dec-vt320/level/decscl-sixty-one-drops-vt300-reports` · status draft · tests `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqpsr` ❔, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqm-dec` ❔, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqm-ansi` ❔, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#demo` ❔</sub>

<a id="dec-vt320-reports-decrqm-ansi-mode-reports-set-or-reset"></a>

## ❔ Asking whether a standard switch is on or off

Terminals have on/off switches called modes; insert mode, for example, makes new text push the rest of the line to the right instead of writing over it. A program can ask whether such a switch is on, so that it can change it for a while and afterwards put it back exactly as it found it.

**What you should see:** Insert mode (switch number 4) was switched on and the terminal was asked about it: the line "Terminal answered:" must match the line above it, "Correct answer: DECRQM says 4 is set (1)". Then it was switched off and asked about again, and the second pair of lines must match too, ending in "reset (2)". A terminal that reports the wrong state shows the other word and number; "(no answer)" means it did not answer the question at all. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether a standard switch is on or off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset--demo.svg)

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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *irm*: this could not be checked: DECRQM not answered
- Test *lnm*: this could not be checked: DECRQM not answered
- Test *demo*: this could not be checked: DECRQM not answered

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset` · status verified-provisional · tests `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#irm` ❔, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#lnm` ❔, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#demo` ❔</sub>

<a id="dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset"></a>

## ✅ Asking whether one of DEC's own switches is on or off

Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. A program can ask whether each is on, so that it can restore the terminal exactly as it found it when it finishes.

**What you should see:** Automatic wrapping (DEC switch number 7) was switched off and the terminal was asked about it: the line "Terminal answered:" must match "Correct answer: DECRQM says ?7 is reset (2)" above it. Then wrapping was switched back on and the second pair of lines must match, ending in "set (1)". The wrong word or number means the terminal reports the switch wrongly; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether one of DEC's own switches is on or off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset` · status verified-provisional · tests `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decom` ✅, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decawm` ✅, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#demo` ✅</sub>

<a id="dec-vt320-reports-decrqm-unknown-mode-answers-zero"></a>

## ❔ Asking about a switch the terminal does not have

When a program asks about a switch the terminal has never heard of, the terminal should still answer, saying it does not know that switch. Programs use this to find out which switches exist, and a terminal that stays silent leaves them waiting for an answer that never comes.

**What you should see:** The terminal was asked about standard switch number 99 and DEC switch number 9999, neither of which exists. Each "Terminal answered:" line must match the line above it, ending in "not recognised (0)". "(no answer)" means the terminal ignored the question; any other word means it claimed to know a switch that does not exist. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking about a switch the terminal does not have on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrqm-unknown-mode-answers-zero--demo.svg)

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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *ansi*: this could not be checked: DECRQM not answered
- Test *demo*: this could not be checked: DECRQM not answered

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/decrqm-unknown-mode-answers-zero/README.md)

<sub>`dec-vt320/reports/decrqm-unknown-mode-answers-zero` · status verified-provisional · tests `dec-vt320/reports/decrqm-unknown-mode-answers-zero#ansi` ❔, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#dec` ✅, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#demo` ❔</sub>

<a id="dec-vt320-reports-decrqm-hem-answers-permanently-reset"></a>

## ❔ A switch the terminal cannot turn on says it is fixed off

Some standard switches describe features a terminal does not have. Asked about such a switch, the terminal should say it is off and cannot be turned on, rather than just "off", so a program knows there is no point trying. The VT320 answers this way for switch number 10, which would change the direction in which inserted characters push the rest of the line.

**What you should see:** The terminal was asked about standard switch 10, then told to turn it on and asked again. Both "Terminal answered:" lines must match the lines above them, ending in "permanently reset (4)". "reset (2)" means the terminal does not say the switch is fixed; "set (1)" means it claims to have turned on a feature the VT320 does not have; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![A switch the terminal cannot turn on says it is fixed off on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrqm-hem-answers-permanently-reset--demo.svg)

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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *asked*: this could not be checked: DECRQM not answered
- Test *after-set*: this could not be checked: DECRQM not answered
- Test *demo*: this could not be checked: DECRQM not answered

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/decrqm-hem-answers-permanently-reset/README.md)

<sub>`dec-vt320/reports/decrqm-hem-answers-permanently-reset` · status verified-provisional · tests `dec-vt320/reports/decrqm-hem-answers-permanently-reset#asked` ❔, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#after-set` ❔, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#demo` ❔</sub>

<a id="dec-vt320-reports-decrqss-reports-top-and-bottom-margins"></a>

## ✅ Asking where the scrolling area is

A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. It can also ask the terminal where that area currently is, which lets it borrow the screen, change the area, and put it back afterwards.

**What you should see:** The scrolling area was set to rows 6 to 12, shown by the bracket on the right, and the terminal was asked where it is: the line "Terminal answered:" must start with "DECRQSS "r" answered "6;12r"", like the correct answer above it (a "(flag …)" number after it is not part of this check). Other numbers mean the terminal reports the wrong area; "answered nothing" or "(no answer)" means it did not report it.

![Asking where the scrolling area is on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrqss-reports-top-and-bottom-margins--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-top-and-bottom-margins/README.md)

<sub>`dec-vt320/reports/decrqss-reports-top-and-bottom-margins` · status verified-provisional · tests `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#three-to-ten` ✅, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#five-to-twenty` ✅, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo` ✅</sub>

<a id="dec-vt320-reports-decrqss-reports-graphic-rendition"></a>

## ✅ Asking which text style is switched on

Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. A program can ask which styles are on at the moment, so that it can write something in its own style and then return to the one that was in use.

**What you should see:** The word "Sample" is written bold, underlined and in reverse colours, and the terminal was asked which styles were on while it was written. The line "Terminal answered:" must name the same numbers as the correct answer above it, 0, 1, 4 and 7, in any order (a "(flag …)" number after it is not part of this check). Missing or extra numbers mean the terminal reports styles wrongly; "answered nothing" or "(no answer)" means it did not report them.

![Asking which text style is switched on on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrqss-reports-graphic-rendition--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/decrqss-reports-graphic-rendition` · status verified-provisional · tests `dec-vt320/reports/decrqss-reports-graphic-rendition#bold-underline-reverse` ✅, `dec-vt320/reports/decrqss-reports-graphic-rendition#blink` ✅, `dec-vt320/reports/decrqss-reports-graphic-rendition#normal` ✅, `dec-vt320/reports/decrqss-reports-graphic-rendition#demo` ✅</sub>

<a id="dec-vt320-reports-decrqss-reports-conformance-level"></a>

## ❔ Asking which terminal generation the terminal is imitating

A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. Asking which one is in force tells the program which features it can use right now, because the answer to "what kind of terminal are you" names only the newest generation the terminal is capable of.

**What you should see:** The terminal was switched to VT300 behaviour with 7-bit replies, then asked which level is in force. The line "Terminal answered:" must start with "DECRQSS "\\"p" answered "63;1\\"p"", like the correct answer above it: 63 is Level 3 and 1 means 7-bit replies (a "(flag …)" number after it is not part of this check). A different first number means the terminal reports another level; "answered nothing" or "(no answer)" means it did not report it.

![Asking which terminal generation the terminal is imitating on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrqss-reports-conformance-level--demo.svg)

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

- Test *demo*: DECRQSS cannot report this setting; reprobed after DECSCL: level 2

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-conformance-level/README.md)

<sub>`dec-vt320/reports/decrqss-reports-conformance-level` · status verified-provisional · tests `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit` ❔, `dec-vt320/reports/decrqss-reports-conformance-level#demo` ❔</sub>

<a id="dec-vt320-reports-decrqss-reports-character-protection"></a>

## 🚫 Asking whether new text is protected from erasing

A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. The program can ask whether that protection is switched on for the text it writes next.

**What you should see:** Protection was switched on and the terminal was asked about it: the line "Terminal answered:" must start with "DECRQSS "\\"q" answered "1\\"q"". Protection was then switched off and the second answer must start with "0\\"q" (or "2\\"q", which means the same). A "(flag …)" number after either is not part of this check. Swapped numbers mean the terminal reports protection wrongly; "answered nothing" or "(no answer)" means it did not report it. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether new text is protected from erasing on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrqss-reports-character-protection--demo.svg)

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

- Test *on*: the terminal did not answer at all, so it does not support this
- Test *off*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-character-protection/README.md)

<sub>`dec-vt320/reports/decrqss-reports-character-protection` · status verified-provisional · tests `dec-vt320/reports/decrqss-reports-character-protection#on` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#off` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#demo` 🚫</sub>

<a id="dec-vt320-reports-decrqss-unknown-request-has-no-data"></a>

## ✅ Asking about a setting the terminal cannot report

When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. Programs rely on that to tell "not supported" apart from a real value, and to avoid waiting for an answer that never comes.

**What you should see:** The terminal was asked for a setting named "z", which no DEC terminal has. The line "Terminal answered:" must read "DECRQSS "z" answered nothing", like the correct answer above it; the "(flag …)" number after it is not part of this check. Any quoted text after "answered" means the terminal invented a value; "(no answer)" means it did not reply at all.

![Asking about a setting the terminal cannot report on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrqss-unknown-request-has-no-data--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt320/reports/decrqss-unknown-request-has-no-data/README.md)

<sub>`dec-vt320/reports/decrqss-unknown-request-has-no-data` · status verified-provisional · tests `dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final` ✅, `dec-vt320/reports/decrqss-unknown-request-has-no-data#demo` ✅</sub>

<a id="dec-vt320-reports-decrpss-valid-flag-is-zero"></a>

## ❌ The first digit of a settings report says whether the question made sense

Every answer to a settings question starts with a digit saying whether the question was understood. The VT320's manuals say 0 means understood and 1 means not; later DEC documents, the VT420 and xterm use the opposite. A program that reads the digit has to know which convention the terminal follows.

**What you should see:** The terminal was asked for the text style, a setting it knows, and then for a setting named "z", which it does not know. Following the VT320 manuals, the first answer must start ESC P 0 $ r and the second must be exactly ESC P 1 $ r ESC \\, matching the correct answers above them. A terminal that follows DEC's later documents and xterm shows 1 in the first answer; its second line then reads "(not checked: an earlier step failed)", because checking stops at the first wrong answer. "(no answer)" means the terminal did not reply.

![The first digit of a settings report says whether the question made sense on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrpss-valid-flag-is-zero--demo.svg)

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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/decrpss-valid-flag-is-zero/README.md)

<sub>`dec-vt320/reports/decrpss-valid-flag-is-zero` · status disputed · tests `dec-vt320/reports/decrpss-valid-flag-is-zero#valid` ❌, `dec-vt320/reports/decrpss-valid-flag-is-zero#invalid` ❌, `dec-vt320/reports/decrpss-valid-flag-is-zero#demo` ❌</sub>

<a id="dec-vt320-reports-deccir-reports-cursor-position"></a>

## ❔ Asking for the saved-cursor details: the position

Besides the ordinary "where is the cursor" question, a VT320 can send a fuller report of everything that saving the cursor would remember: its position, the text style, the character sets in use and a few flags. A program uses it to save that state and restore it later. This behaviour checks the position part of the report.

**What you should see:** The cursor was put in the gap of the brackets on row 8, column 31, and the terminal was asked for the fuller report. The line "Terminal answered:" must match "Correct answer: DECCIR reports row 8, col 31, page 1" above it. Other numbers mean the report gives the wrong place; "(no answer)" means the terminal does not send this report.

![Asking for the saved-cursor details: the position on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/deccir-reports-cursor-position--demo.svg)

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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *mid-screen*: this could not be checked: no route: needs one of :decrqpsr
- Test *bottom-right*: this could not be checked: no route: needs one of :decrqpsr
- Test *demo*: this could not be checked: no route: needs one of :decrqpsr

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-cursor-position/README.md)

<sub>`dec-vt320/reports/deccir-reports-cursor-position` · status verified-provisional · tests `dec-vt320/reports/deccir-reports-cursor-position#mid-screen` ❔, `dec-vt320/reports/deccir-reports-cursor-position#bottom-right` ❔, `dec-vt320/reports/deccir-reports-cursor-position#demo` ❔</sub>

<a id="dec-vt320-reports-deccir-reports-origin-and-wrap-flags"></a>

## ❔ Asking for the saved-cursor details: origin mode and the waiting wrap

The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. A program that saves and restores the cursor through this report loses those details if the flags are wrong.

**What you should see:** X was written in the last column of row 5 and the terminal was asked for the report at once: the first "Terminal answered:" line must match "DECCIR reports pending-wrap T" (T means yes). Then origin mode was switched on and the report requested again: the second line must match "DECCIR reports origin T". NIL instead of T means the flag is missing from the report; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: origin mode and the waiting wrap on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/deccir-reports-origin-and-wrap-flags--demo.svg)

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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *pending-ss2*: this could not be checked: no route: needs one of :decrqpsr
- Test *pending-ss3*: this could not be checked: no route: needs one of :decrqpsr
- Test *pending-wrap*: this could not be checked: no route: needs one of :decrqpsr
- Test *origin*: this could not be checked: no route: needs one of :decrqpsr
- Test *demo*: this could not be checked: no route: needs one of :decrqpsr

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-origin-and-wrap-flags/README.md)

<sub>`dec-vt320/reports/deccir-reports-origin-and-wrap-flags` · status verified-provisional · tests `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss2` ❔, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss3` ❔, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-wrap` ❔, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#origin` ❔, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#demo` ❔</sub>

<a id="dec-vt320-reports-deccir-reports-graphic-rendition"></a>

## ❔ Asking for the saved-cursor details: the text style

The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. A program that saves the cursor through this report and later restores it needs these styles reported correctly, or the text it writes afterwards changes appearance.

**What you should see:** Bold and underline were switched on and the report requested: the first "Terminal answered:" line must match "DECCIR reports attrs (:BOLD :UNDERLINE)". Then blinking and reverse colours alone were switched on: the second line must match "DECCIR reports attrs (:BLINK :REVERSE)". A missing or extra name means the report gets the styles wrong; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: the text style on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/deccir-reports-graphic-rendition--demo.svg)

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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *bold-underline*: this could not be checked: no route: needs one of :decrqpsr
- Test *blink-reverse*: this could not be checked: no route: needs one of :decrqpsr
- Test *normal*: this could not be checked: no route: needs one of :decrqpsr
- Test *demo*: this could not be checked: no route: needs one of :decrqpsr

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/deccir-reports-graphic-rendition` · status verified-provisional · tests `dec-vt320/reports/deccir-reports-graphic-rendition#bold-underline` ❔, `dec-vt320/reports/deccir-reports-graphic-rendition#blink-reverse` ❔, `dec-vt320/reports/deccir-reports-graphic-rendition#normal` ❔, `dec-vt320/reports/deccir-reports-graphic-rendition#demo` ❔</sub>

<a id="dec-vt320-reports-deccir-reports-character-sets"></a>

## ❔ Asking for the saved-cursor details: the character sets

A terminal keeps up to four character sets loaded, such as ordinary letters and the line-drawing set used for boxes, and switches between them. The fuller cursor report says which sets are loaded and which one is in use, so a program can put them back after borrowing the line-drawing set.

**What you should see:** The line-drawing set was loaded as the second set and switched in, which turns the letters l, q and k into the top of a box on row 6. The report was requested then: the line "Terminal answered:" must match "DECCIR reports gl 1, g0 "B", g1 "0"" (set 1 in use; ordinary letters in set 0, line drawing in set 1). Other values mean the report gets the sets wrong; "(no answer)" means the terminal does not send this report.

![Asking for the saved-cursor details: the character sets on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/deccir-reports-character-sets--demo.svg)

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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *g1-line-drawing*: this could not be checked: no route: needs one of :decrqpsr
- Test *demo*: this could not be checked: no route: needs one of :decrqpsr

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-sets/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-sets` · status verified-provisional · tests `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing` ❔, `dec-vt320/reports/deccir-reports-character-sets#demo` ❔</sub>

<a id="dec-vt320-reports-dectabsr-lists-tab-stops"></a>

## ❔ Asking where the tab stops are

The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. It can also ask the terminal for the list of stops, so it can set its own for a table and put the original ones back afterwards.

**What you should see:** All tab stops were cleared and new ones set at columns 5, 12 and 30, marked by dots on row 6. On row 7 the letters A, B and C were written after tabs and sit under the dots. The line "Terminal answered:" must match "Correct answer: tab stops at 5, 12, 30" above it. Other numbers mean the report lists the wrong stops; "(no answer)" means the terminal does not send this report.

![Asking where the tab stops are on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/dectabsr-lists-tab-stops--demo.svg)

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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *three-stops*: this could not be checked: no route: needs one of :decrqpsr
- Test *none*: this could not be checked: no route: needs one of :decrqpsr
- Test *demo*: this could not be checked: no route: needs one of :decrqpsr

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/dectabsr-lists-tab-stops/README.md)

<sub>`dec-vt320/reports/dectabsr-lists-tab-stops` · status verified-provisional · tests `dec-vt320/reports/dectabsr-lists-tab-stops#three-stops` ❔, `dec-vt320/reports/dectabsr-lists-tab-stops#none` ❔, `dec-vt320/reports/dectabsr-lists-tab-stops#demo` ❔</sub>

<a id="dec-vt320-reports-decrsps-restores-tab-stops"></a>

## ❌ Putting back a saved list of tab stops

A program that has asked for the list of tab stops can later send the same list back, and the terminal sets exactly those stops again. This lets a program use its own tab stops for a while and then leave the terminal as it found it.

**What you should see:** All tab stops were cleared, then a saved list naming columns 5, 12 and 30 was sent back. On row 7 the letters A, B and C were written after tabs and must sit under the three dots on row 6. The cursor was then asked where it is after a further tab from column 12: the line "Terminal answered:" must match "Correct answer: row 8, column 30". Letters past the dots, or "row 8, column 80", mean the list was not taken; the letters bunch up at the right edge when no stops were set at all.

![Putting back a saved list of tab stops on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrsps-restores-tab-stops--demo.svg)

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
- Test *demo*: expected the terminal to report the cursor at row 8, column 30; it reported row 8, column 80

**Why this could not be scored**

- Test *reported*: this could not be checked: no route: needs one of :decrqpsr

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/decrsps-restores-tab-stops/README.md)

<sub>`dec-vt320/reports/decrsps-restores-tab-stops` · status verified-provisional · tests `dec-vt320/reports/decrsps-restores-tab-stops#tab-walk` ❌, `dec-vt320/reports/decrsps-restores-tab-stops#reported` ❔, `dec-vt320/reports/decrsps-restores-tab-stops#demo` ❌</sub>

<a id="dec-vt320-reports-decrqupss-reports-supplemental-set"></a>

## 🚫 Asking which set of accented letters the user prefers

A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. A program can ask which one is picked, so that it sends accented letters in the codes the terminal will show correctly.

**What you should see:** The terminal, with its factory settings, was asked which extra character set the user prefers. The line "Terminal answered:" must match the correct answer above it, ESC P 0 ! u % 5 ESC \\, which names DEC's own set. ESC P 1 ! u A ESC \\ names the equally valid Latin-1 preference; any other letters after the u name a set that is not a supplemental set at all; "(no answer)" means the terminal does not answer the question.

![Asking which set of accented letters the user prefers on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/decrqupss-reports-supplemental-set--demo.svg)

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

- Test *factory-default*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/decrqupss-reports-supplemental-set/README.md)

<sub>`dec-vt320/reports/decrqupss-reports-supplemental-set` · status draft · tests `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default` 🚫, `dec-vt320/reports/decrqupss-reports-supplemental-set#demo` 🚫</sub>

<a id="dec-vt320-reports-deccir-reports-character-protection"></a>

## ❔ Asking whether saved-cursor text is protected from erasing

The full cursor report includes whether newly written text is protected from selective erasing. A program saving this report needs that flag to restore the protection correctly.

**What you should see:** Protection is switched on and then off. The two answers should say protected T and protected NIL respectively. A second T means the report kept protection switched on after it was cleared.

![Asking whether saved-cursor text is protected from erasing on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt320/reports/deccir-reports-character-protection--demo.svg)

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

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *on-and-off*: this could not be checked: no route: needs one of :decrqpsr
- Test *demo*: this could not be checked: no route: needs one of :decrqpsr

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-protection/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-protection` · status draft · tests `dec-vt320/reports/deccir-reports-character-protection#on-and-off` ❔, `dec-vt320/reports/deccir-reports-character-protection#demo` ❔</sub>

<a id="dec-vt420-checksum-decrqcra-echoes-request-id"></a>

## ❔ Asking for a checksum of part of the screen

A program can ask the terminal for a checksum, a single number computed from the characters in a block of the screen, and tag the question with a number of its own; the answer carries the same tag, so the program can match answers to questions. Test tools use this to check what is on the screen without seeing it.

**What you should see:** The line "Terminal answered:" shows a checksum report for row 8, columns 1 to 12, tagged "pid 11" like the request, with some value after it, as the line "Correct answer:" above it describes. The value itself does not matter here. "(no answer)" means the terminal does not report checksums; a different pid means it lost the request's tag.

![Asking for a checksum of part of the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/checksum/decrqcra-echoes-request-id--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Asking for a checksum of part of the screen                                     |
|                                                                                |
|The terminal was asked for a checksum of row 8, columns 1 to 12, with the       |
|request tagged 11. The answer must carry the same tag.                          |
|                                                                                |
|                                                                                |
|                                                                                |
|Hello, world                                                                    |
|                                                                                |
|                                                                                |
|Correct answer:      checksum of 8;1;8;12 pid 11 value (any)                    |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *reply-shape*: this could not be checked: DECRQCRA not answered
- Test *demo*: this could not be checked: DECRQCRA not answered

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-echoes-request-id/README.md)

<sub>`dec-vt420/checksum/decrqcra-echoes-request-id` · status verified-provisional · tests `dec-vt420/checksum/decrqcra-echoes-request-id#reply-shape` ❔, `dec-vt420/checksum/decrqcra-echoes-request-id#demo` ❔</sub>

<a id="dec-vt420-checksum-decrqcra-same-text-same-sum"></a>

## ❔ The same text gives the same checksum

A checksum is only useful if the same screen contents always give the same number. Asked for checksums of two places on the screen that hold identical text, the terminal must report the same value for both.

**What you should see:** Rows 8 and 10 both read "Hello, world". Below the line "Terminal answered:" the terminal's checksum for row 8 is shown as "value" and its checksum for row 10 as "other-value": the two numbers must be the same. Different numbers mean the checksum depends on something other than the text; "(no answer)" means the terminal does not report checksums.

![The same text gives the same checksum on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/checksum/decrqcra-same-text-same-sum--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|The same text gives the same checksum                                           |
|                                                                                |
|The terminal was asked for checksums of row 8 and of row 10, columns 1 to       |
|12. Both hold the same text, so both values must be the same number.            |
|                                                                                |
|                                                                                |
|                                                                                |
|Hello, world                                                                    |
|                                                                                |
|Hello, world                                                                    |
|                                                                                |
|                                                                                |
|Correct answer: value and other-value are the same number.                      |
|Terminal answered:                                                              |
|(no answer)                                                                     |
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

- Test *equal*: this could not be checked: DECRQCRA not answered
- Test *equal-with-offset*: this could not be checked: DECRQCRA not answered
- Test *demo*: this could not be checked: DECRQCRA not answered

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-same-text-same-sum/README.md)

<sub>`dec-vt420/checksum/decrqcra-same-text-same-sum` · status verified-provisional · tests `dec-vt420/checksum/decrqcra-same-text-same-sum#equal` ❔, `dec-vt420/checksum/decrqcra-same-text-same-sum#equal-with-offset` ❔, `dec-vt420/checksum/decrqcra-same-text-same-sum#demo` ❔</sub>

<a id="dec-vt420-checksum-decrqcra-one-cell-changes-sum"></a>

## ❔ A single changed letter changes the checksum

A checksum is only useful if it notices changes. Asked for checksums of two places on the screen whose text differs in just one letter, the terminal must report different values.

**What you should see:** Row 8 reads "Hello, world" and row 10 "Hello, World", with a capital W. Below the line "Terminal answered:" the terminal's checksum for row 8 is shown as "value" and its checksum for row 10 as "other-value": the two numbers must differ. Equal numbers mean the checksum missed the change; "(no answer)" means the terminal does not report checksums.

![A single changed letter changes the checksum on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/checksum/decrqcra-one-cell-changes-sum--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|A single changed letter changes the checksum                                    |
|                                                                                |
|The terminal was asked for checksums of row 8 and of row 10, columns 1 to       |
|12. They differ in one letter, so the two values must differ.                   |
|                                                                                |
|                                                                                |
|                                                                                |
|Hello, world                                                                    |
|                                                                                |
|Hello, World                                                                    |
|                                                                                |
|                                                                                |
|Correct answer: value and other-value are different numbers.                    |
|Terminal answered:                                                              |
|(no answer)                                                                     |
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

- Test *differs*: this could not be checked: DECRQCRA not answered
- Test *differs-by-blank*: this could not be checked: DECRQCRA not answered
- Test *demo*: this could not be checked: DECRQCRA not answered

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-one-cell-changes-sum/README.md)

<sub>`dec-vt420/checksum/decrqcra-one-cell-changes-sum` · status verified-provisional · tests `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs` ❔, `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs-by-blank` ❔, `dec-vt420/checksum/decrqcra-one-cell-changes-sum#demo` ❔</sub>

<a id="dec-vt420-edit-decic-inserts-columns"></a>

## ❌ Inserting blank columns

A program can open a blank column, or several, down the whole height of the scrolling area in one request: everything to the right of the cursor column shifts right on every line at once. Spreadsheets and tables use it to add a column without redrawing every row.

**What you should see:** Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, a three-column gap has opened between J and K, so the letters from K onwards sit three columns further right. The top and bottom rows of the alphabet lie outside the margins and are unchanged, with no gap. If no gap appears, the request was ignored; if the gap shows on every row, the margins were ignored.

![Inserting blank columns on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/edit/decic-inserts-columns--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Inserting blank columns                                                         |
|                                                                                |
|The top and bottom margins were set to the five middle rows, and three          |
|columns were inserted at the K of the middle row.                               |
|                                                                                |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|                                                                                |
|The five middle rows should show a gap between J and K; the top and             |
|bottom rows lie outside the margins and keep their letters together.            |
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

- Test *insert*: expected row 3 to read “AB  CDEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “AB  CDEFGHIJ”; row 4 read “ABCDEFGHIJ”; expected row 5 to read “AB  CDEFGHIJ”; row 5 read “ABCDEFGHIJ”
- Test *within-top-bottom-margins*: expected row 3 to read “AB  CDEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “AB  CDEFGHIJ”; row 4 read “ABCDEFGHIJ”
- Test *demo*: expected row 7 to read “         ABCDEFGHIJ   KLMNOPQRSTUVWXYZ”; row 7 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 11 to read “         ABCDEFGHIJ   KLMNOPQRSTUVWXYZ”; row 11 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/edit/decic-inserts-columns/README.md)

<sub>`dec-vt420/edit/decic-inserts-columns` · status verified-provisional · tests `dec-vt420/edit/decic-inserts-columns#insert` ❌, `dec-vt420/edit/decic-inserts-columns#within-top-bottom-margins` ❌, `dec-vt420/edit/decic-inserts-columns#outside-margins-ignored` ✅, `dec-vt420/edit/decic-inserts-columns#demo` ❌</sub>

<a id="dec-vt420-edit-decdc-deletes-columns"></a>

## ❌ Deleting columns

A program can remove a column, or several, down the whole height of the scrolling area in one request: everything to the right closes up on every line at once. Spreadsheets and tables use it to remove a column without redrawing every row.

**What you should see:** Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, the letters K, L and M have been removed, so N follows J directly. The top and bottom rows lie outside the margins and still show the whole alphabet. If K, L and M are still on the middle rows, the request was ignored; if they are missing from every row, the margins were ignored.

![Deleting columns on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/edit/decdc-deletes-columns--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Deleting columns                                                                |
|                                                                                |
|The top and bottom margins were set to the five middle rows, and three          |
|columns were deleted at the K of the middle row.                                |
|                                                                                |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|         ABCDEFGHIJKLMNOPQRSTUVWXYZ                                             |
|                                                                                |
|The five middle rows should go straight from J to N; the top and bottom         |
|rows lie outside the margins and keep the whole alphabet.                       |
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

- Test *delete*: expected row 3 to read “ABEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “ABEFGHIJ”; row 4 read “ABCDEFGHIJ”; expected row 5 to read “ABEFGHIJ”; row 5 read “ABCDEFGHIJ”
- Test *within-top-bottom-margins*: expected row 3 to read “ABEFGHIJ”; row 3 read “ABCDEFGHIJ”; expected row 4 to read “ABEFGHIJ”; row 4 read “ABCDEFGHIJ”
- Test *demo*: expected row 7 to read “         ABCDEFGHIJNOPQRSTUVWXYZ”; row 7 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 11 to read “         ABCDEFGHIJNOPQRSTUVWXYZ”; row 11 read “         ABCDEFGHIJKLMNOPQRSTUVWXYZ”

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/edit/decdc-deletes-columns/README.md)

<sub>`dec-vt420/edit/decdc-deletes-columns` · status verified-provisional · tests `dec-vt420/edit/decdc-deletes-columns#delete` ❌, `dec-vt420/edit/decdc-deletes-columns#within-top-bottom-margins` ❌, `dec-vt420/edit/decdc-deletes-columns#outside-margins-ignored` ✅, `dec-vt420/edit/decdc-deletes-columns#demo` ❌</sub>

<a id="dec-vt420-geometry-decscpp-selects-132-columns"></a>

## ❌ Setting the page width to 80 or 132 columns without clearing the screen

A program can ask for a wide screen of 132 columns, for tables and listings with long lines, and for the usual 80 columns again afterwards. Unlike the older switch for the same purpose, this request does not clear the screen.

**What you should see:** The screen is wide: on row 8 the sentence "the screen is 132 columns wide -&gt;|" ends with its bar in the last column, 132, at the far right. The line "Terminal answered:" must match the line "Correct answer: row 8, column 132" above it. If the screen stayed 80 columns wide, the sentence is crammed against the right edge of an ordinary-width screen and the terminal answers column 80.

![Setting the page width to 80 or 132 columns without clearing the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/geometry/decscpp-selects-132-columns--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Setting the page width to 80 or 132 columns without clearing the screen         |
|                                                                                |
|The screen was switched to 132 columns, and the sentence on row 8 was           |
|written to end in column 132, the last one.                                     |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                               t|
|he screen is 132 columns wide ->|                                               |
|                                                                                |
|Correct answer:      row 8, column 132                                          |
|Terminal answered:   row 8, column 80                                           |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *wide*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 8, column 132; it reported row 8, column 80

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/geometry/decscpp-selects-132-columns/README.md)

<sub>`dec-vt420/geometry/decscpp-selects-132-columns` · status verified-provisional · tests `dec-vt420/geometry/decscpp-selects-132-columns#wide` ❌, `dec-vt420/geometry/decscpp-selects-132-columns#default-is-80` ✅, `dec-vt420/geometry/decscpp-selects-132-columns#demo` ❌</sub>

<a id="dec-vt420-geometry-decslpp-sets-lines-per-page"></a>

## ❌ Making the page taller

A program can ask for pages with more lines than the usual 24, for example 36, so that more text fits on one page. On a VT420 the page lives in the terminal's memory and the screen shows the part around the cursor; terminals in a window simply grow taller.

**What you should see:** The page is 36 lines long: the line "this is line 36, the last line of the page" sits on the bottom row, with the cursor on it, and the report under "Correct answer:" says row 36. If the page stayed 24 lines long, that line ends up on row 24 and the report says row 24.

![Making the page taller on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/geometry/decslpp-sets-lines-per-page--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 24, column 43
+--------------------------------------------------------------------------------+
|Making the page taller                                                          |
|                                                                                |
|The page was set to 36 lines, and the line below was written on line 999,       |
|which must stop at the last line of the page, 36.                               |
|                                                                                |
|Correct answer:      row 36, column 43                                          |
|Terminal answered:   row 24, column 43                                          |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|this is line 36, the last line of the page                                      |
+--------------------------------------------------------------------------------+
```

</details>

**What went wrong**

- Test *thirty-six*: expected the terminal to report the cursor at row 36, column 1; it reported row 24, column 1
- Test *demo*: expected the terminal to report the cursor at row 36, column 43; it reported row 24, column 43

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/geometry/decslpp-sets-lines-per-page/README.md)

<sub>`dec-vt420/geometry/decslpp-sets-lines-per-page` · status verified-provisional · tests `dec-vt420/geometry/decslpp-sets-lines-per-page#thirty-six` ❌, `dec-vt420/geometry/decslpp-sets-lines-per-page#demo` ❌</sub>

<a id="dec-vt420-geometry-decsnls-sets-lines-per-screen"></a>

## ❔ Showing more lines on the screen

A VT420 can fit more lines on the screen by switching to a smaller font. It chooses among sizes that fit 24, 39 or 49 lines of text, but shows no more text than the page holds. Here a program asks to see all 36 lines of a 36-line page, then checks how many are actually on view.

**What you should see:** The screen shows 36 lines. The terminal was asked how much of the page it displays, and the line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ 3 6 ; 8 0 ; 1 ; 1 ; 1 " w: 36 lines and 80 columns, starting at line 1, column 1 of page 1. An answer starting with 24 means the screen still shows 24 lines.

![Showing more lines on the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/geometry/decsnls-sets-lines-per-screen--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 24, column 16
+--------------------------------------------------------------------------------+
|Showing more lines on the screen                                                |
|                                                                                |
|The page was made 36 lines long and the screen set to show 36 lines; then       |
|the terminal was asked how much of the page it displays.                        |
|                                                                                |
|Correct answer:      ESC [ 3 6 ; 8 0 ; 1 ; 1 ; 1 " w                            |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|this is line 36                                                                 |
+--------------------------------------------------------------------------------+
```

</details>

**Why this could not be scored**

It depends on [“Asking how much of the page is on view”](#dec-vt420-reports-decrqde-reports-displayed-extent), which came out unsupported on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: no reply before the sentinel

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/geometry/decsnls-sets-lines-per-screen/README.md)

<sub>`dec-vt420/geometry/decsnls-sets-lines-per-screen` · status verified-provisional · tests `dec-vt420/geometry/decsnls-sets-lines-per-screen#twenty-four-then-thirty-six` ❔, `dec-vt420/geometry/decsnls-sets-lines-per-screen#demo` ❔</sub>

<a id="dec-vt420-keyboard-decbkm-selects-backarrow-byte"></a>

## ✅ Backarrow can send Backspace or Delete

The demo taps Backspace twice. Backarrow mode set sends byte 8; mode reset sends byte 127. Neither byte is printed directly: the page spells out the captured bytes.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Backarrow can send Backspace or Delete on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/keyboard/decbkm-selects-backarrow-byte--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 9, column 29
+--------------------------------------------------------------------------------+
|Backarrow can send Backspace or Delete                                          |
|                                                                                |
|Gesture: Backspace; mode set                                                    |
|Expected escaped bytes: 0x08                                                    |
|Observed escaped bytes: 0x08                                                    |
|                                                                                |
|Gesture: Backspace; mode reset                                                  |
|Expected escaped bytes: 0x7F                                                    |
|Observed escaped bytes: 0x7F                                                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/keyboard/decbkm-selects-backarrow-byte/README.md)

<sub>`dec-vt420/keyboard/decbkm-selects-backarrow-byte` · status draft · tests `dec-vt420/keyboard/decbkm-selects-backarrow-byte#scored` ✅, `dec-vt420/keyboard/decbkm-selects-backarrow-byte#demo` ✅</sub>

<a id="dec-vt420-level-decscl-sixty-four-selects-level-four"></a>

## ❔ Choosing to work as a VT420

A VT420 can imitate older DEC terminals. A program chooses the level it wants; asking for level 4 turns on everything a VT420 can do. The terminal can then be asked which level it is working at, and must name level 4.

**What you should see:** The terminal was told to work at level 4, as a VT420, sending 7-bit replies, and was then asked which level it is working at. The line "Terminal answered:" must match the line "Correct answer:" above it, apart from a flag the terminal may add at the end: the important part is 64;1, meaning level 4 (the VT420 level) with 7-bit replies. A different first number means another level; "answered nothing" or "(no answer)" means the terminal does not report its level.

![Choosing to work as a VT420 on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/level/decscl-sixty-four-selects-level-four--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Choosing to work as a VT420                                                     |
|                                                                                |
|The terminal was told to work at level 4, as a VT420, with 7-bit replies,       |
|and then asked which level it is working at.                                    |
|                                                                                |
|                                                                                |
|Correct answer:      DECRQSS "\"p" answered "64;1\"p"                           |
|Terminal answered:   DECRQSS "\"p" answered nothing (flag 0)                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

It depends on [“Asking which terminal generation the terminal is imitating”](#dec-vt320-reports-decrqss-reports-conformance-level), which came out unobservable on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: DECRQSS cannot report this setting; reprobed after DECSCL: level 2

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/level/decscl-sixty-four-selects-level-four/README.md)

<sub>`dec-vt420/level/decscl-sixty-four-selects-level-four` · status verified-provisional · tests `dec-vt420/level/decscl-sixty-four-selects-level-four#level-four` ❔, `dec-vt420/level/decscl-sixty-four-selects-level-four#demo` ❔</sub>

<a id="dec-vt420-margins-declrmm-gates-left-right-margins"></a>

## ✅ Side margins only work after they are switched on

A VT420 can keep text inside a band of columns between a left and a right margin, but only after a program has switched that feature on; until then a request for side margins is ignored, and switching the feature off puts the margins back at the screen edges. Other terminals use the same code to save the cursor position, so the switch keeps older programs from narrowing the screen by accident.

**What you should see:** Two long sentences, on rows 6 and 12, each run in one unbroken line from column 10 to near the right edge. The first was written after side margins at columns 10 to 30 were requested while the feature was off; the second after margins were switched on, set and switched off again. If the margins took hold either time, that sentence breaks at column 30 and its end continues on the line below, starting at column 10.

![Side margins only work after they are switched on on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/margins/declrmm-gates-left-right-margins--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Side margins only work after they are switched on                               |
|                                                                                |
|Side margins at columns 10 to 30 were asked for while the feature was off,      |
|so this sentence must run on in one line:                                       |
|                                                                                |
|         This sentence runs on in one line, well past column 30, to here.       |
|                                                                                |
|                                                                                |
|Then side margins were switched on, set to columns 10 to 30, and switched       |
|off again, which puts them back at the screen edges:                            |
|                                                                                |
|         Margins were switched off again, so this one runs past 30 too.         |
|                                                                                |
|                                                                                |
|If side margins took hold, a sentence breaks at column 30 and its end           |
|carries on at column 10 of the line below it.                                   |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/margins/declrmm-gates-left-right-margins/README.md)

<sub>`dec-vt420/margins/declrmm-gates-left-right-margins` · status verified-provisional · tests `dec-vt420/margins/declrmm-gates-left-right-margins#ignored-while-off` ✅, `dec-vt420/margins/declrmm-gates-left-right-margins#switching-off-clears` ✅, `dec-vt420/margins/declrmm-gates-left-right-margins#demo` ✅</sub>

<a id="dec-vt420-margins-decslrm-sets-left-and-right-margins"></a>

## ✅ Setting the left and right margins

Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. Split-screen programs use this to keep a side panel still while the text in the rest of the screen moves.

**What you should see:** Row 8 shows a row of dots between two square brackets, at columns 9 and 21. With margins set to columns 10 and 20 and origin mode on, L was sent to the first column of the margin area and R to column 99; R must stop at the right margin. So L and R sit just inside the brackets, covering the first and the last dot. If the margins were not set, L lands at the left edge of the screen and R at the far right edge, and both dots stay visible.

![Setting the left and right margins on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/margins/decslrm-sets-left-and-right-margins--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Setting the left and right margins                                              |
|                                                                                |
|The side margins were set to columns 10 and 20, and origin mode was turned      |
|on. L was sent to the first column inside the margins and R to column 99,       |
|which must stop at the right margin:                                            |
|                                                                                |
|                                                                                |
|        [L.........R]                                                           |
|                                                                                |
|L and R should sit just inside the brackets, covering the end dots.             |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/margins/decslrm-sets-left-and-right-margins/README.md)

<sub>`dec-vt420/margins/decslrm-sets-left-and-right-margins` · status verified-provisional · tests `dec-vt420/margins/decslrm-sets-left-and-right-margins#margins` ✅, `dec-vt420/margins/decslrm-sets-left-and-right-margins#clamped-by-right-margin` ✅, `dec-vt420/margins/decslrm-sets-left-and-right-margins#demo` ✅</sub>

<a id="dec-vt420-margins-decslrm-homes-cursor"></a>

## ✅ Setting side margins sends the cursor home

When a program sets the left and right margins, the cursor jumps to the top-left corner of the screen. Programs rely on this so that, after changing the margins, they know exactly where the next text will appear.

**What you should see:** A star covers the dot in the top-left corner of the screen. The cursor had been placed on row 12, column 30, on the second dot, before the side margins were set, and the star was written straight afterwards. If setting the margins did not send the cursor home, the star covers the dot on row 12 instead and the top-left dot stays visible.

![Setting side margins sends the cursor home on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/margins/decslrm-homes-cursor--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|* <- a star should cover this dot                                               |
|                                                                                |
|Setting side margins sends the cursor home                                      |
|                                                                                |
|The cursor was put on row 12, column 30, and then the side margins were         |
|set. That must send the cursor to the top-left corner of the screen, where      |
|a star was written straight afterwards.                                         |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                             . <- a star here means the cursor stayed           |
|                                                                                |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/margins/decslrm-homes-cursor/README.md)

<sub>`dec-vt420/margins/decslrm-homes-cursor` · status verified-provisional · tests `dec-vt420/margins/decslrm-homes-cursor#with-margins` ✅, `dec-vt420/margins/decslrm-homes-cursor#defaulted` ✅, `dec-vt420/margins/decslrm-homes-cursor#demo` ✅</sub>

<a id="dec-vt420-margins-decslrm-ignores-invalid-margins"></a>

## ✅ Impossible side margins are ignored

If a program asks for a left margin that is not to the left of the right margin, the terminal ignores the request and keeps the margins it had. Ignoring a mistaken request is safer than squeezing all the text into a strip that makes no sense.

**What you should see:** The alphabet is written between two columns of bars at columns 9 and 21: abcdefghijk on row 8, lmnopqrstuv on row 9 and wxyz on row 10, all inside the bars. Margins at columns 10 and 20 were set first, then two impossible requests were sent, which must be ignored. If one of them was obeyed, the alphabet runs straight across the bars instead of wrapping inside them.

![Impossible side margins are ignored on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/margins/decslrm-ignores-invalid-margins--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Impossible side margins are ignored                                             |
|                                                                                |
|Margins at columns 10 and 20 were set, then a left margin right of the          |
|right one, and a margin area one column wide, were asked for. Both must be      |
|ignored, so the alphabet below wraps between the bars:                          |
|                                                                                |
|                                                                                |
|        |abcdefghijk|                                                           |
|        |lmnopqrstuv|                                                           |
|        |wxyz       |                                                           |
|                                                                                |
|                                                                                |
|If a bad request was obeyed, the letters run straight across the bars.          |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/margins/decslrm-ignores-invalid-margins/README.md)

<sub>`dec-vt420/margins/decslrm-ignores-invalid-margins` · status verified-provisional · tests `dec-vt420/margins/decslrm-ignores-invalid-margins#reversed` ✅, `dec-vt420/margins/decslrm-ignores-invalid-margins#single-column` ✅, `dec-vt420/margins/decslrm-ignores-invalid-margins#wrap-unchanged` ✅, `dec-vt420/margins/decslrm-ignores-invalid-margins#demo` ✅</sub>

<a id="dec-vt420-margins-cup-honours-left-right-margins"></a>

## ✅ With origin mode, rows and columns count from the margins

In origin mode a program gives positions relative to the top-left corner of its margin area instead of the whole screen, and the cursor cannot leave that area. With side margins, column 1 is the left margin, so a program can draw inside a panel without knowing where the panel sits on the screen.

**What you should see:** A frame of + - and | characters stands in the middle of the screen with the letter A in its top-left inside corner and Z in its bottom-right inside corner. Origin mode was on with the margins just inside the frame; A was sent to row 1, column 1 and Z to row 99, column 99. If positions counted from the screen instead, A lands in the top-left corner of the screen over the title, and Z in the bottom-right corner of the screen.

![With origin mode, rows and columns count from the margins on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/margins/cup-honours-left-right-margins--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|With origin mode, rows and columns count from the margins                       |
|                                                                                |
|Origin mode was on, with the margins just inside the frame. A was sent to       |
|row 1, column 1 and Z to row 99, column 99. Counted from the margins, A         |
|is in the frame's top-left inside corner and Z in its bottom-right one.         |
|                                                                                |
|                            +---------------------+                             |
|                            |A                    |                             |
|                            |                     |                             |
|                            |                     |                             |
|                            |                    Z|                             |
|                            +---------------------+                             |
|                                                                                |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/margins/cup-honours-left-right-margins/README.md)

<sub>`dec-vt420/margins/cup-honours-left-right-margins` · status verified-provisional · tests `dec-vt420/margins/cup-honours-left-right-margins#clamped-at-right-margin` ✅, `dec-vt420/margins/cup-honours-left-right-margins#counts-from-margins` ✅, `dec-vt420/margins/cup-honours-left-right-margins#demo` ✅</sub>

<a id="dec-vt420-margins-decawm-wraps-at-right-margin"></a>

## ✅ Text wraps at the right margin, back to the left margin

With side margins set and automatic wrapping on, text that reaches the right margin carries on at the left margin of the next line, not at the edge of the screen. This keeps text flowing inside a panel, like a column in a newspaper.

**What you should see:** The sentence "Text that reaches the right margin carries on at the left margin." is broken across four rows, up to 21 characters including spaces per row, all between the bars at columns 19 and 41. If the margins are not honoured, the sentence runs over the right bar to the screen edge and continues at the very start of the next row.

![Text wraps at the right margin, back to the left margin on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/margins/decawm-wraps-at-right-margin--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Text wraps at the right margin, back to the left margin                         |
|                                                                                |
|Side margins were set at columns 20 and 40, just inside the bars, and one       |
|sentence was written from the left margin of row 6:                             |
|                                                                                |
|                  |Text that reaches the|                                       |
|                  | right margin carries|                                       |
|                  | on at the left margi|                                       |
|                  |n.                   |                                       |
|                                                                                |
|                                                                                |
|Every letter should stay between the bars, wrapping onto the next row.          |
|                                                                                |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/margins/decawm-wraps-at-right-margin/README.md)

<sub>`dec-vt420/margins/decawm-wraps-at-right-margin` · status verified-provisional · tests `dec-vt420/margins/decawm-wraps-at-right-margin#wraps` ✅, `dec-vt420/margins/decawm-wraps-at-right-margin#demo` ✅</sub>

<a id="dec-vt420-margins-cr-returns-to-left-margin"></a>

## ✅ Carriage return goes back to the left margin

A carriage return sends the cursor back to the start of the line. With side margins set, the start of the line is the left margin when the cursor is inside the margins, and the edge of the screen when the cursor is to the left of them. Programs that write a panel line by line depend on this to start every line inside the panel.

**What you should see:** On rows 6, 7 and 8 a star covers the dot in column 10, the left margin: each star was written after a carriage return from column 30. On row 10 a star covers the dot in column 1: that carriage return came from column 5, left of the margin. If carriage return ignores the margin, the stars on rows 6 to 8 land in column 1 and their dots stay visible; if it always goes to the margin, the star on row 10 lands in column 10.

![Carriage return goes back to the left margin on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/margins/cr-returns-to-left-margin--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Carriage return goes back to the left margin                                    |
|                                                                                |
|The left margin is column 10. On rows 6 to 8 a carriage return was sent         |
|from column 30 and a star written: it must cover the dot in column 10.          |
|                                                                                |
|         *                                                                      |
|         *                                                                      |
|         *                                                                      |
|                                                                                |
|*          <- from column 5, left of the margin: the star covers column 1       |
|                                                                                |
|A dot left uncovered means the carriage return went to the wrong place.         |
|                                                                                |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/margins/cr-returns-to-left-margin/README.md)

<sub>`dec-vt420/margins/cr-returns-to-left-margin` · status verified-provisional · tests `dec-vt420/margins/cr-returns-to-left-margin#inside-margins` ✅, `dec-vt420/margins/cr-returns-to-left-margin#left-of-margin` ✅, `dec-vt420/margins/cr-returns-to-left-margin#demo` ✅</sub>

<a id="dec-vt420-margins-ind-scrolls-only-margin-box"></a>

## ✅ Scrolling stays inside the margin box

When the cursor moves down past the bottom margin, the terminal scrolls up only the text inside the box formed by the four margins; text to the left and right of the box stays where it is. This is what lets a program scroll one pane of a split screen while the panes beside it stand still.

**What you should see:** Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. Inside the frame the letters moved up one row, so the rows there read b, c, d, e and then a blank row at the bottom; outside the frame, on both sides, the rows still read a to e. If the whole lines scrolled, the side parts moved up too and the bottom row is blank all the way across.

![Scrolling stays inside the margin box on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/margins/ind-scrolls-only-margin-box--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Scrolling stays inside the margin box                                           |
|                                                                                |
|The four margins were set just inside the frame, and the cursor moved down      |
|past the bottom one: only the letters inside the frame may move up a row.       |
|                            +---------------------+                             |
|         aaaaaaaaaaaaaaaaaaa|bbbbbbbbbbbbbbbbbbbbb|aaaaaaaaaaaaaaaaaaa          |
|         bbbbbbbbbbbbbbbbbbb|ccccccccccccccccccccc|bbbbbbbbbbbbbbbbbbb          |
|         ccccccccccccccccccc|ddddddddddddddddddddd|ccccccccccccccccccc          |
|         ddddddddddddddddddd|eeeeeeeeeeeeeeeeeeeee|ddddddddddddddddddd          |
|         eeeeeeeeeeeeeeeeeee|                     |eeeeeeeeeeeeeeeeeee          |
|                            +---------------------+                             |
|                                                                                |
|Outside the frame the rows must still read a, b, c, d, e from the top;          |
|inside they read b, c, d, e and then a blank row.                               |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/margins/ind-scrolls-only-margin-box/README.md)

<sub>`dec-vt420/margins/ind-scrolls-only-margin-box` · status verified-provisional · tests `dec-vt420/margins/ind-scrolls-only-margin-box#index` ✅, `dec-vt420/margins/ind-scrolls-only-margin-box#line-feed` ✅, `dec-vt420/margins/ind-scrolls-only-margin-box#demo` ✅</sub>

<a id="dec-vt420-margins-ich-dch-stay-inside-margins"></a>

## ✅ Inserting and deleting characters stays inside the side margins

When a program inserts or deletes characters in a line, the rest of the line shifts right or left, but only as far as the right margin: characters pushed past it are lost, gaps open at it, and text beyond it does not move. With the cursor outside the margins nothing happens. This lets an editor change one pane of a split screen without disturbing the pane next to it.

**What you should see:** Rows 8 and 10 each hold a line of letters between two bars, with arrows outside the bars on both sides. On row 8 three blanks were inserted after "abcde": the letters after them moved right and the last three letters (2, 3, 4) were pushed out at the right bar. On row 10 three letters (f, g, h) were deleted: the rest moved left and a three-column gap opened just before the right bar. The bars and the arrows did not move. If the margins are ignored, the right bar and its arrows shift right on row 8 and left on row 10.

![Inserting and deleting characters stays inside the side margins on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/margins/ich-dch-stay-inside-margins--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Inserting and deleting characters stays inside the side margins                 |
|                                                                                |
|Side margins were set just inside the bars. Row 8: three blanks inserted        |
|after abcde. Row 10: three letters deleted after abcde. The bars and the        |
|arrows outside them must not move.                                              |
|                                                                                |
|                                                                                |
|<<<<<<<<<<<<<<<<<<|abcde   fghijklmnopqrstuvwxyz01|>>>>>>>>>>>>>>>>>>           |
|                                                                                |
|<<<<<<<<<<<<<<<<<<|abcdeijklmnopqrstuvwxyz01234   |>>>>>>>>>>>>>>>>>>           |
|                                                                                |
|                                                                                |
|Row 8 loses 2, 3 and 4 at the right bar; row 10 gets a gap before it.           |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/margins/ich-dch-stay-inside-margins/README.md)

<sub>`dec-vt420/margins/ich-dch-stay-inside-margins` · status verified-provisional · tests `dec-vt420/margins/ich-dch-stay-inside-margins#insert` ✅, `dec-vt420/margins/ich-dch-stay-inside-margins#delete` ✅, `dec-vt420/margins/ich-dch-stay-inside-margins#outside-ignored` ✅, `dec-vt420/margins/ich-dch-stay-inside-margins#demo` ✅</sub>

<a id="dec-vt420-margins-il-dl-stay-inside-margins"></a>

## ✅ Inserting and deleting lines stays inside the side margins

When a program inserts or deletes a line, the lines below move down or up; with side margins set, only the part of each line between the margins moves and the text to the left and right stays put. This lets a program add or remove a line in one pane of a split screen without disturbing the pane next to it.

**What you should see:** Five rows of letters, a to e from top to bottom, run across the screen, with a frame around their middle part. A line was inserted at the second row inside the frame: inside the frame the rows now read a, a blank row, b, c, d (e was pushed out at the bottom), while outside the frame they still read a to e. If whole lines moved, the side parts moved down as well.

![Inserting and deleting lines stays inside the side margins on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/margins/il-dl-stay-inside-margins--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Inserting and deleting lines stays inside the side margins                      |
|                                                                                |
|The four margins were set just inside the frame, and one line was inserted      |
|at the second row inside it: only the letters inside the frame move down.       |
|                            +---------------------+                             |
|         aaaaaaaaaaaaaaaaaaa|aaaaaaaaaaaaaaaaaaaaa|aaaaaaaaaaaaaaaaaaa          |
|         bbbbbbbbbbbbbbbbbbb|                     |bbbbbbbbbbbbbbbbbbb          |
|         ccccccccccccccccccc|bbbbbbbbbbbbbbbbbbbbb|ccccccccccccccccccc          |
|         ddddddddddddddddddd|ccccccccccccccccccccc|ddddddddddddddddddd          |
|         eeeeeeeeeeeeeeeeeee|ddddddddddddddddddddd|eeeeeeeeeeeeeeeeeee          |
|                            +---------------------+                             |
|                                                                                |
|Outside the frame the rows must still read a, b, c, d, e from the top;          |
|inside they read a, a blank row, b, c, d.                                       |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/margins/il-dl-stay-inside-margins/README.md)

<sub>`dec-vt420/margins/il-dl-stay-inside-margins` · status verified-provisional · tests `dec-vt420/margins/il-dl-stay-inside-margins#insert` ✅, `dec-vt420/margins/il-dl-stay-inside-margins#delete` ✅, `dec-vt420/margins/il-dl-stay-inside-margins#outside-ignored` ✅, `dec-vt420/margins/il-dl-stay-inside-margins#demo` ✅</sub>

<a id="dec-vt420-pages-np-moves-to-home-of-next-page"></a>

## ❔ Turning to the next page of the terminal's memory

A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows a page with just the line "Page 2: the terminal turned to a new, empty page." at the top. The explanation written on page 1 is no longer on the screen. If the terminal has no pages, that line is written over the top of the explanation instead, which stays visible.

![Turning to the next page of the terminal's memory on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/pages/np-moves-to-home-of-next-page--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Turning to the next page of the terminal's memory                               |
|                                                                                |
|This explanation is on page 1. The terminal was then asked to turn to the       |
|next page and write one line at its top. If you can read this, the page         |
|did not turn and that line was written over the title above.                    |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                             Page 2: the terminal turned to a new, empty page.  |
|                                                                                |
|                                                                                |
|                                                                                |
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

It depends on [“Asking where the cursor is, including the page”](#dec-vt420-reports-decxcpr-reports-page), which came out unsupported on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/pages/np-moves-to-home-of-next-page/README.md)

<sub>`dec-vt420/pages/np-moves-to-home-of-next-page` · status draft · tests `dec-vt420/pages/np-moves-to-home-of-next-page#home-of-next-page` ❔, `dec-vt420/pages/np-moves-to-home-of-next-page#demo` ❔</sub>

<a id="dec-vt420-pages-pp-moves-to-home-of-preceding-page"></a>

## ❔ Turning back to the previous page of the terminal's memory

A VT420 keeps several pages of text in its memory. After turning forward, a program can turn back to the previous page, finding its text as it left it, with the cursor in the top-left corner. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows page 1 again: the title and the explanation written there, with the line "Back on page 1" on row 10. Page 2 was used in between and its text, "This is page 2", is not on the screen. If the terminal has no pages, both texts are mixed on one screen.

![Turning back to the previous page of the terminal's memory on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/pages/pp-moves-to-home-of-preceding-page--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|This is page 2                                                                  |
|                                                                                |
|                                                                                |
|Back on page 1                                                                  |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

It depends on [“Asking where the cursor is, including the page”](#dec-vt420-reports-decxcpr-reports-page), which came out unsupported on this terminal, so its own checks could not be trusted and were not scored.

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/pages/pp-moves-to-home-of-preceding-page/README.md)

<sub>`dec-vt420/pages/pp-moves-to-home-of-preceding-page` · status draft · tests `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page` ❔, `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo` ❔</sub>

<a id="dec-vt420-rectangles-deccra-copies-rectangle"></a>

## ❌ Copying a block of text to another place

A program can ask the terminal to copy a rectangular block of the screen to another spot, without sending the text again. Full-screen programs use it to move or duplicate panels and boxes quickly, especially over slow connections.

**What you should see:** Two identical small boxes, each a frame of + - and | around the letters ABCDE: the one on the left was drawn, the one on the right was copied from it onto a patch of dots. No dots may remain on the right. If the copy did not happen, the right side still shows three rows of dots; if it landed in the wrong place, the dots show around a misplaced box.

![Copying a block of text to another place on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/rectangles/deccra-copies-rectangle--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Copying a block of text to another place                                        |
|                                                                                |
|The box on the left was drawn; then the terminal was asked to copy it, as       |
|a block, onto the dots on the right.                                            |
|                                                                                |
|         +-----+                                 .......                        |
|         |ABCDE|                                 .......                        |
|         +-----+                                 .......                        |
|                                                                                |
|                                                                                |
|Both boxes should look the same, and no dots should be left on the right.       |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *copy*: expected row 10 to read “                             abcde”; row 10 was blank; expected row 11 to read “                             fghij”; row 11 was blank
- Test *demo*: expected row 6 to read “         +-----+                                 +-----+”; row 6 read “         +-----+                                 .......”; expected row 7 to read “         |ABCDE|                                 |ABCDE|”; row 7 read “         |ABCDE|                                 .......”; expected row 8 to read “         +-----+                                 +-----+”; row 8 read “         +-----+                                 .......”

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/rectangles/deccra-copies-rectangle/README.md)

<sub>`dec-vt420/rectangles/deccra-copies-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/deccra-copies-rectangle#copy` ❌, `dec-vt420/rectangles/deccra-copies-rectangle#demo` ❌</sub>

<a id="dec-vt420-rectangles-decfra-fills-rectangle"></a>

## ❌ Filling a block of the screen with one character

A program can ask the terminal to fill a rectangular block of the screen with one repeated character, such as a shading pattern or the background of a window, by sending a single short request instead of every character.

**What you should see:** A frame of + - and | characters is filled solid with # signs, from edge to edge and top to bottom. Before the fill, the inside of the frame held rows of dots; any dot still visible, or # signs outside the frame, means the fill missed its rectangle.

![Filling a block of the screen with one character on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/rectangles/decfra-fills-rectangle--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Filling a block of the screen with one character                                |
|                                                                                |
|The inside of the frame held dots; then the terminal was asked to fill          |
|exactly that block with # signs.                                                |
|                                                                                |
|                            +---------------------+                             |
|                            |.....................|                             |
|                            |.....................|                             |
|                            |.....................|                             |
|                            +---------------------+                             |
|                                                                                |
|The frame should be solid # inside, with no dots left and no # outside.         |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *fill*: expected row 5 to read “         \*\*\*\*\*”; row 5 was blank; expected row 6 to read “012345678\*\*\*\*\*EFGHIJ”; row 6 read “0123456789ABCDEFGHIJ”; expected row 7 to read “         \*\*\*\*\*”; row 7 was blank
- Test *demo*: expected row 7 to read “                            |#####################|”; row 7 read “                            |.....................|”; expected row 9 to read “                            |#####################|”; row 9 read “                            |.....................|”

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/rectangles/decfra-fills-rectangle/README.md)

<sub>`dec-vt420/rectangles/decfra-fills-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/decfra-fills-rectangle#fill` ❌, `dec-vt420/rectangles/decfra-fills-rectangle#demo` ❌</sub>

<a id="dec-vt420-rectangles-decera-erases-rectangle"></a>

## ❌ Erasing a block of the screen

A program can blank out a rectangular block of the screen, such as the inside of a window, in one request, leaving everything around it as it was. Ordinary erase requests can only clear whole lines or parts of lines.

**What you should see:** A hollow frame of # signs: a solid block of # signs, 41 columns wide and 5 rows high, was drawn and its middle then erased, so a border of # signs ten columns thick at the sides and one row deep at the top and bottom surrounds a blank middle. If the erase did not happen, the block is still solid; if it hit the wrong place, the blank part is off centre or the border is broken.

![Erasing a block of the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/rectangles/decera-erases-rectangle--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Erasing a block of the screen                                                   |
|                                                                                |
|A solid block of # signs was drawn, then the terminal was asked to erase        |
|its middle, leaving a border of # all round.                                    |
|                                                                                |
|                   #########################################                    |
|                   #########################################                    |
|                   #########################################                    |
|                   #########################################                    |
|                   #########################################                    |
|                                                                                |
|The block should now be a hollow frame with a blank middle.                     |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *erase*: expected row 5 to read “012345678     EFGHIJ”; row 5 read “0123456789ABCDEFGHIJ”; expected row 6 to read “012345678     EFGHIJ”; row 6 read “0123456789ABCDEFGHIJ”
- Test *demo*: expected row 8 to read “                   ##########                     ##########”; row 8 read “                   #########################################”

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/rectangles/decera-erases-rectangle/README.md)

<sub>`dec-vt420/rectangles/decera-erases-rectangle` · status verified-provisional · tests `dec-vt420/rectangles/decera-erases-rectangle#erase` ❌, `dec-vt420/rectangles/decera-erases-rectangle#demo` ❌</sub>

<a id="dec-vt420-rectangles-decsera-skips-protected-cells"></a>

## ❌ Erasing a block but keeping protected text

Text can be marked as protected when it is written. A selective block erase then clears a rectangle of the screen but leaves protected text in place, which is how forms keep their labels while the answers typed into them are cleared.

**What you should see:** Row 8 shows only the words THESE WORDS WERE PROTECTED; the rows of x's on rows 8 and 10 have been erased. The words were written as protected text between unprotected x's, and the whole area was then selectively erased. If the protected words are gone too, protection was ignored; if x's remain, the erase did not happen.

![Erasing a block but keeping protected text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/rectangles/decsera-skips-protected-cells--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Erasing a block but keeping protected text                                      |
|                                                                                |
|Row 8 had protected words between unprotected x's, and row 10 a line of         |
|x's. Then rows 8 to 10 were selectively erased, all the way across.             |
|                                                                                |
|                                                                                |
|                                                                                |
|         xxxxxxxxxx THESE WORDS WERE PROTECTED xxxxxxxxxx                       |
|                                                                                |
|         xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx                       |
|                                                                                |
|                                                                                |
|Only the protected words should be left; every x should be gone.                |
|                                                                                |
|                                                                                |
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

- Test *selective*: expected the cell at row 5, column 10 to hold an empty cell; the cell at row 5, column 10 held “A”; expected the cell at row 5, column 11 to hold an empty cell; the cell at row 5, column 11 held “A”; expected the cell at row 5, column 12 to hold an empty cell; the cell at row 5, column 12 held “A”; expected the cell at row 5, column 13 to hold an empty cell; the cell at row 5, column 13 held “A”; expected the cell at row 5, column 14 to hold an empty cell; the cell at row 5, column 14 held “A”; expected the cell at row 5, column 20 to hold an empty cell; the cell at row 5, column 20 held “A”; expected the cell at row 5, column 21 to hold an empty cell; the cell at row 5, column 21 held “A”; expected the cell at row 5, column 22 to hold an empty cell; the cell at row 5, column 22 held “A”; expected the cell at row 5, column 23 to hold an empty cell; the cell at row 5, column 23 held “A”; expected the cell at row 5, column 24 to hold an empty cell; the cell at row 5, column 24 held “A”
- Test *demo*: expected the cell at row 8, column 10 to hold an empty cell; the cell at row 8, column 10 held “x”; expected the cell at row 8, column 48 to hold an empty cell; the cell at row 8, column 48 held “x”; expected the cell at row 10, column 10 to hold an empty cell; the cell at row 10, column 10 held “x”; expected the cell at row 10, column 57 to hold an empty cell; the cell at row 10, column 57 held “x”

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/rectangles/decsera-skips-protected-cells/README.md)

<sub>`dec-vt420/rectangles/decsera-skips-protected-cells` · status verified-provisional · tests `dec-vt420/rectangles/decsera-skips-protected-cells#selective` ❌, `dec-vt420/rectangles/decsera-skips-protected-cells#demo` ❌</sub>

<a id="dec-vt420-rectangles-deccara-changes-attributes"></a>

## ❔ Highlighting a block of text that is already on the screen

A program can make text that is already on the screen bold, underlined, blinking or reversed, or turn those effects off, over a rectangular block, without sending the text again. Menus and forms use it to highlight the current choice.

**What you should see:** Row 8 has THESE ARE REVERSED in reversed colours, with the words around it plain; the sentence was written plain and only the middle words were then highlighted. Row 14 was written blinking, then blinking was cleared only from STEADY: BLINKING flashes on and off while STEADY stays visible. Neither change rewrote the words.

no route: needs one of :checksum; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Highlighting a block of text that is already on the screen on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/rectangles/deccara-changes-attributes--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Highlighting a block of text that is already on the screen                      |
|                                                                                |
|The sentence on row 8 was written plain. Then the terminal was asked to         |
|reverse the colours of the block holding the three middle words.                |
|                                                                                |
|                                                                                |
|                                                                                |
|         These words stay plain, THESE ARE REVERSED, these stay plain.          |
|                                                                                |
|                                                                                |
|Only THESE ARE REVERSED should be highlighted.                                  |
|                                                                                |
|                                                                                |
|BLINKING STEADY                                                                 |
|                                                                                |
|                                                                                |
|Both words blinked; the block operation made only STEADY stop blinking.         |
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

- Test *set-clear-blink*: this could not be checked: no route: needs one of :checksum
- Test *bold*: this could not be checked: no route: needs one of :checksum
- Test *clear-then-reverse*: this could not be checked: no route: needs one of :checksum
- Test *demo*: this could not be checked: no route: needs one of :checksum; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable. |

[Compare with the original](../../library/dec-vt420/rectangles/deccara-changes-attributes/README.md)

<sub>`dec-vt420/rectangles/deccara-changes-attributes` · status verified-provisional · tests `dec-vt420/rectangles/deccara-changes-attributes#set-clear-blink` ❔, `dec-vt420/rectangles/deccara-changes-attributes#bold` ❔, `dec-vt420/rectangles/deccara-changes-attributes#clear-then-reverse` ❔, `dec-vt420/rectangles/deccara-changes-attributes#demo` ❔</sub>

<a id="dec-vt420-rectangles-decrara-reverses-attributes"></a>

## ❔ Flipping highlighting on and off over a block of text

A program can flip an effect such as bold or reverse video over a block of the screen: text that had the effect loses it and text that lacked it gains it. It is a quick way to show a selection, and to undo the same flip later.

**What you should see:** Rows 8 and 10 contain the same sentence, but row 10 has the reverse effect flipped: the outer words are highlighted and REVERSED WORDS is plain. On row 15, STEADY stays visible and BLINKING flashes on and off: blinking was first selected only for STEADY, then flipped over both words, turning it off on the first and on on the second.

no route: needs one of :checksum; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Flipping highlighting on and off over a block of text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/rectangles/decrara-reverses-attributes--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Flipping highlighting on and off over a block of text                           |
|                                                                                |
|Rows 8 and 10 were written the same way. Then the reverse effect was            |
|flipped over the whole sentence on row 10 only.                                 |
|                                                                                |
|                                                                                |
|                                                                                |
|         plain words, REVERSED WORDS, plain words                               |
|                                                                                |
|         plain words, REVERSED WORDS, plain words                               |
|                                                                                |
|                                                                                |
|Row 10 should be the opposite of row 8: highlighted where row 8 is plain.       |
|                                                                                |
|STEADY BLINKING                                                                 |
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

- Test *toggle-blink*: this could not be checked: no route: needs one of :checksum
- Test *toggle-bold*: this could not be checked: no route: needs one of :checksum
- Test *demo*: this could not be checked: no route: needs one of :checksum; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable. |

[Compare with the original](../../library/dec-vt420/rectangles/decrara-reverses-attributes/README.md)

<sub>`dec-vt420/rectangles/decrara-reverses-attributes` · status verified-provisional · tests `dec-vt420/rectangles/decrara-reverses-attributes#toggle-blink` ❔, `dec-vt420/rectangles/decrara-reverses-attributes#toggle-bold` ❔, `dec-vt420/rectangles/decrara-reverses-attributes#demo` ❔</sub>

<a id="dec-vt420-rectangles-decsace-selects-rectangle-or-stream"></a>

## ❔ Highlighting a rectangle or a run of text

When a program highlights a block of text that is already on the screen, it can choose between an exact rectangle, as for a table column, and a run of text from one position to another that wraps from line to line, as for a selected passage of prose.

**What you should see:** Two blocks of three rows of letters, the left one higher up than the right one. In the left block a rectangle in the middle, the same width on all three rows, is in reverse video. In the right block the reverse video starts in the middle of the first row, covers the whole second row, and stops in the middle of the third row, like a selected passage. If both blocks show a rectangle, or both a passage, the choice was ignored.

![Highlighting a rectangle or a run of text on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/rectangles/decsace-selects-rectangle-or-stream--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Highlighting a rectangle or a run of text                                       |
|                                                                                |
|The same highlight request, from the 6th letter of the top row to the           |
|15th of the bottom row, went to each block: left as a rectangle, right          |
|as a run of text.                                                               |
|                                                                                |
|    abcdefghijklmnopqrst                                                        |
|    abcdefghijklmnopqrst                                                        |
|    abcdefghijklmnopqrst                                                        |
|                                                                                |
|                                            abcdefghijklmnopqrst                |
|                                            abcdefghijklmnopqrst                |
|                                            abcdefghijklmnopqrst                |
|                                                                                |
|Left: a reversed rectangle. Right: reversed from mid top row to mid bottom.     |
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

- Test *rectangle*: this could not be checked: no route: needs one of :checksum
- Test *stream*: this could not be checked: no route: needs one of :checksum
- Test *demo*: this could not be checked: no route: needs one of :checksum

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/rectangles/decsace-selects-rectangle-or-stream/README.md)

<sub>`dec-vt420/rectangles/decsace-selects-rectangle-or-stream` · status verified-provisional · tests `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#rectangle` ❔, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#stream` ❔, `dec-vt420/rectangles/decsace-selects-rectangle-or-stream#demo` ❔</sub>

<a id="dec-vt420-reports-decrqde-reports-displayed-extent"></a>

## 🚫 Asking how much of the page is on view

A program can ask the terminal how many lines and columns of the current page are on the screen, which part of the page is showing, and which page it is. Programs use the answer to find out the size of the window they are drawing in.

**What you should see:** The terminal was asked how much of the page it shows. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ 2 4 ; 8 0 ; 1 ; 1 ; 1 " w: 24 lines and 80 columns, starting at column 1, line 1, of page 1. "(no answer)" means the terminal does not support the request; other numbers mean it reported the wrong size or position.

![Asking how much of the page is on view on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/reports/decrqde-reports-displayed-extent--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Asking how much of the page is on view                                          |
|                                                                                |
|The terminal was asked how many lines and columns of the page it shows,         |
|from which column and line, and of which page.                                  |
|                                                                                |
|                                                                                |
|Correct answer:      ESC [ 2 4 ; 8 0 ; 1 ; 1 ; 1 " w                            |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *extent*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/reports/decrqde-reports-displayed-extent/README.md)

<sub>`dec-vt420/reports/decrqde-reports-displayed-extent` · status verified-provisional · tests `dec-vt420/reports/decrqde-reports-displayed-extent#extent` 🚫, `dec-vt420/reports/decrqde-reports-displayed-extent#demo` 🚫</sub>

<a id="dec-vt420-reports-decxcpr-reports-page"></a>

## 🚫 Asking where the cursor is, including the page

Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory.

**What you should see:** The cursor was placed on row 5, column 10, and the terminal was asked for its extended position report. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ ? 5 ; 1 0 ; 1 R: row 5, column 10, page 1. A reply without the page number, or without the question mark, means the terminal sends a different form of the report.

![Asking where the cursor is, including the page on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/reports/decxcpr-reports-page--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Asking where the cursor is, including the page                                  |
|                                                                                |
|                                                                                |
|                                                                                |
|row 5 ->                                                                        |
|                                                                                |
|                                                                                |
|The cursor was put on row 5, column 10, and the terminal was asked for its      |
|extended position report, which also gives the page.                            |
|                                                                                |
|Correct answer:      ESC [ ? 5 ; 1 0 ; 1 R                                      |
|Terminal answered:   (no answer)                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

- Test *position-and-page*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/reports/decxcpr-reports-page/README.md)

<sub>`dec-vt420/reports/decxcpr-reports-page` · status verified-provisional · tests `dec-vt420/reports/decxcpr-reports-page#position-and-page` 🚫, `dec-vt420/reports/decxcpr-reports-page#demo` 🚫</sub>

<a id="dec-vt420-reports-da3-reports-unit-id"></a>

## ✅ Asking for the terminal's unit number

Each VT420 carries a factory-set identification number, and a program can ask for it to tell terminals on a system apart. The answer is a short message holding eight hexadecimal digits.

**What you should see:** The terminal was asked for its unit number. The line "Terminal answered:" shows ESC P ! | followed by eight hexadecimal digits (0 to 9 and A to F) and ESC \\, like the example in the line "Correct answer:" above it; the digits themselves differ from terminal to terminal (xterm reports zeros). "(no answer)" means the terminal does not support the request.

![Asking for the terminal's unit number on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/reports/da3-reports-unit-id--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Asking for the terminal's unit number                                           |
|                                                                                |
|The terminal was asked for its unit number: eight hexadecimal digits            |
|that differ from one terminal to the next.                                      |
|                                                                                |
|                                                                                |
|Correct answer:      ESC P ! | 0 0 0 0 0 0 0 0 ESC \ (any digits)               |
|Terminal answered:   ESC P ! | 0 0 0 0 0 0 0 0 ESC \                            |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
|                                                                                |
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

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

The conformance pass covers byte/grid assertions, not visual semantics.

[Compare with the original](../../library/dec-vt420/reports/da3-reports-unit-id/README.md)

<sub>`dec-vt420/reports/da3-reports-unit-id` · status verified-provisional · tests `dec-vt420/reports/da3-reports-unit-id#unit-id` ✅, `dec-vt420/reports/da3-reports-unit-id#explicit-zero` ✅, `dec-vt420/reports/da3-reports-unit-id#demo` ✅</sub>

<a id="dec-vt420-scroll-decfi-scrolls-left-at-right-margin"></a>

## ❌ Stepping right, or scrolling sideways at the right margin

This request moves the cursor one column to the right; when the cursor is already at the right margin, the text inside the margins slides one column to the left instead, so a program can scroll a wide document sideways through a window.

**What you should see:** Three rows of a frame, with arrows outside the bars on both sides. Inside the frame the text slid three columns to the left: it starts with 3 instead of 0, and three blank columns stand before the right bar. The arrows and bars did not move. If the text inside is still 0123456789ABCDEFGHIJK, the sideways scroll did not happen; if the arrows moved, it ignored the margins.

![Stepping right, or scrolling sideways at the right margin on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/scroll/decfi-scrolls-left-at-right-margin--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Stepping right, or scrolling sideways at the right margin                       |
|                                                                                |
|The margins were set just inside the frame and the cursor put on its right      |
|margin; then it was asked three times to step right.                            |
|                                                                                |
|                            +---------------------+                             |
|          <<<<<<<<<<<<<<<<<<|0123456789ABCDEFGHIJK|>>>>>>>>>>>>>>>>>>           |
|          <<<<<<<<<<<<<<<<<<|0123456789ABCDEFGHIJK|>>>>>>>>>>>>>>>>>>           |
|          <<<<<<<<<<<<<<<<<<|0123456789ABCDEFGHIJK|>>>>>>>>>>>>>>>>>>           |
|                            +---------------------+                             |
|                                                                                |
|Inside the frame the text should start at 3, with a blank gap before the        |
|right bar. The arrows and bars outside must not move.                           |
|                                                                                |
|                                                                                |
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

- Test *moves-right*: expected the terminal to report the cursor at row 5, column 11; it reported row 5, column 10
- Test *scrolls-at-right-margin*: expected row 5 to read “ABCDEFGHIKLMNOPQRST UVWXYZ”; row 5 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 6 to read “ABCDEFGHIKLMNOPQRST UVWXYZ”; row 6 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”
- Test *demo*: expected row 7 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|3456789ABCDEFGHIJK   |&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 7 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; expected row 9 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|3456789ABCDEFGHIJK   |&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 9 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/scroll/decfi-scrolls-left-at-right-margin/README.md)

<sub>`dec-vt420/scroll/decfi-scrolls-left-at-right-margin` · status verified-provisional · tests `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#moves-right` ❌, `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#scrolls-at-right-margin` ❌, `dec-vt420/scroll/decfi-scrolls-left-at-right-margin#demo` ❌</sub>

<a id="dec-vt420-scroll-decbi-scrolls-right-at-left-margin"></a>

## ❌ Stepping left, or scrolling sideways at the left margin

This request moves the cursor one column to the left; when the cursor is already at the left margin, the text inside the margins slides one column to the right instead, so a program can scroll a wide document sideways back through a window.

**What you should see:** Three rows of a frame, with arrows outside the bars on both sides. Inside the frame the text slid three columns to the right: three blank columns stand after the left bar, then 0123456789ABCDEFGH; the last three characters, I, J and K, were pushed out at the right bar. The arrows and bars did not move. If the text inside still starts with 0 right after the left bar, the sideways scroll did not happen.

![Stepping left, or scrolling sideways at the left margin on libghostty-vt, Ghostty's terminal library (no window) (test demo)](dec-vt420.lisp.evidence/dec-vt420/scroll/decbi-scrolls-right-at-left-margin--demo.svg)

*Drawn by ttest from the terminal's screen contents (there is no window), not a screenshot.*

<details><summary>The screen as text (test demo)</summary>

```
24 rows x 80 columns; cursor at row 22, column 1
+--------------------------------------------------------------------------------+
|Stepping left, or scrolling sideways at the left margin                         |
|                                                                                |
|The margins were set just inside the frame and the cursor put on its left       |
|margin; then it was asked three times to step left.                             |
|                                                                                |
|                            +---------------------+                             |
|          <<<<<<<<<<<<<<<<<<|0123456789ABCDEFGHIJK|>>>>>>>>>>>>>>>>>>           |
|          <<<<<<<<<<<<<<<<<<|0123456789ABCDEFGHIJK|>>>>>>>>>>>>>>>>>>           |
|          <<<<<<<<<<<<<<<<<<|0123456789ABCDEFGHIJK|>>>>>>>>>>>>>>>>>>           |
|                            +---------------------+                             |
|                                                                                |
|Inside the frame there should be a blank gap after the left bar, then the       |
|text from 0 to H. The arrows and bars outside must not move.                    |
|                                                                                |
|                                                                                |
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

- Test *moves-left*: expected the terminal to report the cursor at row 5, column 9; it reported row 5, column 10
- Test *scrolls-at-left-margin*: expected row 5 to read “ABCDEFGHI JKLMNOPQRSUVWXYZ”; row 5 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”; expected row 6 to read “ABCDEFGHI JKLMNOPQRSUVWXYZ”; row 6 read “ABCDEFGHIJKLMNOPQRSTUVWXYZ”
- Test *demo*: expected row 7 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|   0123456789ABCDEFGH|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 7 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; expected row 9 to read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|   0123456789ABCDEFGH|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”; row 9 read “          &lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;&lt;|0123456789ABCDEFGHIJK|&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;&gt;”

Visual regression: visual-unconfirmed. This compares a reviewed baseline, not conformance.

| snapshot | regression | reason |
|---|---|---|
| default | visual-unconfirmed | capture has no reviewed regression comparison |

[Compare with the original](../../library/dec-vt420/scroll/decbi-scrolls-right-at-left-margin/README.md)

<sub>`dec-vt420/scroll/decbi-scrolls-right-at-left-margin` · status verified-provisional · tests `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#moves-left` ❌, `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#scrolls-at-left-margin` ❌, `dec-vt420/scroll/decbi-scrolls-right-at-left-margin#demo` ❌</sub>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is larger and less certain.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 2; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt420 | 92% (69/75) | 98.7% (75/76) | 76 | 69 | 6 | 0 | 0 | 1 | 0 | 0 |
| dec-vt420 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt220 (own) | 100% (11/11) | 100% (11/11) | 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt102 (own) | — (8/8, n<10) | 100% (8/8) | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | 88.2% (30/34) | 97.1% (34/35) | 35 | 30 | 4 | 0 | 0 | 1 | 0 | 0 |
| ecma-48 (own) | 95.2% (20/21) | 100% (21/21) | 21 | 20 | 1 | 0 | 0 | 0 | 0 | 0 |

**Headline set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 90.6% (58/64) | 98.5% (64/65) | 65 | 58 | 6 | 0 | 0 | 1 | 0 | 0 |
| L2 dec-vt220 | 100% (11/11) | 100% (11/11) | 11 | 11 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L4 | 92% (69/75) | 98.7% (75/76) | 76 | 69 | 6 | 0 | 0 | 1 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt420 | 72.8% (126/173) | 79.7% (173/217) | 217 | 126 | 39 | 0 | 8 | 44 | 0 | 0 |
| dec-vt420 (own) | 48% (12/25) | 69.4% (25/36) | 36 | 12 | 11 | 0 | 2 | 11 | 0 | 0 |
| dec-vt320 (own) | — (4/8, n<10) | 42.1% (8/19) | 19 | 4 | 2 | 0 | 2 | 11 | 0 | 0 |
| dec-vt220 (own) | 42.3% (11/26) | 81.3% (26/32) | 32 | 11 | 12 | 0 | 3 | 6 | 0 | 0 |
| dec-vt102 (own) | 90% (9/10) | 66.7% (10/15) | 15 | 9 | 1 | 0 | 0 | 5 | 0 | 0 |
| dec-vt100 (own) | 89.1% (41/46) | 83.6% (46/55) | 55 | 41 | 5 | 0 | 0 | 9 | 0 | 0 |
| ecma-48 (own) | 97.6% (41/42) | 100% (42/42) | 42 | 41 | 1 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (8/8, n<10) | 100% (8/8) | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt52 (own) | — (0/8, n<10) | 80% (8/10) | 10 | 0 | 7 | 0 | 1 | 2 | 0 | 0 |

**Provisional set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 85.3% (93/109) | 87.2% (109/125) | 125 | 93 | 15 | 0 | 1 | 16 | 0 | 0 |
| L2 dec-vt220 | 48.3% (14/29) | 82.9% (29/35) | 35 | 14 | 12 | 0 | 3 | 6 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — (4/8, n<10) | 40% (8/20) | 20 | 4 | 2 | 0 | 2 | 12 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | 55.6% (15/27) | 73.0% (27/37) | 37 | 15 | 10 | 0 | 2 | 10 | 0 | 0 |
| cumulative L1–L4 | 72.8% (126/173) | 79.7% (173/217) | 217 | 126 | 39 | 0 | 8 | 44 | 0 | 0 |

### Probe

| | |
|---|---|
| run | `2026-11-19T004326Z-c3a7` |
| backend | `ghostty-vt` |
| nixpkgs | `d5cc6833999746cffdfe0598f7bc801a57b887a9` |
| catalog | `2a71e93659d214ab482bdb508ce48159185eabf9` |
| device attributes (DA1) | `?62;22c` |
| secondary device attributes (DA2) | `>1;0;0c` |
| version (XTVERSION) | `libghostty` |
| screen size | 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is |
| DEC level claimed on the wire | Level 2 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

**How ttest looked at the terminal**

- ttest reads the screen contents straight from the terminal library, so screen-content checks need no report from the terminal.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
