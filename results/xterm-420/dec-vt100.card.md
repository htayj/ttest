# How xterm acting as a VT420 did against DEC VT100 (strict; AVO optional)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT420 (decTerminalID 420), in an 80×24 window. It stands in for a real VT420, and it is also the reference for xterm's own features and for reading the screen back with checksums.

The newest results recorded outcomes for 111 behaviours: 100 pass, 5 fail, 1 unsupported, 4 unobservable, 1 not-applicable.

<sub>Verification of the rules themselves: 96 awaiting re-verification; 15 draft.</sub>

<sub>ttest scorecard · terminal `xterm-420` 412 · standard `dec-vt100`</sub>

Scope: declared claim.

This card covers 110 of the 111 behaviours in [DEC VT100 (strict; AVO optional)](../../library/README.md#dec-vt100). The other one has not been run on xterm acting as a VT420 for this card. The card has 111 recorded outcomes in all, including 1 for behaviours outside this standard.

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
| ✅ pass (animation not verified) | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again. |
| ✅ pass | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back. |
| ✅ pass (animation not verified) | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. |
| ✅ pass | [Switching one text style off](#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | A program can switch off just one style, such as underline, while keeping the others, such as bold. |
| ✅ pass | [Setting a tab stop](#ecma-48-tabs-hts-sets-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. |
| ✅ pass | [Removing one tab stop](#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. |
| ✅ pass | [Removing one tab stop with the short form](#ecma-48-tabs-tbc-no-parameter-means-zero) | When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. |
| ✅ pass | [Removing all tab stops](#ecma-48-tabs-tbc-three-clears-all-stops) | A program can remove every tab stop at once, so it can then set exactly the stops it wants. |
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. |
| ✅ pass | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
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
| ❌ fail | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. |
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
| ✅ pass (animation not verified) | [Saving and restoring the text style](#dec-vt100-cursor-decsc-saves-graphic-rendition) | Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. |
| ✅ pass | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |
| ✅ pass | [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode) | When origin mode is on, cursor jumps count from the top of the scrolling region. |
| ✅ pass | [Erasing part of the screen leaves the cursor where it is](#dec-vt100-erase-ed-leaves-cursor-in-place) | A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. |
| ✅ pass | [Clearing the whole screen does not move the cursor](#dec-vt100-erase-ed-two-leaves-cursor-in-place) | Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. |
| ✅ pass | [Erasing part of a line leaves the cursor where it is](#dec-vt100-erase-el-leaves-cursor-in-place) | A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. |
| ✅ pass | [Arrow keys switch their reports](#dec-vt100-keyboard-decckm-selects-cursor-encoding) | The four arrow keys send cursor movements in normal mode and application reports in application mode. |
| ❌ fail | [The keypad can send application reports](#dec-vt100-keyboard-deckpam-selects-application-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. |
| ❌ fail | [The keypad returns to numbers](#dec-vt100-keyboard-deckpnm-restores-numeric-keypad) | The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. |
| ❌ fail | [Double-width lines hold half as many characters](#dec-vt100-lines-decdwl-halves-line-width) | A DEC terminal can show a whole line in characters twice as wide, for headings. |
| ❌ fail | [Double-height lines hold half as many characters](#dec-vt100-lines-decdhl-halves-line-width) | A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. |
| ❔ unobservable | [Clearing the screen makes wide lines normal again](#dec-vt100-lines-erase-restores-single-width) | When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. |
| ✅ pass | [Switching between 80 and 132 columns](#dec-vt100-modes-deccolm-selects-column-count) | A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. |
| ✅ pass | [Switching the line width clears the screen](#dec-vt100-modes-deccolm-clears-screen-and-homes) | Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. |
| ✅ pass | [New-line mode also applies to vertical tab and form feed](#dec-vt100-modes-lnm-applies-to-vt-and-ff) | On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. |
| ❔ unobservable | [Switching the whole screen to dark-on-light](#dec-vt100-modes-decscnm-is-a-mode) | A DEC terminal can turn its whole screen to dark letters on a light background and back. |
| ✅ pass | [Switching to the older VT52 command set](#dec-vt100-modes-decanm-reset-enters-vt52-mode) | A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. |
| ❔ unobservable | [Reversing the screen colours](#dec-vt100-rendering-decscnm-reverses-screen) | Screen reversal exchanges the foreground and background for the whole page. |
| ✅ pass · *scaled glyph class* | [A line of wider letters](#dec-vt100-rendering-decdwl-doubles-glyph-width) | The same ABCDEFGH text is drawn on two rows. |
| ✅ pass · *scaled glyph class* | [Two rows make one tall line](#dec-vt100-rendering-decdhl-draws-two-halves) | A top half and bottom half of the same letters are written on adjacent rows. |
| ✅ pass · *scaled glyph class* | [A wide line drawn at normal width again](#dec-vt100-rendering-decswl-draws-single-width-again) | Row 5 is first made double width and BIG is written on it. |
| ✅ pass · *scaled glyph class* | [An erased wide line drawn at normal width again](#dec-vt100-rendering-erase-draws-single-width-again) | Row 5 is first made double width and WIDE is written on it. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ➖ not-applicable | [Identifying as a VT100](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. |
| 🚫 unsupported | [Asking the terminal for its line settings](#dec-vt100-reports-decreqtparm-reply-shape) | A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. |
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
| ✅ pass (animation not verified) | [Text styles add up](#dec-vt100-sgr-sgr-attributes-combine) | With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. |
| ✅ pass | [A text style stays on when the cursor moves](#dec-vt100-sgr-sgr-persists-across-cursor-moves) | Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. |
| ❔ unobservable | [Erasing leaves plain blanks, whatever the style](#dec-vt100-sgr-erase-leaves-cells-unattributed) | When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. |
| ✅ pass | [A tab past the last tab stop stops at the right edge](#dec-vt100-tabs-ht-stops-at-last-column) | A tab moves the cursor to the next tab stop. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Moving the cursor away cancels a waiting wrap](#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) | After a character lands in the last column, the terminal waits to wrap until the next character arrives. |
| ✅ pass | [Changing the text style keeps a waiting wrap](#dec-vt100-wrap-pending-wrap-survives-sgr) | Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. |
| ✅ pass | [With wrapping off, the last column is overwritten](#dec-vt100-wrap-decawm-reset-overwrites-last-column) | With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. |

<a id="ecma-48-controls-bs-moves-back-one-position"></a>

## ✅ Moving back one character

In this left-to-right example, a backspace moves the cursor left without printing a character. A program can then replace the character it has just written.

**What you should see:** A covers the dot at row 8, column 19. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 19. If the move fails, the dot remains and A lands elsewhere.

![Moving back one character on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/191/captures/ecma-48-controls-bs-moves-back-one-position--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/bs-moves-back-one-position/README.md)

<sub>`ecma-48/controls/bs-moves-back-one-position` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/controls/bs-moves-back-one-position#interior` ✅, `ecma-48/controls/bs-moves-back-one-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-cr-moves-to-line-home"></a>

## ✅ Returning to the start of a line

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**What you should see:** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

![Returning to the start of a line on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/193/captures/ecma-48-controls-cr-moves-to-line-home--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/cr-moves-to-line-home/README.md)

<sub>`ecma-48/controls/cr-moves-to-line-home` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/controls/cr-moves-to-line-home#interior` ✅, `ecma-48/controls/cr-moves-to-line-home#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-lf-moves-to-following-line"></a>

## ✅ Moving down without returning left

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**What you should see:** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

![Moving down without returning left on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/195/captures/ecma-48-controls-lf-moves-to-following-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/lf-moves-to-following-line/README.md)

<sub>`ecma-48/controls/lf-moves-to-following-line` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/controls/lf-moves-to-following-line#interior` ✅, `ecma-48/controls/lf-moves-to-following-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-vt-preserves-character-position"></a>

## ✅ Keeping the column during a vertical tab

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a vertical tab on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/197/captures/ecma-48-controls-vt-preserves-character-position--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/vt-preserves-character-position/README.md)

<sub>`ecma-48/controls/vt-preserves-character-position` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/controls/vt-preserves-character-position#column` ✅, `ecma-48/controls/vt-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-ff-preserves-character-position"></a>

## ✅ Keeping the column during a form feed

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a form feed on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/199/captures/ecma-48-controls-ff-preserves-character-position--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/ff-preserves-character-position/README.md)

<sub>`ecma-48/controls/ff-preserves-character-position` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/controls/ff-preserves-character-position#column` ✅, `ecma-48/controls/ff-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/78/captures/ecma-48-cursor-cup--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup-default-parameters"></a>

## ✅ Leaving out the row or column of a cursor jump

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**What you should see:** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Leaving out the row or column of a cursor jump on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/204/captures/ecma-48-cursor-cup-default-parameters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup-default-parameters/README.md)

<sub>`ecma-48/cursor/cup-default-parameters` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cup-default-parameters#no-parameters` ✅, `ecma-48/cursor/cup-default-parameters#empty-line` ✅, `ecma-48/cursor/cup-default-parameters#empty-column` ✅, `ecma-48/cursor/cup-default-parameters#trailing-column-omitted` ✅, `ecma-48/cursor/cup-default-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuu-moves-cursor-up"></a>

## ✅ Moving the cursor up

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**What you should see:** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor up on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/207/captures/ecma-48-cursor-cuu-moves-cursor-up--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuu-moves-cursor-up/README.md)

<sub>`ecma-48/cursor/cuu-moves-cursor-up` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cuu-moves-cursor-up#by-count` ✅, `ecma-48/cursor/cuu-moves-cursor-up#no-parameter` ✅, `ecma-48/cursor/cuu-moves-cursor-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cud-moves-cursor-down"></a>

## ✅ Moving the cursor down

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**What you should see:** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor down on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/210/captures/ecma-48-cursor-cud-moves-cursor-down--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cud-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/cud-moves-cursor-down` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cud-moves-cursor-down#by-count` ✅, `ecma-48/cursor/cud-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/cud-moves-cursor-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuf-moves-cursor-right"></a>

## ✅ Moving the cursor right

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**What you should see:** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/213/captures/ecma-48-cursor-cuf-moves-cursor-right--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuf-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/cuf-moves-cursor-right` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cuf-moves-cursor-right#by-count` ✅, `ecma-48/cursor/cuf-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/cuf-moves-cursor-right#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cub-moves-cursor-left"></a>

## ✅ Moving the cursor left

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**What you should see:** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor left on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/216/captures/ecma-48-cursor-cub-moves-cursor-left--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cub-moves-cursor-left/README.md)

<sub>`ecma-48/cursor/cub-moves-cursor-left` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cub-moves-cursor-left#by-count` ✅, `ecma-48/cursor/cub-moves-cursor-left#no-parameter` ✅, `ecma-48/cursor/cub-moves-cursor-left#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

## ✅ Jumping the cursor to a row and column (second form)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**What you should see:** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Jumping the cursor to a row and column (second form) on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/221/captures/ecma-48-cursor-hvp-moves-cursor-to-line-and-column--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

<sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#positions` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#no-parameters` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#empty-line` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#column-omitted` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

## ✅ Erasing from the cursor to the end of the screen

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Erasing from the cursor to the end of the screen on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/81/captures/ecma-48-erase-ed-zero-erases-to-end-of-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

<sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter`: Readback: printed screen contents
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

## ✅ Erasing from the top of the screen to the cursor

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Erasing from the top of the screen to the cursor on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/83/captures/ecma-48-erase-ed-one-erases-from-start-of-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

<sub>`ecma-48/erase/ed-one-erases-from-start-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before` ✅, `ecma-48/erase/ed-one-erases-from-start-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before`: Readback: printed screen contents
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-two-erases-whole-screen"></a>

## ✅ Clearing the whole screen

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Clearing the whole screen on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/85/captures/ecma-48-erase-ed-two-erases-whole-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-two-erases-whole-screen/README.md)

<sub>`ecma-48/erase/ed-two-erases-whole-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-two-erases-whole-screen#erases-all` ✅, `ecma-48/erase/ed-two-erases-whole-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#erases-all`: Readback: printed screen contents
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-zero-erases-to-end-of-line"></a>

## ✅ Erasing from the cursor to the end of the row

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Erasing from the cursor to the end of the row on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/88/captures/ecma-48-erase-el-zero-erases-to-end-of-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

<sub>`ecma-48/erase/el-zero-erases-to-end-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter`: Readback: printed screen contents
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-one-erases-from-start-of-line"></a>

## ✅ Erasing from the start of the row to the cursor

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Erasing from the start of the row to the cursor on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/90/captures/ecma-48-erase-el-one-erases-from-start-of-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-one-erases-from-start-of-line/README.md)

<sub>`ecma-48/erase/el-one-erases-from-start-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-one-erases-from-start-of-line#erases-before` ✅, `ecma-48/erase/el-one-erases-from-start-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#erases-before`: Readback: printed screen contents
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-two-erases-whole-line"></a>

## ✅ Erasing the whole row

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Erasing the whole row on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/92/captures/ecma-48-erase-el-two-erases-whole-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-two-erases-whole-line/README.md)

<sub>`ecma-48/erase/el-two-erases-whole-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-two-erases-whole-line#erases-line` ✅, `ecma-48/erase/el-two-erases-whole-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `ecma-48/erase/el-two-erases-whole-line#erases-line`: Readback: printed screen contents
- Note from test `ecma-48/erase/el-two-erases-whole-line#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on xterm acting as a VT420 (test demo)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/4/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T022108Z-b60d`, primary cold run of a paired acquisition, recorded 2026-12-03T02:21:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `539a11cc15b3418219e7ef419fff6a7425b5632d`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 02ff86b715bf82c9f0733a90ed42782fb1f1eccb8f27d63d93b26837fde709aa.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-da-request-answered"></a>

## ✅ Asking the terminal what kind of device it is

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**What you should see:** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Asking the terminal what kind of device it is on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/238/captures/ecma-48-reports-da-request-answered--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/da-request-answered/README.md)

<sub>`ecma-48/reports/da-request-answered` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/da-request-answered#no-parameter` ✅, `ecma-48/reports/da-request-answered#zero-parameter` ✅, `ecma-48/reports/da-request-answered#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/240/captures/ecma-48-reports-dsr-five-answered-with-status--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

## ✅ Going to the start of the next row in one step

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**What you should see:** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Going to the start of the next row in one step on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/243/captures/ecma-48-scroll-nel-moves-to-start-of-next-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

<sub>`ecma-48/scroll/nel-moves-to-start-of-next-line` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/scroll/nel-moves-to-start-of-next-line#one-step` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#two-steps` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

## ✅ Stepping the cursor up one row

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**What you should see:** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Stepping the cursor up one row on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/246/captures/ecma-48-scroll-ri-moves-cursor-up-one-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

<sub>`ecma-48/scroll/ri-moves-cursor-up-one-line` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/scroll/ri-moves-cursor-up-one-line#one-step` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#three-steps` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ✅ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/94/captures/ecma-48-sgr-sgr-one-selects-bold--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ✅, `ecma-48/sgr/sgr-one-selects-bold#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ✅ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/96/captures/ecma-48-sgr-sgr-four-selects-underline--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ✅, `ecma-48/sgr/sgr-four-selects-underline#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ✅ (animation not verified) Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Blinking text on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/98/captures/ecma-48-sgr-sgr-five-selects-blink--demo.gif)

*Change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ✅, `ecma-48/sgr/sgr-five-selects-blink#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ✅ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/100/captures/ecma-48-sgr-sgr-seven-selects-negative-image--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ✅, `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ✅ (animation not verified) Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Switching all text styles off at once on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/103/captures/ecma-48-sgr-sgr-zero-cancels-all-renditions--demo.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: Readback: screen checksum (DECRQCRA) read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-cancel-codes-clear-one-rendition"></a>

## ✅ Switching one text style off

A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over.

**What you should see:** Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain.

![Switching one text style off on xterm acting as a VT420 (test demo)](run-2026-11-15T222125Z.lisp.evidence/ecma-48/sgr/sgr-cancel-codes-clear-one-rendition--demo.png)

[Compare with the original](../../library/ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)

<sub>`ecma-48/sgr/sgr-cancel-codes-clear-one-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-15T222125Z-ba4d`, whole run, recorded 2026-11-15T22:21:25Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27`: Readback: setting report (DECRQSS)
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo`: Readback: setting report (DECRQSS)

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/260/captures/ecma-48-tabs-hts-sets-tab-stop--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

## ✅ Removing one tab stop

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/262/captures/ecma-48-tabs-tbc-zero-clears-stop-at-cursor--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

<sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#zero-parameter` ✅, `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-no-parameter-means-zero"></a>

## ✅ Removing one tab stop with the short form

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop with the short form on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/264/captures/ecma-48-tabs-tbc-no-parameter-means-zero--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

<sub>`ecma-48/tabs/tbc-no-parameter-means-zero` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/tabs/tbc-no-parameter-means-zero#no-parameter` ✅, `ecma-48/tabs/tbc-no-parameter-means-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/266/captures/ecma-48-tabs-tbc-three-clears-all-stops--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on xterm acting as a VT420, enlarged (test designate-special-graphics)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/13/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching the main character set on xterm acting as a VT420, enlarged (test designate-ascii-again)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/14/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching the main character set on xterm acting as a VT420 (test demo)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/15/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--demo.png)

Whole-screen captures for test designate-special-graphics: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/13/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/13/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/13/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test designate-ascii-again: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/14/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/14/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/14/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *designate-special-graphics*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.
- Test *designate-ascii-again*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T183829Z-3d41`, primary cold run of a paired acquisition, recorded 2026-11-28T18:38:29Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on xterm acting as a VT420, enlarged (test no-effect-before-so)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/16/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Loading the second character set does not switch to it on xterm acting as a VT420, enlarged (test effect-after-so)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/17/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Loading the second character set does not switch to it on xterm acting as a VT420 (test demo)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/18/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--demo.png)

Whole-screen captures for test no-effect-before-so: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/16/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/16/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/16/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test effect-after-so: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/17/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/17/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/17/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *no-effect-before-so*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.
- Test *effect-after-so*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T183829Z-3d41`, primary cold run of a paired acquisition, recorded 2026-11-28T18:38:29Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on xterm acting as a VT420, enlarged (test so-then-si)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/19/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on xterm acting as a VT420, enlarged (test shift-lasts)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/20/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on xterm acting as a VT420 (test demo)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/21/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--demo.png)

Whole-screen captures for test so-then-si: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/19/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/19/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/19/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test shift-lasts: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/20/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/20/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/20/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *so-then-si*: The cells the test wrote look exactly like this terminal's own ─q, pixel for pixel, and not like its qq or its ──. The ─q was also checked against the pinned font.
- Test *shift-lasts*: The rows the test wrote look exactly like this terminal's own ─── / │, pixel for pixel, and not like its qqq / x. The ─── / │ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T183829Z-3d41`, primary cold run of a paired acquisition, recorded 2026-11-28T18:38:29Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: glyph comparison
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: glyph comparison
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on xterm acting as a VT420, enlarged (test after-several-shifts)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/22/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching sets does not forget what was loaded on xterm acting as a VT420, enlarged (test until-redesignated)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/23/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching sets does not forget what was loaded on xterm acting as a VT420 (test demo)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/24/captures/ecma-35-designation-designation-survives-locking-shifts--demo.png)

Whole-screen captures for test after-several-shifts: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/22/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/22/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/22/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test until-redesignated: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/23/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/23/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/23/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *after-several-shifts*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.
- Test *until-redesignated*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T183829Z-3d41`, primary cold run of a paired acquisition, recorded 2026-11-28T18:38:29Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: Readback: glyph comparison
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: Readback: glyph comparison
- Note from test `ecma-35/designation/designation-survives-locking-shifts#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ✅ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on xterm acting as a VT420, enlarged (test scored)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/10/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G2 until switching back on xterm acting as a VT420 (test demo)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/11/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 until switching back on xterm acting as a VT420, enlarged (test demo)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/11/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/10/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/10/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/10/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/11/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/11/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/11/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ✅, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T022108Z-b60d`, primary cold run of a paired acquisition, recorded 2026-12-03T02:21:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `539a11cc15b3418219e7ef419fff6a7425b5632d`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 02ff86b715bf82c9f0733a90ed42782fb1f1eccb8f27d63d93b26837fde709aa.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ✅ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on xterm acting as a VT420, enlarged (test scored)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/12/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G2 for just one character on xterm acting as a VT420 (test demo)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/13/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 for just one character on xterm acting as a VT420, enlarged (test demo)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/13/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/12/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/12/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/12/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/13/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/13/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/13/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ✅, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T022108Z-b60d`, primary cold run of a paired acquisition, recorded 2026-12-03T02:21:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `539a11cc15b3418219e7ef419fff6a7425b5632d`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 02ff86b715bf82c9f0733a90ed42782fb1f1eccb8f27d63d93b26837fde709aa.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ✅ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on xterm acting as a VT420, enlarged (test scored)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/29/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G3 until switching back on xterm acting as a VT420 (test demo)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/30/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 until switching back on xterm acting as a VT420, enlarged (test demo)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/30/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/29/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/29/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/29/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/30/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/30/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/30/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ✅, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T183829Z-3d41`, primary cold run of a paired acquisition, recorded 2026-11-28T18:38:29Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: Readback: glyph comparison

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ✅ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on xterm acting as a VT420, enlarged (test scored)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/31/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G3 for just one character on xterm acting as a VT420 (test demo)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/32/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 for just one character on xterm acting as a VT420, enlarged (test demo)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/32/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/31/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/31/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/31/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/32/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/32/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/32/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ✅, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T183829Z-3d41`, primary cold run of a paired acquisition, recorded 2026-11-28T18:38:29Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: Readback: glyph comparison
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: Readback: glyph comparison

</details>

<a id="dec-vt52-cursor-cursor-moves-stop-at-edges"></a>

## ✅ VT52 arrow commands move one step and stop at the edge

The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. At the edge of the screen the cursor simply stays put, so a program can push it against an edge without wrapping or scrolling.

**What you should see:** A plus sign marks the middle of a small cross; the letters U, D, R and L cover the dots directly above, below, right and left of it, each written after one VT52 move from the plus sign. The letter E covers the dot in the top-right corner of the screen: it was moved up and right three times each from row 2, column 78, more than there was room for. When the moves do nothing, the letters pile up on the plus sign; when they do not stop at the edge, E is missing from its corner.

![VT52 arrow commands move one step and stop at the edge on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/293/captures/dec-vt52-cursor-cursor-moves-stop-at-edges--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/cursor/cursor-moves-stop-at-edges/README.md)

<sub>`dec-vt52/cursor/cursor-moves-stop-at-edges` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/cursor-moves-stop-at-edges#up` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#down` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#right` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#left` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#top-left-edge` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#bottom-right-edge` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#up`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#down`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#right`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#left`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#top-left-edge`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#bottom-right-edge`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-h-homes-cursor"></a>

## ✅ The VT52 home command

The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. Programs written for it use it before redrawing the screen.

**What you should see:** The letter H covers the dot in the top-left corner: it was written after the VT52 home command, sent with the cursor near the bottom of the screen. When the command is ignored, H appears near the bottom instead and the dot stays visible.

![The VT52 home command on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/295/captures/dec-vt52-cursor-esc-h-homes-cursor--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/cursor/esc-h-homes-cursor/README.md)

<sub>`dec-vt52/cursor/esc-h-homes-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-h-homes-cursor#from-middle` ✅, `dec-vt52/cursor/esc-h-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#from-middle`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ✅ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/299/captures/dec-vt52-cursor-esc-y-addresses-line-and-column--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/cursor/esc-y-addresses-line-and-column/README.md)

<sub>`dec-vt52/cursor/esc-y-addresses-line-and-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-y-addresses-line-and-column#middle` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#middle`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-ignores-out-of-range-values"></a>

## ✅ A VT52 jump past the edge keeps that coordinate

If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. This differs from the ANSI cursor jump, which stops at the edge.

**What you should see:** The letter A covers the dot on row 6, column 30: the cursor was on row 6 when a VT52 jump asked for row 25 (one past the bottom) and column 30, so only the column changed. The letter B covers the dot on row 9, column 31: a jump asked for row 9 and column 81 (one past the right edge), so only the row changed. When the terminal stops at the edge instead, A lands on the bottom row and B in the last column.

![A VT52 jump past the edge keeps that coordinate on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/302/captures/dec-vt52-cursor-esc-y-ignores-out-of-range-values--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md)

<sub>`dec-vt52/cursor/esc-y-ignores-out-of-range-values` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-y-ignores-out-of-range-values#line-out-of-range` ✅, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#column-out-of-range` ✅, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#line-out-of-range`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#column-out-of-range`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-i-moves-cursor-up"></a>

## ✅ The VT52 reverse line feed moves up a row

The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping.

**What you should see:** The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot.

![The VT52 reverse line feed moves up a row on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/304/captures/dec-vt52-cursor-esc-i-moves-cursor-up--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/cursor/esc-i-moves-cursor-up/README.md)

<sub>`dec-vt52/cursor/esc-i-moves-cursor-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-i-moves-cursor-up#one-line` ✅, `dec-vt52/cursor/esc-i-moves-cursor-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#one-line`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-j-erases-to-end-of-screen"></a>

## ✅ The VT52 erase to the end of the screen

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

**What you should see:** Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

![The VT52 erase to the end of the screen on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/106/captures/dec-vt52-erase-esc-j-erases-to-end-of-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md)

<sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen` · status draft · tests `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays` ✅, `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases` ✅, `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases`: Readback: printed screen contents; reprobed after DECSCL: level 4
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo`: Readback: printed screen contents; reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-k-erases-to-end-of-line"></a>

## ✅ The VT52 erase to the end of the line

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

**What you should see:** Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

![The VT52 erase to the end of the line on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/109/captures/dec-vt52-erase-esc-k-erases-to-end-of-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/erase/esc-k-erases-to-end-of-line/README.md)

<sub>`dec-vt52/erase/esc-k-erases-to-end-of-line` · status draft · tests `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays` ✅, `dec-vt52/erase/esc-k-erases-to-end-of-line#erases` ✅, `dec-vt52/erase/esc-k-erases-to-end-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#erases`: Readback: printed screen contents; reprobed after DECSCL: level 4
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#demo`: Readback: printed screen contents; reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-modes-esc-less-than-returns-to-ansi-mode"></a>

## ✅ Leaving VT52 mode

A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. Without it, a program that switched to VT52 commands could never get the normal commands back.

**What you should see:** The letter A covers the dot on row 6, column 11. The terminal was switched to VT52 commands, the cursor placed on row 6, column 10 with a VT52 jump, the terminal switched back with the VT52 "enter ANSI mode" command, and the cursor moved right one column with the normal command before A was written. When the switch back fails, the normal command shows up as stray characters and A is elsewhere.

![Leaving VT52 mode on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/312/captures/dec-vt52-modes-esc-less-than-returns-to-ansi-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md)

<sub>`dec-vt52/modes/esc-less-than-returns-to-ansi-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#ansi-cuf-works` ✅, `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#ansi-cuf-works`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Note from test `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-reports-esc-z-identifies-as-vt52"></a>

## ✅ Identifying VT52 compatibility mode

A program can ask whether a terminal is using the older VT52 commands. A VT100 in that compatibility mode answers with a fixed three-character code. A physical VT52 has a different identifier.

**What you should see:** The terminal was switched to VT52 commands and asked to identify itself. The line "Terminal answered:" shows ESC / Z, matching the correct compatibility-mode answer printed above it. "(no answer)" or a different code does not match the VT100's VT52-mode reply.

![Identifying VT52 compatibility mode on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/314/captures/dec-vt52-reports-esc-z-identifies-as-vt52--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/reports/esc-z-identifies-as-vt52/README.md)

<sub>`dec-vt52/reports/esc-z-identifies-as-vt52` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/reports/esc-z-identifies-as-vt52#answered` ✅, `dec-vt52/reports/esc-z-identifies-as-vt52#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#answered`: reprobed after DECSCL: level 4
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#demo`: reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-scroll-esc-i-at-top-scrolls-down"></a>

## ✅ The VT52 reverse line feed scrolls back at the top

On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. Programs use it to scroll back through text.

**What you should see:** The top row is empty except for an S written there after the scroll, and the line "was on row 1" now sits on row 2, "was on row 2" on row 3. When the command does not scroll, the title and those lines stay where they were and S overwrites the title's first letter.

![The VT52 reverse line feed scrolls back at the top on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/316/captures/dec-vt52-scroll-esc-i-at-top-scrolls-down--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md)

<sub>`dec-vt52/scroll/esc-i-at-top-scrolls-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls` ✅, `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ✅ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on xterm acting as a VT420, enlarged (test line-pieces)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Drawing boxes with the line-drawing characters on xterm acting as a VT420, enlarged (test ascii-unaffected)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Drawing boxes with the line-drawing characters on xterm acting as a VT420 (test demo)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/7/captures/dec-vt100-charset-special-graphics-draws-lines--demo.png)

Whole-screen captures for test line-pieces: before the test <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test ascii-unaffected: before the test <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *line-pieces*: The cells the test wrote look exactly like this terminal's own ┘┐┌└┼─├┤┴┬│, pixel for pixel, and not like its jklmnqtuvwx. The ┘┐┌└┼─├┤┴┬│ was also checked against the pinned font.
- Test *ascii-unaffected*: The cells the test wrote look exactly like this terminal's own ABC, pixel for pixel. The ABC was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ✅, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ✅, `dec-vt100/charset/special-graphics-draws-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T022108Z-b60d`, primary cold run of a paired acquisition, recorded 2026-12-03T02:21:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `539a11cc15b3418219e7ef419fff6a7425b5632d`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 02ff86b715bf82c9f0733a90ed42782fb1f1eccb8f27d63d93b26837fde709aa.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: Readback: glyph comparison
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: Readback: glyph comparison
- Note from test `dec-vt100/charset/special-graphics-draws-lines#demo`: screen print cannot read U+250C
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ❌ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![The British character set shows a pound sign for # on xterm acting as a VT420, enlarged (test pound)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![The British character set shows a pound sign for # on xterm acting as a VT420 (test demo)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![The British character set shows a pound sign for # on xterm acting as a VT420, enlarged (test demo)](pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test pound: before the test <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-12-03T022108Z-b60d/run.lisp.evidence/2026-12-03T022108Z-b60d/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**What went wrong**

- Test *pound*: The cells show the same picture this terminal draws for #1#, where £1£ was expected. The pinned font agrees.
- Test *demo*: The cells show the same picture this terminal draws for #1ABC, where £1ABC was expected. The pinned font agrees.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ❌, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T022108Z-b60d`, primary cold run of a paired acquisition, recorded 2026-12-03T02:21:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `539a11cc15b3418219e7ef419fff6a7425b5632d`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 02ff86b715bf82c9f0733a90ed42782fb1f1eccb8f27d63d93b26837fde709aa.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: Readback: glyph comparison
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: Readback: glyph comparison

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/15/captures/dec-vt100-cursor-cup-clamps-to-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-zero-parameter-means-one"></a>

## ✅ A zero row or column in a cursor jump means 1

DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this.

**What you should see:** On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![A zero row or column in a cursor jump means 1 on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/17/captures/dec-vt100-cursor-cup-zero-parameter-means-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-zero-parameter-means-one/README.md)

<sub>`dec-vt100/cursor/cup-zero-parameter-means-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-zero-parameter-means-one#both-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#line-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#column-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/24/captures/dec-vt100-cursor-cup-honours-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuu-stops-at-top-margin"></a>

## ✅ Moving the cursor up stops at the top of the scrolling region

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Moving the cursor up stops at the top of the scrolling region on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/28/captures/dec-vt100-cursor-cuu-stops-at-top-margin--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

<sub>`dec-vt100/cursor/cuu-stops-at-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuu-stops-at-top-margin#inside-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#screen-top` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#above-region` ✅, `dec-vt100/cursor/cuu-stops-at-top-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/cursor/cuu-stops-at-top-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

## ✅ Moving the cursor down stops at the bottom of the scrolling region

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**What you should see:** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Moving the cursor down stops at the bottom of the scrolling region on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/37/captures/dec-vt100-cursor-cud-stops-at-bottom-margin--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

<sub>`dec-vt100/cursor/cud-stops-at-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cud-stops-at-bottom-margin#inside-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#screen-bottom` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#below-region` ✅, `dec-vt100/cursor/cud-stops-at-bottom-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/cursor/cud-stops-at-bottom-margin#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cuf-stops-at-right-margin"></a>

## ✅ Moving the cursor right stops at the right edge

When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. Programs use this to reach the right edge without knowing how wide the screen is.

**What you should see:** The letters A and B sit in the last column of rows 5 and 7, at the far right, each at the end of the arrow that points to its place. A was moved right 200 columns from the start of its row, B 40 columns from column 60. When the cursor wraps instead of stopping, the letters land at the start of rows 6 and 8, under the arrows.

![Moving the cursor right stops at the right edge on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/35/captures/dec-vt100-cursor-cuf-stops-at-right-margin--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cuf-stops-at-right-margin/README.md)

<sub>`dec-vt100/cursor/cuf-stops-at-right-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cuf-stops-at-right-margin#from-start-of-line` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#near-the-edge` ✅, `dec-vt100/cursor/cuf-stops-at-right-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/cursor/cuf-stops-at-right-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cub-stops-at-left-margin"></a>

## ✅ Moving the cursor left stops at the left edge

When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. Programs rely on this to return to the start of a line without counting.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was moved left 99 columns from column 40, B 3 columns from column 2. When the cursor wraps back instead of stopping, a letter lands at the end of the row above and its dot stays visible.

![Moving the cursor left stops at the left edge on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/38/captures/dec-vt100-cursor-cub-stops-at-left-margin--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cub-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/cub-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cub-stops-at-left-margin#far-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#just-past-the-edge` ✅, `dec-vt100/cursor/cub-stops-at-left-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/cursor/cub-stops-at-left-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-treat-zero-as-one"></a>

## ✅ A cursor move of zero steps moves one step

DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. Software written for DEC terminals sometimes sends 0, and on a terminal that reads it literally the cursor would not move at all.

**What you should see:** A plus sign marks the middle of a small cross on row 10. The letters U, D, R and L cover the dots directly above, below, right and left of it: each was written after moving the cursor 0 steps from the plus sign. When 0 means no movement, the letters all land on the plus sign itself (only the last, L, stays visible there) and the four dots remain.

![A cursor move of zero steps moves one step on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/43/captures/dec-vt100-cursor-cursor-moves-treat-zero-as-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md)

<sub>`dec-vt100/cursor/cursor-moves-treat-zero-as-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuu-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cud-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cuf-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#cub-zero` ✅, `dec-vt100/cursor/cursor-moves-treat-zero-as-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/cursor/cursor-moves-treat-zero-as-one#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cursor-moves-never-scroll"></a>

## ✅ Moving the cursor never scrolls the screen

Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. Only line feeds and the index commands scroll; full-screen programs depend on this to move around without disturbing what is drawn.

**What you should see:** The title stays on the top row and the line "bottom row: this text must stay on row 24" stays on the bottom row, with the letters T and B covering the dots that mark where the cursor ended after moving 5 rows up from the top and 5 rows down from the bottom. When cursor movement scrolls, the title or the bottom line moves off its row and a blank row appears.

![Moving the cursor never scrolls the screen on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/7/captures/dec-vt100-cursor-cursor-moves-never-scroll--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cursor-moves-never-scroll/README.md)

<sub>`dec-vt100/cursor/cursor-moves-never-scroll` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top` ✅, `dec-vt100/cursor/cursor-moves-never-scroll#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#cud-at-bottom`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#cuu-at-top`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cursor-moves-never-scroll#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-bs-stops-at-left-margin"></a>

## ✅ Backspace in the first column stays put

Backspace moves the cursor one place to the left. In the first column there is nowhere to go, so a DEC terminal leaves the cursor where it is instead of jumping to the end of the line above; programs that send extra backspaces to be sure they reached the start of a line depend on it.

**What you should see:** The letters A and B cover the dots in the first column of rows 5 and 7. A was written after five backspaces from column 3, B after three backspaces from column 1. When backspace wraps to the line above, a letter turns up at the end of the row above its dot and the dot stays visible.

![Backspace in the first column stays put on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/49/captures/dec-vt100-cursor-bs-stops-at-left-margin--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/bs-stops-at-left-margin/README.md)

<sub>`dec-vt100/cursor/bs-stops-at-left-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/bs-stops-at-left-margin#at-column-one` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#several-past-the-edge` ✅, `dec-vt100/cursor/bs-stops-at-left-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/cursor/bs-stops-at-left-margin#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-vt-and-ff-act-as-line-feed"></a>

## ✅ Vertical tab and form feed act as a line feed

Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. A DEC terminal simply moves the cursor down one row for each of them, as for an ordinary line feed, so text meant for a printer still comes out readable on the screen.

**What you should see:** The letters V and F cover the dots on rows 6 and 9, column 20: each was written after one vertical tab or form feed sent from the row above, column 20. The legend stays on screen. When form feed clears the screen, everything above F disappears; when either control jumps elsewhere, its letter lands on another row and its dot stays visible.

![Vertical tab and form feed act as a line feed on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/52/captures/dec-vt100-cursor-vt-and-ff-act-as-line-feed--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md)

<sub>`dec-vt100/cursor/vt-and-ff-act-as-line-feed` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/vt-and-ff-act-as-line-feed#vt` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff` ✅, `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/cursor/vt-and-ff-act-as-line-feed#ff`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/cursor/vt-and-ff-act-as-line-feed#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-cursor-position"></a>

## ✅ Saving and restoring the cursor position

A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly.

**What you should see:** The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write "far away". When restoring fails, A appears right after "far away" in the bottom-right corner, or at the top-left corner, and the dot stays visible.

![Saving and restoring the cursor position on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/55/captures/dec-vt100-cursor-decsc-saves-cursor-position--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-cursor-position/README.md)

<sub>`dec-vt100/cursor/decsc-saves-cursor-position` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-cursor-position#restores-position` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#after-writing` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/cursor/decsc-saves-cursor-position#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

## ✅ (animation not verified) Saving and restoring the text style

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**What you should see:** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

![Saving and restoring the text style on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/11/captures/dec-vt100-cursor-decsc-saves-graphic-rendition--demo.gif)

*Change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

<sub>`dec-vt100/cursor/decsc-saves-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain` ✅, `dec-vt100/cursor/decsc-saves-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-blink`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-reverse`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#restores-plain`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/cursor/decsc-saves-graphic-rendition#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ✅ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on xterm acting as a VT420, enlarged (test restores-line-drawing)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/10/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Saving and restoring the character set on xterm acting as a VT420, enlarged (test restores-ascii)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Saving and restoring the character set on xterm acting as a VT420 (test demo)](pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/12/captures/dec-vt100-cursor-decsc-saves-character-set--demo.png)

Whole-screen captures for test restores-line-drawing: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/10/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/10/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/10/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test restores-ascii: before the test <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="pairs/2026-11-28T183829Z-3d41/run.lisp.evidence/2026-11-28T183829Z-3d41/1/11/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *restores-line-drawing*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.
- Test *restores-ascii*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ✅, `dec-vt100/cursor/decsc-saves-character-set#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T183829Z-3d41`, primary cold run of a paired acquisition, recorded 2026-11-28T18:38:29Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: Readback: glyph comparison
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: Readback: glyph comparison
- Note from test `dec-vt100/cursor/decsc-saves-character-set#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ✅ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

![Saving and restoring origin mode on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/65/captures/dec-vt100-cursor-decsc-saves-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ✅, `dec-vt100/cursor/decsc-saves-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-set`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-leaves-cursor-in-place"></a>

## ✅ Erasing part of the screen leaves the cursor where it is

A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. The cursor does not move, so the program can carry on writing at the same place.

**What you should see:** The rows above row 8 and the start of row 8 were erased, then the letter B was written: it sits right after the arrow on row 8. Rows 9 to 15 still show their x's. Everything after row 16, column 40 was erased, then A was written: it sits right after the arrow on row 16. When an erase moves the cursor, B or A appears somewhere else, often in a corner.

![Erasing part of the screen leaves the cursor where it is on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/69/captures/dec-vt100-erase-ed-leaves-cursor-in-place--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-leaves-cursor-in-place#ed-default` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-zero` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#ed-one` ✅, `dec-vt100/erase/ed-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/erase/ed-leaves-cursor-in-place#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-ed-two-leaves-cursor-in-place"></a>

## ✅ Clearing the whole screen does not move the cursor

Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. Some other terminals (the IBM PC's ANSI.SYS, for one) do move it home, so a program that relies on either behaviour can draw in the wrong place.

**What you should see:** The screen was full of x's and was cleared while the cursor was on row 12, column 40; then the letter A was written. A sits right after the arrow on row 12. When clearing moves the cursor home, A appears in the top-left corner (overwriting the title's first letter) and nothing follows the arrow.

![Clearing the whole screen does not move the cursor on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/72/captures/dec-vt100-erase-ed-two-leaves-cursor-in-place--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/ed-two-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/ed-two-leaves-cursor-in-place#mid-screen` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#last-line` ✅, `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/erase/ed-two-leaves-cursor-in-place#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-erase-el-leaves-cursor-in-place"></a>

## ✅ Erasing part of a line leaves the cursor where it is

A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. The cursor stays where it was, so the program can write straight away.

**What you should see:** Rows 6, 8 and 10 were full of x's. On row 6 everything from column 40 on was erased, on row 8 everything up to column 40, and row 10 completely, each time with the cursor on column 40; then A, B and C were written. A follows the remaining x's on row 6; B and C sit right after their arrows on rows 8 and 10. When an erase moves the cursor, the letter appears at the start or end of its row instead.

![Erasing part of a line leaves the cursor where it is on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/76/captures/dec-vt100-erase-el-leaves-cursor-in-place--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/erase/el-leaves-cursor-in-place/README.md)

<sub>`dec-vt100/erase/el-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/erase/el-leaves-cursor-in-place#el-zero` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-one` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#el-two` ✅, `dec-vt100/erase/el-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/erase/el-leaves-cursor-in-place#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

## ✅ Arrow keys switch their reports

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Arrow keys switch their reports on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/78/captures/dec-vt100-keyboard-decckm-selects-cursor-encoding--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

<sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding` · status draft · tests `dec-vt100/keyboard/decckm-selects-cursor-encoding#scored` ✅, `dec-vt100/keyboard/decckm-selects-cursor-encoding#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpam-selects-application-keypad"></a>

## ❌ The keypad can send application reports

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. They send short escape reports instead of a number and carriage return.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad can send application reports on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/80/captures/dec-vt100-keyboard-deckpam-selects-application-keypad--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC O q`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `ESC O q`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/keyboard/deckpam-selects-application-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpam-selects-application-keypad` · status draft · tests `dec-vt100/keyboard/deckpam-selects-application-keypad#scored` ❌, `dec-vt100/keyboard/deckpam-selects-application-keypad#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#scored`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Exact check for test `dec-vt100/keyboard/deckpam-selects-application-keypad#demo`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-keyboard-deckpnm-restores-numeric-keypad"></a>

## ❌ The keypad returns to numbers

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![The keypad returns to numbers on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/82/captures/dec-vt100-keyboard-deckpnm-restores-numeric-keypad--demo.png)

**What went wrong**

- Test *scored*: expected the terminal to send `1`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `1`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md)

<sub>`dec-vt100/keyboard/deckpnm-restores-numeric-keypad` · status draft · tests `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored` ❌, `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Exact check for test `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#scored`: expected `(:INPUT (:BYTES 49))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Exact check for test `dec-vt100/keyboard/deckpnm-restores-numeric-keypad#demo`: expected `(:INPUT (:BYTES 49))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdwl-halves-line-width"></a>

## ❌ Double-width lines hold half as many characters

A DEC terminal can show a whole line in characters twice as wide, for headings. Such a line holds only half as many characters, so the cursor cannot go past its middle; making the line single-width again restores the full width.

**What you should see:** Row 5 shows "WIDE LETTERS" in double-width characters, ending in a Z that sits in the line's last position, at the right edge of the screen. Row 7 is an ordinary line whose Z, written in its last column, is also at the right edge. When double width is not supported, row 5 has ordinary letters and its Z sits in the middle of the screen, in column 40.

![Double-width lines hold half as many characters on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/86/captures/dec-vt100-lines-decdwl-halves-line-width--demo.png)

**What went wrong**

- Test *usable-width*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *cursor-pulled-in*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 41
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdwl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdwl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdwl-halves-line-width#usable-width` ❌, `dec-vt100/lines/decdwl-halves-line-width#cursor-pulled-in` ❌, `dec-vt100/lines/decdwl-halves-line-width#decswl-restores` ✅, `dec-vt100/lines/decdwl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-decdhl-halves-line-width"></a>

## ❌ Double-height lines hold half as many characters

A DEC terminal can show a heading in characters twice as tall and twice as wide, drawn on two rows: one row shows the top half and the next row the bottom half. Each of those rows holds only half as many characters as an ordinary line.

**What you should see:** Rows 5 and 6 together show "BIG" in double-height letters (the top halves on row 5, the bottom halves on row 6), each row ending in half of a big Z at the right edge of the screen. When double height is not supported, "BIG" appears twice in ordinary letters and each Z sits in column 40, the middle of the screen.

![Double-height lines hold half as many characters on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/89/captures/dec-vt100-lines-decdhl-halves-line-width--demo.png)

**What went wrong**

- Test *top-half*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80
- Test *bottom-half*: expected the terminal to report the cursor at row 6, column 40; it reported row 6, column 80
- Test *demo*: expected the terminal to report the cursor at row 5, column 40; it reported row 5, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/lines/decdhl-halves-line-width/README.md)

<sub>`dec-vt100/lines/decdhl-halves-line-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/decdhl-halves-line-width#top-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#bottom-half` ❌, `dec-vt100/lines/decdhl-halves-line-width#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-lines-erase-restores-single-width"></a>

## ❔ Clearing the screen makes wide lines normal again

When the screen, or the part holding a double-width line, is erased, the line goes back to ordinary width. A program that clears the screen therefore starts with ordinary lines everywhere and does not inherit a heading's double width.

**What you should see:** Row 5 was a double-width line before the screen was cleared. After the clear, "ordinary again" on row 5 is in normal-width letters and a Z, written after a jump to column 999 on that row, is at the far right of the screen. When the line stays double-width, the text is wide and Z sits where column 40 ends.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Double-width lines hold half as many characters”](#dec-vt100-lines-decdwl-halves-line-width), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt100/lines/erase-restores-single-width/README.md)

<sub>`dec-vt100/lines/erase-restores-single-width` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/lines/erase-restores-single-width#ed-two` ❔, `dec-vt100/lines/erase-restores-single-width#ed-zero-from-above` ❔, `dec-vt100/lines/erase-restores-single-width#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.

</details>

<a id="dec-vt100-modes-deccolm-selects-column-count"></a>

## ✅ Switching between 80 and 132 columns

A DEC terminal can show either 80 or 132 characters per line, and programs switch to 132 columns to fit wide tables or listings. After the switch the cursor can reach the 132nd column; switching back gives the usual 80.

**What you should see:** The screen is in 132-column mode, so the characters are narrower and the ruler of digits along row 5 reaches the right edge. The letter Z sits at the far right of row 7, in column 132, where a jump to column 999 stopped. When the terminal stays at 80 columns, the ruler wraps onto row 6 and Z sits in column 80, in the middle of the line of dots.

![Switching between 80 and 132 columns on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/18/captures/dec-vt100-modes-deccolm-selects-column-count--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/deccolm-selects-column-count/README.md)

<sub>`dec-vt100/modes/deccolm-selects-column-count` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/deccolm-selects-column-count#set-gives-132` ✅, `dec-vt100/modes/deccolm-selects-column-count#reset-gives-80` ✅, `dec-vt100/modes/deccolm-selects-column-count#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-deccolm-clears-screen-and-homes"></a>

## ✅ Switching the line width clears the screen

Switching between 80 and 132 columns wipes the screen, cancels any scrolling region and puts the cursor in the top-left corner. Programs that switch width must redraw everything afterwards, and they can rely on starting from a clean screen.

**What you should see:** The screen is in 132-column mode and shows only this explanation: the rows of x's drawn before the switch are gone. The letter H is in the top-left corner (written right after the switch, so the cursor was at home), and the letter B is four places to its right on the same top row: it was written after moving up 99 rows from row 7, which shows that the scrolling region set before the switch (rows 5 to 10) is gone. When the screen is not cleared, x's remain; when the cursor stays put, H appears in the middle of the screen; when the scrolling region survives, B stops on row 5.

![Switching the line width clears the screen on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/22/captures/dec-vt100-modes-deccolm-clears-screen-and-homes--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/deccolm-clears-screen-and-homes/README.md)

<sub>`dec-vt100/modes/deccolm-clears-screen-and-homes` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/deccolm-clears-screen-and-homes#homes-cursor` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#removes-margins` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen` ✅, `dec-vt100/modes/deccolm-clears-screen-and-homes#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/modes/deccolm-clears-screen-and-homes#clears-screen`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-lnm-applies-to-vt-and-ff"></a>

## ✅ New-line mode also applies to vertical tab and form feed

On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. The terminal treats vertical tab and form feed as line feeds, so in this mode they too go to the start of the next line.

**What you should see:** The letters V and F cover the dots at the start of rows 6 and 9: each was written after one vertical tab or form feed sent from column 30 of the row above, with new-line mode on. When new-line mode does not apply to them, the letters land in column 30 of those rows and the dots stay visible.

![New-line mode also applies to vertical tab and form feed on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/102/captures/dec-vt100-modes-lnm-applies-to-vt-and-ff--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md)

<sub>`dec-vt100/modes/lnm-applies-to-vt-and-ff` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/lnm-applies-to-vt-and-ff#vt` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#ff` ✅, `dec-vt100/modes/lnm-applies-to-vt-and-ff#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/modes/lnm-applies-to-vt-and-ff#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decscnm-is-a-mode"></a>

## ❔ Switching the whole screen to dark-on-light

A DEC terminal can turn its whole screen to dark letters on a light background and back. Programs use it as a visual bell, flashing the screen instead of beeping. This checks that the terminal keeps track of the setting; how the screen actually looks is checked from the pictures.

**What you should see:** The whole screen is light with dark letters, and the text says so. When the screen stays dark with light letters, the setting was ignored.

![Switching the whole screen to dark-on-light on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/105/captures/dec-vt100-modes-decscnm-is-a-mode--demo.png)

**Why this could not be scored**

- Test *set*: the terminal could not report the setting this test checks
- Test *reset*: the terminal could not report the setting this test checks

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/modes/decscnm-is-a-mode/README.md)

<sub>`dec-vt100/modes/decscnm-is-a-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/modes/decscnm-is-a-mode#set` ❔, `dec-vt100/modes/decscnm-is-a-mode#reset` ❔, `dec-vt100/modes/decscnm-is-a-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/modes/decscnm-is-a-mode#set`: no route: needs one of :decrqm
- Note from test `dec-vt100/modes/decscnm-is-a-mode#reset`: no route: needs one of :decrqm
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-modes-decanm-reset-enters-vt52-mode"></a>

## ✅ Switching to the older VT52 command set

A VT100 can pretend to be its predecessor, the VT52, which used a different and simpler set of commands, so that older programs keep working. After the switch, a VT52 command such as "cursor up" is obeyed; switching back restores the normal commands.

**What you should see:** The letter A covers the dot on row 8, column 20. It was written after the switch to VT52 commands, two VT52 "cursor up" commands from row 10, and the switch back. When the switch is ignored, the VT52 commands do nothing and A lands on row 10, under the dot; stray characters may also appear there.

![Switching to the older VT52 command set on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/107/captures/dec-vt100-modes-decanm-reset-enters-vt52-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/modes/decanm-reset-enters-vt52-mode/README.md)

<sub>`dec-vt100/modes/decanm-reset-enters-vt52-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up` ✅, `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#esc-a-moves-up`: reprobed after DECSCL: level 4
- Note from test `dec-vt100/modes/decanm-reset-enters-vt52-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA); reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decscnm-reverses-screen"></a>

## ❔ Reversing the screen colours

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**What you should see:** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Reversing the screen colours on xterm acting as a VT420 (test scored)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/108/captures/dec-vt100-rendering-decscnm-reverses-screen--scored-appearance.png)

![Reversing the screen colours on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/109/captures/dec-vt100-rendering-decscnm-reverses-screen--demo-appearance.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: The picture has not been compared with an approved picture for this terminal.
- Test *demo*: The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/rendering/decscnm-reverses-screen/README.md)

<sub>`dec-vt100/rendering/decscnm-reverses-screen` · status draft · tests `dec-vt100/rendering/decscnm-reverses-screen#scored` incomparable, `dec-vt100/rendering/decscnm-reverses-screen#demo` incomparable</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-rendering-decdwl-doubles-glyph-width"></a>

## ✅ A line of wider letters

The same ABCDEFGH text is drawn on two rows. The lower row uses double-width letters; its height stays unchanged.

**What you should see:** ABCDEFGH on row 6 is normal width. ABCDEFGH on row 8 is twice as wide and the same height, beginning at the same left edge.

![A line of wider letters on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015054Z-f3f9/run.lisp.evidence/2026-11-24T015054Z-f3f9/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s0.png)

![A line of wider letters on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015054Z-f3f9/run.lisp.evidence/2026-11-24T015054Z-f3f9/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s1.png)

![A line of wider letters on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015054Z-f3f9/run.lisp.evidence/2026-11-24T015054Z-f3f9/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph-s2.png)

![A line of wider letters on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015054Z-f3f9/run.lisp.evidence/2026-11-24T015054Z-f3f9/1/1/captures/dec-vt100-rendering-decdwl-doubles-glyph-width--glyph-glyph.png)

- Test *glyph*: Counted in the scaled glyph class. The wide letters match the pinned DejaVu Sans Mono drawn twice as wide at unchanged height, pixel for pixel. This compares visible letters, not DEC hardware or how many columns the row accepts.

[Compare with the original](../../library/dec-vt100/rendering/decdwl-doubles-glyph-width/README.md)

<sub>`dec-vt100/rendering/decdwl-doubles-glyph-width` · status draft · tests `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T015054Z-f3f9`, primary cold run of a paired acquisition, recorded 2026-11-24T01:50:54Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 61ca7c83cdc0106dbfb10eb3f40ab1386ef50d9e0e979dca69d10e29711671d7.
- Note from test `dec-vt100/rendering/decdwl-doubles-glyph-width#glyph`: glyph route decided pass (counted in the scaled glyph class); Readback: scaled glyph comparison

</details>

<a id="dec-vt100-rendering-decdhl-draws-two-halves"></a>

## ✅ Two rows make one tall line

A top half and bottom half of the same letters are written on adjacent rows. Together they form letters twice the normal height and width.

**What you should see:** Normal ABCDEFGH sits on row 6. Rows 8 and 9 join into one tall, wide ABCDEFGH without a mismatched or repeated half.

![Two rows make one tall line on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015054Z-f3f9/run.lisp.evidence/2026-11-24T015054Z-f3f9/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s0.png)

![Two rows make one tall line on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015054Z-f3f9/run.lisp.evidence/2026-11-24T015054Z-f3f9/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s1.png)

![Two rows make one tall line on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015054Z-f3f9/run.lisp.evidence/2026-11-24T015054Z-f3f9/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph-s2.png)

![Two rows make one tall line on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015054Z-f3f9/run.lisp.evidence/2026-11-24T015054Z-f3f9/1/2/captures/dec-vt100-rendering-decdhl-draws-two-halves--glyph-glyph.png)

- Test *glyph*: Counted in the scaled glyph class. The rows together look exactly like xterm's own font (the pinned DejaVu Sans Mono) drawn at twice the size, pixel for pixel, and not like the same text at normal width or spaced out. This shows the picture matches xterm's font enlarged; it does not show how a DEC terminal draws double-size letters, which row drew which half, or how many columns the rows accept.

[Compare with the original](../../library/dec-vt100/rendering/decdhl-draws-two-halves/README.md)

<sub>`dec-vt100/rendering/decdhl-draws-two-halves` · status draft · tests `dec-vt100/rendering/decdhl-draws-two-halves#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T015054Z-f3f9`, primary cold run of a paired acquisition, recorded 2026-11-24T01:50:54Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 61ca7c83cdc0106dbfb10eb3f40ab1386ef50d9e0e979dca69d10e29711671d7.
- Note from test `dec-vt100/rendering/decdhl-draws-two-halves#glyph`: glyph route decided pass (counted in the scaled glyph class); Readback: scaled glyph comparison

</details>

<a id="dec-vt100-rendering-decswl-draws-single-width-again"></a>

## ✅ A wide line drawn at normal width again

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

![A wide line drawn at normal width again on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s0.png)

![A wide line drawn at normal width again on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-k1.png)

![A wide line drawn at normal width again on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s1.png)

![A wide line drawn at normal width again on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph-s2.png)

![A wide line drawn at normal width again on xterm acting as a VT420 (test glyph)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/1/captures/dec-vt100-rendering-decswl-draws-single-width-again--glyph-glyph.png)

- Test *glyph*: Counted in the scaled glyph class. The row was seen double width in this terminal, and now looks exactly like xterm's own font (the pinned DejaVu Sans Mono) at normal width, pixel for pixel, and not like the row left double width. This does not show how a DEC terminal draws the row.

[Compare with the original](../../library/dec-vt100/rendering/decswl-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/decswl-draws-single-width-again` · status draft · tests `dec-vt100/rendering/decswl-draws-single-width-again#glyph` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T015409Z-d19d`, primary cold run of a paired acquisition, recorded 2026-11-24T01:54:09Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 61ca7c83cdc0106dbfb10eb3f40ab1386ef50d9e0e979dca69d10e29711671d7.
- Note from test `dec-vt100/rendering/decswl-draws-single-width-again#glyph`: glyph route decided pass (counted in the scaled glyph class); Readback: scaled glyph comparison

</details>

<a id="dec-vt100-rendering-erase-draws-single-width-again"></a>

## ✅ An erased wide line drawn at normal width again

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**What you should see:** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-two)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s0.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-two)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-k1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-two)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-two)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph-s2.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-two)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/2/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-two-glyph.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-zero-from-above)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s0.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-zero-from-above)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-k1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-zero-from-above)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s1.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-zero-from-above)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph-s2.png)

![An erased wide line drawn at normal width again on xterm acting as a VT420 (test ed-zero-from-above)](pairs/2026-11-24T015409Z-d19d/run.lisp.evidence/2026-11-24T015409Z-d19d/1/3/captures/dec-vt100-rendering-erase-draws-single-width-again--ed-zero-from-above-glyph.png)

- Test *ed-two*: Counted in the scaled glyph class. The row was seen double width in this terminal, and now looks exactly like xterm's own font (the pinned DejaVu Sans Mono) at normal width, pixel for pixel, and not like the row left double width. This does not show how a DEC terminal draws the row.
- Test *ed-zero-from-above*: Counted in the scaled glyph class. The row was seen double width in this terminal, and now looks exactly like xterm's own font (the pinned DejaVu Sans Mono) at normal width, pixel for pixel, and not like the row left double width. This does not show how a DEC terminal draws the row.

[Compare with the original](../../library/dec-vt100/rendering/erase-draws-single-width-again/README.md)

<sub>`dec-vt100/rendering/erase-draws-single-width-again` · status draft · tests `dec-vt100/rendering/erase-draws-single-width-again#ed-two` ✅, `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T015409Z-d19d`, primary cold run of a paired acquisition, recorded 2026-11-24T01:54:09Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 61ca7c83cdc0106dbfb10eb3f40ab1386ef50d9e0e979dca69d10e29711671d7.
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-two`: glyph route decided pass (counted in the scaled glyph class); Readback: scaled glyph comparison
- Note from test `dec-vt100/rendering/erase-draws-single-width-again#ed-zero-from-above`: glyph route decided pass (counted in the scaled glyph class); Readback: scaled glyph comparison

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/31/captures/dec-vt100-reports-cpr-honours-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#home-of-region`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#demo`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ➖ Identifying as a VT100

Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 1 ; 0 c (a VT100 without options) or ESC \[ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them).

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/da1-vt100-parameters#da1` ➖, `dec-vt100/reports/da1-vt100-parameters#demo` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/reports/da1-vt100-parameters#da1`: identity assertion is for dec-vt100; subject is configured to identify as dec-vt420
- Note from test `dec-vt100/reports/da1-vt100-parameters#demo`: identity assertion is for dec-vt100; subject is configured to identify as dec-vt420

</details>

<a id="dec-vt100-reports-decreqtparm-reply-shape"></a>

## 🚫 Asking the terminal for its line settings

A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. Old communication programs used it; the answer's first number says whether the terminal may also send the report on its own.

**What you should see:** The terminal was asked for its line settings twice. Each "Terminal answered:" line shows ESC \[ followed by seven numbers separated by ; and a final x: the first answer starts with 2 and the second with 3, and both have 1 in the sixth place. "(no answer)" or a different shape means the request is not supported.

![Asking the terminal for its line settings on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/119/captures/dec-vt100-reports-decreqtparm-reply-shape--demo.png)

**What went wrong**

- Test *unsolicited-allowed*: the terminal did not answer at all, so it does not support this
- Test *no-parameter*: the terminal did not answer at all, so it does not support this
- Test *on-request-only*: the terminal did not answer at all, so it does not support this
- Test *demo*: the terminal did not answer at all, so it does not support this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/decreqtparm-reply-shape/README.md)

<sub>`dec-vt100/reports/decreqtparm-reply-shape` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#no-parameter` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#on-request-only` 🚫, `dec-vt100/reports/decreqtparm-reply-shape#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed`: no reply before the sentinel
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#no-parameter`: no reply before the sentinel
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#on-request-only`: no reply before the sentinel
- Note from test `dec-vt100/reports/decreqtparm-reply-shape#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-ris-resets-margins-and-origin-mode"></a>

## ✅ A full reset removes the scrolling region

The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. Settings the user chose in the terminal's setup screen (such as automatic wrapping and tab stops) come back from that setup, so they are not checked here.

**What you should see:** The screen was reset with a scrolling region (rows 5 to 10) and origin mode on; afterwards this explanation was drawn and the letter A written after a jump to row 99. A covers the dot at the start of the bottom row. When the region or origin mode survives the reset, A lands on row 10 or is mixed into the explanation, and the dot stays visible.

![A full reset removes the scrolling region on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/122/captures/dec-vt100-reset-ris-resets-margins-and-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/ris-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears` ✅, `dec-vt100/reset/ris-resets-margins-and-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/reset/ris-resets-margins-and-origin-mode#margins-and-origin`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/reset/ris-resets-margins-and-origin-mode#homes-and-clears`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-fills-screen-with-e"></a>

## ✅ The screen-alignment test pattern

DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. Terminal test suites use the same command to fill the screen quickly, so emulators are expected to support it.

**What you should see:** The whole screen is filled with the letter E, except for a box in the middle holding this explanation. A star sits in the top-left corner: it was written right after the pattern was drawn, so the cursor was at home. When the pattern is not supported, the screen is empty around the box; when the cursor stays where it was, the star is elsewhere.

![The screen-alignment test pattern on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/25/captures/dec-vt100-reset-decaln-fills-screen-with-e--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/decaln-fills-screen-with-e/README.md)

<sub>`dec-vt100/reset/decaln-fills-screen-with-e` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/reset/decaln-fills-screen-with-e#homes` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#fills` ✅, `dec-vt100/reset/decaln-fills-screen-with-e#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/reset/decaln-fills-screen-with-e#fills`: Readback: printed screen contents
- Note from test `dec-vt100/reset/decaln-fills-screen-with-e#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reset-decaln-resets-margins-and-origin-mode"></a>

## ✅ The test pattern also removes the scrolling region

Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. Test programs use the pattern as a quick way to start from a known screen, so the cursor rules afterwards must be the ordinary ones.

**What you should see:** The screen is full of E's except a box in the middle holding this explanation. The bottom-left corner shows the letter A instead of an E: before the pattern, rows 5 to 10 were a scrolling region with origin mode on, and A was written after a jump to row 99 once the pattern had been drawn. When the region or origin mode survives, A replaces an E at the start of row 10 instead and the bottom-left corner shows E.

![The test pattern also removes the scrolling region on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/128/captures/dec-vt100-reset-decaln-resets-margins-and-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md)

<sub>`dec-vt100/reset/decaln-resets-margins-and-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reset/decaln-resets-margins-and-origin-mode#origin-mode-reset` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#margins-removed` ✅, `dec-vt100/reset/decaln-resets-margins-and-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/reset/decaln-resets-margins-and-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/27/captures/dec-vt100-scroll-decstbm-homes-cursor--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ✅ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Setting a scrolling region with origin mode on sends the cursor to the top of the region on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/33/captures/dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ✅, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set`: cursor clauses skipped on the screen print route: origin mode is not shown to be reset (DECRQM where the terminal has it, otherwise the bytes this case sent), so CPR may be relative to the margins
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

## ✅ A scrolling region must be at least two rows

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

![A scrolling region must be at least two rows on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/40/captures/dec-vt100-scroll-decstbm-rejects-single-line-region--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

<sub>`dec-vt100/scroll/decstbm-rejects-single-line-region` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-rejects-single-line-region#one-line` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#bottom-above-top` ✅, `dec-vt100/scroll/decstbm-rejects-single-line-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/scroll/decstbm-rejects-single-line-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-defaults-to-full-screen"></a>

## ✅ Leaving out the region's limits means the whole screen

When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. Sending it with no numbers at all is how programs switch the region off again before they exit.

**What you should see:** The letters A and B cover the dots on the bottom row and C covers the dot on row 10. Each was written after moving the cursor down 99 rows: after a region was cleared with no limits (A), after a region with only a top row, 5 (B), and after a region with only a bottom row, 10 (C). When a missing limit is not taken as the edge of the screen, a letter stops on an earlier row and its dot stays visible.

![Leaving out the region's limits means the whole screen on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/44/captures/dec-vt100-scroll-decstbm-defaults-to-full-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md)

<sub>`dec-vt100/scroll/decstbm-defaults-to-full-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-defaults-to-full-screen#no-parameters` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#top-only` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#bottom-only` ✅, `dec-vt100/scroll/decstbm-defaults-to-full-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/scroll/decstbm-defaults-to-full-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-moves-down-one-line"></a>

## ✅ Index: moving down one row

With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. Later DEC terminals keep that column even with the setting on, but the VT100 is documented as an exception, so this check uses the setting off.

**What you should see:** The letters A and B cover the dots on rows 6 and 10, column 20: A was written after one index from row 5, B after two from row 8. When index does not move the cursor, the letters land on rows 5 and 8; when it also returns to the first column, they land at the start of the row.

![Index: moving down one row on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/47/captures/dec-vt100-scroll-ind-moves-down-one-line--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-moves-down-one-line/README.md)

<sub>`dec-vt100/scroll/ind-moves-down-one-line` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-moves-down-one-line#one-step` ✅, `dec-vt100/scroll/ind-moves-down-one-line#two-steps` ✅, `dec-vt100/scroll/ind-moves-down-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/scroll/ind-moves-down-one-line#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-stays-on-bottom-margin"></a>

## ✅ Moving down at the bottom of the region keeps the cursor there

When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. This is how a terminal keeps showing new output at the bottom of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region, ending with 3 on row 10, the region's last row: each digit was written after an index at the bottom row, so the earlier ones moved up with the scroll. Nothing is below the lower bar. When the cursor leaves the region, the digits land below the lower bar.

![Moving down at the bottom of the region keeps the cursor there on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/52/captures/dec-vt100-scroll-ind-stays-on-bottom-margin--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-stays-on-bottom-margin/README.md)

<sub>`dec-vt100/scroll/ind-stays-on-bottom-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ind-stays-on-bottom-margin#ind` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#nel` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#lf` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#screen-bottom` ✅, `dec-vt100/scroll/ind-stays-on-bottom-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/scroll/ind-stays-on-bottom-margin#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ind-scrolls-only-the-region"></a>

## ✅ Scrolling up moves only the rows of the scrolling region

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

![Scrolling up moves only the rows of the scrolling region on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/57/captures/dec-vt100-scroll-ind-scrolls-only-the-region--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ind-scrolls-only-the-region` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/scroll/ind-scrolls-only-the-region#ind` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#nel` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#lf` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ind-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#ind`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#nel`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#lf`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#whole-screen`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ind-scrolls-only-the-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-stays-on-top-margin"></a>

## ✅ Moving up at the top of the region keeps the cursor there

Reverse index moves the cursor up one row. When the cursor is already on the first row of the scrolling region, the region's text scrolls down instead and the cursor stays on that first row, which is how programs insert a line at the top of a window.

**What you should see:** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region going up to 3 on row 5, the region's first row: each was written after a reverse index on that row, so the earlier ones moved down with the scroll. Nothing is above the upper bar. When the cursor leaves the region, the digits land above the upper bar.

![Moving up at the top of the region keeps the cursor there on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/60/captures/dec-vt100-scroll-ri-stays-on-top-margin--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ri-stays-on-top-margin/README.md)

<sub>`dec-vt100/scroll/ri-stays-on-top-margin` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/ri-stays-on-top-margin#at-top-margin` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#screen-top` ✅, `dec-vt100/scroll/ri-stays-on-top-margin#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/scroll/ri-stays-on-top-margin#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-ri-scrolls-only-the-region"></a>

## ✅ Scrolling down moves only the rows of the scrolling region

Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. Editors use it to scroll a window backwards while keeping their header and status line fixed.

**What you should see:** The line "above the region" stays on row 4 and "below the region" on row 11. Between them rows 5 and 6 are empty and "region row 5" to "region row 8" now sit on rows 7 to 10, because the region scrolled down twice. When the whole screen scrolls instead, the outside lines move down too; when nothing scrolls, the region still starts with "region row 5" on row 5.

![Scrolling down moves only the rows of the scrolling region on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/63/captures/dec-vt100-scroll-ri-scrolls-only-the-region--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/ri-scrolls-only-the-region/README.md)

<sub>`dec-vt100/scroll/ri-scrolls-only-the-region` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen` ✅, `dec-vt100/scroll/ri-scrolls-only-the-region#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#inside-region`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#whole-screen`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/ri-scrolls-only-the-region#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-index-outside-region-never-scrolls"></a>

## ✅ Outside the scrolling region nothing scrolls

Once a scrolling region is set, only the region scrolls. If the cursor has been placed on a row outside the region, for example on a status line at the bottom, line feeds and reverse index move it but never scroll anything: at the edge of the screen the cursor simply stays put.

**What you should see:** The title stays on the top row and the line "bottom row: must stay on row 24" stays on the bottom row. The letter L covers the dot at the end of the bottom row (written after a line feed there) and R covers the dot at the end of the top row (written after a reverse index there). Two bars of = mark the region, rows 5 to 10, which must be unchanged. When the screen scrolls, the title or the bottom line moves and a letter lands one row away from its dot.

![Outside the scrolling region nothing scrolls on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/67/captures/dec-vt100-scroll-index-outside-region-never-scrolls--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/index-outside-region-never-scrolls/README.md)

<sub>`dec-vt100/scroll/index-outside-region-never-scrolls` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/index-outside-region-never-scrolls#lf-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ind-below-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#ri-above-region` ✅, `dec-vt100/scroll/index-outside-region-never-scrolls#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/scroll/index-outside-region-never-scrolls#lf-below-region`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/index-outside-region-never-scrolls#ri-above-region`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/index-outside-region-never-scrolls#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-attributes-combine"></a>

## ✅ (animation not verified) Text styles add up

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**What you should see:** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

![Text styles add up on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/70/captures/dec-vt100-sgr-sgr-attributes-combine--demo.gif)

*No change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-attributes-combine/README.md)

<sub>`dec-vt100/sgr/sgr-attributes-combine` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/sgr-attributes-combine#one-sgr` ✅, `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs` ✅, `dec-vt100/sgr/sgr-attributes-combine#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/sgr/sgr-attributes-combine#one-sgr`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-attributes-combine#separate-sgrs`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-attributes-combine#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

## ✅ A text style stays on when the cursor moves

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**What you should see:** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![A text style stays on when the cursor moves on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/73/captures/dec-vt100-sgr-sgr-persists-across-cursor-moves--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

<sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf` ✅, `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cup`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#after-cr-lf`: Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/sgr-persists-across-cursor-moves#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

## ❔ Erasing leaves plain blanks, whatever the style

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**What you should see:** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Erasing leaves plain blanks, whatever the style on xterm acting as a VT420 (test demo)](pairs/2026-12-01T005208Z-23d7/run.lisp.evidence/2026-12-01T005208Z-23d7/1/76/captures/dec-vt100-sgr-erase-leaves-cells-unattributed--demo.png)

**Why this could not be scored**

- Test *el*: the test could not read the screen attributes this check needs
- Test *ed*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

<sub>`dec-vt100/sgr/erase-leaves-cells-unattributed` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/sgr/erase-leaves-cells-unattributed#el` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#ed` ❔, `dec-vt100/sgr/erase-leaves-cells-unattributed#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T005208Z-23d7`, primary cold run of a paired acquisition, recorded 2026-12-01T00:52:08Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `a95288aaa078c49ecb77281d43f4ac6a0b27cb5e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5205c00a63bd7d1b5f0f4413de8628ae070a7d1aca8a93b22faab3f4010f00b9.
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#el`: Readback: screen grid attributes read through the screen print route; screen print cannot show the attributes of the blank cell at row 3, column 3; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#ed`: Readback: screen grid attributes read through the screen print route; screen print cannot show the attributes of the blank cell at row 3, column 3; Readback: screen grid attributes read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt100/sgr/erase-leaves-cells-unattributed#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-tabs-ht-stops-at-last-column"></a>

## ✅ A tab past the last tab stop stops at the right edge

A tab moves the cursor to the next tab stop. When there are no more stops on the line, a DEC terminal moves the cursor to the last column and keeps it there, even with automatic wrapping on; it never continues onto the next line. Programs that line up columns with tabs depend on a tab never breaking a line.

**What you should see:** On row 6, with tab stops only at columns 20 and 40, the digits 1, 2 and 3 cover the dots at columns 20, 40 and 80 (the far right): each was written after one tab. On row 8 the digit 4 covers the dot at the far right: it was written after three tabs from column 75. Row 9 stays empty. When a tab past the last stop wraps, 3 or 4 turns up at the start of the next row.

![A tab past the last tab stop stops at the right edge on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/174/captures/dec-vt100-tabs-ht-stops-at-last-column--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/tabs/ht-stops-at-last-column/README.md)

<sub>`dec-vt100/tabs/ht-stops-at-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/tabs/ht-stops-at-last-column#no-stops` ✅, `dec-vt100/tabs/ht-stops-at-last-column#past-last-stop` ✅, `dec-vt100/tabs/ht-stops-at-last-column#never-wraps` ✅, `dec-vt100/tabs/ht-stops-at-last-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/tabs/ht-stops-at-last-column#never-wraps`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/tabs/ht-stops-at-last-column#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/177/captures/dec-vt100-wrap-decawm-pending-wrap--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/wrap/decawm-pending-wrap#advance`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/wrap/decawm-pending-wrap#mid-screen`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/wrap/decawm-pending-wrap#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion"></a>

## ✅ Moving the cursor away cancels a waiting wrap

After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line.

**What you should see:** Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with "YX": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead.

![Moving the cursor away cancels a waiting wrap on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/181/captures/dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md)

<sub>`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cr` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cub` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cup-elsewhere` ✅, `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cr`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cub`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#cup-elsewhere`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-pending-wrap-survives-sgr"></a>

## ✅ Changing the text style keeps a waiting wrap

Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. Programs that write coloured text right up to the edge of the screen depend on the next character still starting the next line.

**What you should see:** Row 5 ends with X in the last column and row 6 starts with Y, covering the dot there: the style was switched between X and Y. When changing the style cancels the wrap, Y replaces X at the end of row 5 and the dot on row 6 stays visible.

![Changing the text style keeps a waiting wrap on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/184/captures/dec-vt100-wrap-pending-wrap-survives-sgr--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/pending-wrap-survives-sgr/README.md)

<sub>`dec-vt100/wrap/pending-wrap-survives-sgr` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-zero` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-on-and-off` ✅, `dec-vt100/wrap/pending-wrap-survives-sgr#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/wrap/pending-wrap-survives-sgr#sgr-zero`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/wrap/pending-wrap-survives-sgr#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-reset-overwrites-last-column"></a>

## ✅ With wrapping off, the last column is overwritten

With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. Programs switch wrapping off to write a long line without disturbing the rows below it.

**What you should see:** Row 5 ends with the letter Z in the last column: "XYZ" was written starting in that column with wrapping off, so Y replaced X and Z replaced Y. Row 6 starts with a dot that nothing covers. When the terminal wraps anyway, Y and Z appear at the start of row 6.

![With wrapping off, the last column is overwritten on xterm acting as a VT420 (test demo)](pairs/2026-11-22T004509Z-aeca/run.lisp.evidence/2026-11-22T004509Z-aeca/1/187/captures/dec-vt100-wrap-decawm-reset-overwrites-last-column--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md)

<sub>`dec-vt100/wrap/decawm-reset-overwrites-last-column` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-reset-overwrites-last-column#overwrites` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#long-line` ✅, `dec-vt100/wrap/decawm-reset-overwrites-last-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-22T004509Z-aeca`, primary cold run of a paired acquisition, recorded 2026-11-22T00:45:09Z, level limit 1.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `01756c8bd0a437ff90401d564934259a2fe750b6`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf9a97d16741c2b38810d95ea207efdc6677f1bb8a84783d56f6836c367dfd43.
- Note from test `dec-vt100/wrap/decawm-reset-overwrites-last-column#overwrites`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Note from test `dec-vt100/wrap/decawm-reset-overwrites-last-column#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (--max-level 1 hides DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **scaled glyph class** row counts only the appearance checks on the eight UTF-8 xterm terminals, once per behaviour. Enlargement checks compare the letters with the pinned DejaVu Sans Mono drawn twice as wide, or twice as wide and tall. Restore checks first witness a double-width row and then compare its final letters with the normal-width font and an in-frame control. A match is pixel for pixel in this profile, not a claim about DEC hardware. It never counts as a prerequisite for another behaviour and never supports a behaviour's verified status.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | 94.3% (100/106) | 96.4% (106/110) | 111 | 100 | 5 | 0 | 1 | 4 | 1 | 0 |
| dec-vt100 (own) | 89.1% (49/55) | 93.2% (55/59) | 60 | 49 | 5 | 0 | 1 | 4 | 1 | 0 |
| ecma-48 (own) | 100% (33/33) | 100% (33/33) | 33 | 33 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (8/8, n<10) | 100% (8/8) | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt52 (own) | 100% (10/10) | 100% (10/10) | 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 |
| scaled glyph class | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-12-03T022108Z-b60d`: primary cold run of a paired acquisition · level limit 1 · 5 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- level limit (--max-level): `1`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 1, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 1, which has no such report, so setting checks used other routes or were not scored.
- The terminal answers DECRQPSR, but this run was limited to DEC Level 1, which has no such report, so cursor-state and tab-stop checks used other routes or were not scored.
- The terminal answers DECRQCRA checksums, but this run was limited to DEC Level 1, which has none, so screen contents were not read back through them.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
- This run was limited to what a genuine DEC Level 1 terminal can answer (--max-level 1), whatever this terminal answers beyond that.
- Run `2026-12-01T005208Z-23d7`: primary cold run of a paired acquisition · level limit 1 · 35 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- screen print (Media Copy): `(:calibrated :format :attributed :attributes (:bold :underline :blink :reverse :invisible) :rows 24 :dumps ("c4a77fe90b6d25f4046fd218778fa1d8069a699f717749cf6464c0230f2dbd2c" "12d4710156b73c1d7ca34bd4253663fcfe2e144d2bd0cc0a3f875e263fcaf02e"))`
- level limit (--max-level): `1`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 1, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 1, which has no such report, so setting checks used other routes or were not scored.
- The terminal answers DECRQPSR, but this run was limited to DEC Level 1, which has no such report, so cursor-state and tab-stop checks used other routes or were not scored.
- The terminal answers DECRQCRA checksums, but this run was limited to DEC Level 1, which has none, so screen contents were not read back through them.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints, with bold, underline, blink, reverse and invisible. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- This run was limited to what a genuine DEC Level 1 terminal can answer (--max-level 1), whatever this terminal answers beyond that.
- Run `2026-11-28T183829Z-3d41`: primary cold run of a paired acquisition · level limit 1 · 7 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- level limit (--max-level): `1`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 1, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 1, which has no such report, so setting checks used other routes or were not scored.
- The terminal answers DECRQPSR, but this run was limited to DEC Level 1, which has no such report, so cursor-state and tab-stop checks used other routes or were not scored.
- The terminal answers DECRQCRA checksums, but this run was limited to DEC Level 1, which has none, so screen contents were not read back through them.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
- This run was limited to what a genuine DEC Level 1 terminal can answer (--max-level 1), whatever this terminal answers beyond that.
- Run `2026-11-24T015409Z-d19d`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-24T015054Z-f3f9`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-11-22T004509Z-aeca`: primary cold run of a paired acquisition · level limit 1 · 59 behaviours
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- level limit (--max-level): `1`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, but this run was limited to DEC Level 1, which has no such report, so mode checks used other routes or were not scored.
- The terminal answers DECRQSS, but this run was limited to DEC Level 1, which has no such report, so setting checks used other routes or were not scored.
- The terminal answers DECRQPSR, but this run was limited to DEC Level 1, which has no such report, so cursor-state and tab-stop checks used other routes or were not scored.
- The terminal answers DECRQCRA checksums, but this run was limited to DEC Level 1, which has none, so screen contents were not read back through them.
- This run was limited to what a genuine DEC Level 1 terminal can answer (--max-level 1), whatever this terminal answers beyond that.
- Run `2026-11-15T222125Z-ba4d`: whole run · no level limit · 1 behaviour
- device attributes (DA1): `?64;1;2;6;9;15;16;17;18;21;22;28;29c`
- secondary device attributes (DA2): `>41;412;0c`
- version (XTVERSION): `XTerm(412)`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 4
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
