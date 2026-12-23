# ECMA-48 Control Functions for Coded Character Sets (5th edition)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

ECMA-48 defines commands that travel in the same stream as the text they control. They can move the cursor, clear part of a line or change how the following characters look.

### History

Ecma published the first edition in March 1976. Related work produced ANSI X3.64 in the United States and ISO 6429 internationally. This comparison uses the fifth edition of ECMA-48, published in June 1991.

### Why it matters

A program needed a common way to distinguish an instruction from printable text. For example, ESC \[ introduces a control sequence in a seven-bit stream. In ESC \[ 3 A the number gives a distance and the final A means move up.

The standard defines many operations a device can choose to support. Individual terminals also have their own rules for what happens at a screen edge. The DEC comparisons test those details.

### In use today

The colour change that marks an error in a compiler’s output and the erase command that clears a progress indicator both use this syntax. You may know these commands as ANSI escape sequences.

### References

- [ECMA-48, 5th edition](https://ecma-international.org/publications-and-standards/standards/ecma-48/)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 51 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-ecma-48"></a>

### Defined in ECMA-48 Control Functions for Coded Character Sets (5th edition)

[Control characters](#from-ecma-48-area-controls) · [Cursor](#from-ecma-48-area-cursor) · [Editing](#from-ecma-48-area-edit) · [Erasing](#from-ecma-48-area-erase) · [Reports](#from-ecma-48-area-reports) · [Scrolling](#from-ecma-48-area-scroll) · [Text styles](#from-ecma-48-area-sgr) · [Tab stops](#from-ecma-48-area-tabs)

<a id="from-ecma-48-area-controls"></a>

#### Control characters

- [Moving back one character](#b-ecma-48-controls-bs-moves-back-one-position)
- [Returning to the start of a line](#b-ecma-48-controls-cr-moves-to-line-home)
- [Moving down without returning left](#b-ecma-48-controls-lf-moves-to-following-line)
- [Keeping the column during a vertical tab](#b-ecma-48-controls-vt-preserves-character-position)
- [Keeping the column during a form feed](#b-ecma-48-controls-ff-preserves-character-position)

<a id="b-ecma-48-controls-bs-moves-back-one-position"></a>

##### [Moving back one character](../ecma-48/controls/bs-moves-back-one-position/README.md)

In this left-to-right example, a backspace moves the cursor left without printing a character. A program can then replace the character it has just written.

**In practice.** A spinner can replace one symbol with the next by stepping back one place between frames.

**Expected result.** A covers the dot at row 8, column 19. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 19. If the move fails, the dot remains and A lands elsewhere.

![Correct result for “Moving back one character”](../ecma-48/controls/bs-moves-back-one-position/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-35f28f8e741c)

<a id="b-ecma-48-controls-cr-moves-to-line-home"></a>

##### [Returning to the start of a line](../ecma-48/controls/cr-moves-to-line-home/README.md)

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**In practice.** A file downloader updates 42% to 43% on one row by sending a carriage return to jump back to column 1 without moving down.

**Expected result.** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

![Correct result for “Returning to the start of a line”](../ecma-48/controls/cr-moves-to-line-home/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-c3c3ead07720)

<a id="b-ecma-48-controls-lf-moves-to-following-line"></a>

##### [Moving down without returning left](../ecma-48/controls/lf-moves-to-following-line/README.md)

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**In practice.** When automatic newline translation is off, a program must pair carriage return with line feed because a bare line feed drops straight down the current column and staggers text.

**Expected result.** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

![Correct result for “Moving down without returning left”](../ecma-48/controls/lf-moves-to-following-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-34df4c0c5c92)

<a id="b-ecma-48-controls-vt-preserves-character-position"></a>

##### [Keeping the column during a vertical tab](../ecma-48/controls/vt-preserves-character-position/README.md)

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**In practice.** A column of figures stays aligned if a report starts each new line with a vertical tab while the cursor is at the start of the column.

**Expected result.** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Correct result for “Keeping the column during a vertical tab”](../ecma-48/controls/vt-preserves-character-position/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-9c0ee8689b98)

<a id="b-ecma-48-controls-ff-preserves-character-position"></a>

##### [Keeping the column during a form feed](../ecma-48/controls/ff-preserves-character-position/README.md)

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**In practice.** A viewer showing a printer file must also send a carriage return if it wants the text after a page break to start at the left edge.

**Expected result.** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Correct result for “Keeping the column during a form feed”](../ecma-48/controls/ff-preserves-character-position/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-67c71f0da6c1)

<a id="from-ecma-48-area-cursor"></a>

#### Cursor

- [Jumping the cursor to a row and column](#b-ecma-48-cursor-cup)
- [Leaving out the row or column of a cursor jump](#b-ecma-48-cursor-cup-default-parameters)
- [Moving the cursor up](#b-ecma-48-cursor-cuu-moves-cursor-up)
- [Moving the cursor down](#b-ecma-48-cursor-cud-moves-cursor-down)
- [Moving the cursor right](#b-ecma-48-cursor-cuf-moves-cursor-right)
- [Moving the cursor left](#b-ecma-48-cursor-cub-moves-cursor-left)
- [Jumping the cursor to a row and column (second form)](#b-ecma-48-cursor-hvp-moves-cursor-to-line-and-column)
- [Jumping the cursor to a column on the same row](#b-ecma-48-cursor-cha-moves-cursor-to-column)
- [Jumping the cursor to a column on the same row (second form)](#b-ecma-48-cursor-hpa-moves-cursor-to-column)
- [Jumping the cursor to a row in the same column](#b-ecma-48-cursor-vpa-moves-cursor-to-line)
- [Moving the cursor to the start of a later row](#b-ecma-48-cursor-cnl-moves-to-start-of-later-line)
- [Moving the cursor to the start of an earlier row](#b-ecma-48-cursor-cpl-moves-to-start-of-earlier-line)
- [Moving the cursor right (second form)](#b-ecma-48-cursor-hpr-moves-cursor-right)
- [Moving the cursor down (second form)](#b-ecma-48-cursor-vpr-moves-cursor-down)
- [Jumping forward several tab stops at once](#b-ecma-48-cursor-cht-moves-to-later-tab-stop)
- [Jumping back to an earlier tab stop](#b-ecma-48-cursor-cbt-moves-to-earlier-tab-stop)

<a id="b-ecma-48-cursor-cup"></a>

##### [Jumping the cursor to a row and column](../ecma-48/cursor/cup/README.md)

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**In practice.** To change the last digit of a spreadsheet total, the program can jump straight to row 14, column 28 and send one digit.

**Expected result.** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Correct result for “Jumping the cursor to a row and column”](../ecma-48/cursor/cup/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-0f53f376d8a8)

<a id="b-ecma-48-cursor-cup-default-parameters"></a>

##### [Leaving out the row or column of a cursor jump](../ecma-48/cursor/cup-default-parameters/README.md)

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**In practice.** A system monitor can start every refresh in the top-left corner with three bytes on a seven-bit connection.

**Expected result.** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Correct result for “Leaving out the row or column of a cursor jump”](../ecma-48/cursor/cup-default-parameters/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 5 tests](ecma-48/_tests-1.md#c-fe2386148702)

<a id="b-ecma-48-cursor-cuu-moves-cursor-up"></a>

##### [Moving the cursor up](../ecma-48/cursor/cuu-moves-cursor-up/README.md)

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**In practice.** A multi-line build display climbs up five rows in one move to rewrite five parallel progress bars in place.

**Expected result.** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Correct result for “Moving the cursor up”](../ecma-48/cursor/cuu-moves-cursor-up/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-c45199e546cc)

<a id="b-ecma-48-cursor-cud-moves-cursor-down"></a>

##### [Moving the cursor down](../ecma-48/cursor/cud-moves-cursor-down/README.md)

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**In practice.** A screen library steps straight down three rows in column 40 with a single cursor-down command when nothing in between needs changing.

**Expected result.** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Correct result for “Moving the cursor down”](../ecma-48/cursor/cud-moves-cursor-down/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-8929e9012000)

<a id="b-ecma-48-cursor-cuf-moves-cursor-right"></a>

##### [Moving the cursor right](../ecma-48/cursor/cuf-moves-cursor-right/README.md)

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**In practice.** When you change the quantity and price on an invoice, the program can skip over the unchanged item description between them.

**Expected result.** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Correct result for “Moving the cursor right”](../ecma-48/cursor/cuf-moves-cursor-right/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-edd6751192c0)

<a id="b-ecma-48-cursor-cub-moves-cursor-left"></a>

##### [Moving the cursor left](../ecma-48/cursor/cub-moves-cursor-left/README.md)

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**In practice.** A shell can take the cursor back over a mistyped file name so you can correct the first letter without retyping the rest.

**Expected result.** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Correct result for “Moving the cursor left”](../ecma-48/cursor/cub-moves-cursor-left/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-37a81077e369)

<a id="b-ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

##### [Jumping the cursor to a row and column (second form)](../ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**In practice.** A viewer opening a saved text drawing may find both forms of the cursor jump in the file. Missing one can put a whole border in the wrong place.

**Expected result.** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Correct result for “Jumping the cursor to a row and column (second form)”](../ecma-48/cursor/hvp-moves-cursor-to-line-and-column/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 5 tests](ecma-48/_tests-1.md#c-e433ca270d4a)

<a id="b-ecma-48-cursor-cha-moves-cursor-to-column"></a>

##### [Jumping the cursor to a column on the same row](../ecma-48/cursor/cha-moves-cursor-to-column/README.md)

A program can move the cursor to a given column while it stays on the same row. Programs that print tables or line up text in columns use it, because they know the column they want but not the row the cursor is on.

**In practice.** A directory listing or build log jumps straight to column 48 on the current row so right-hand timestamps line up regardless of filename length.

**Expected result.** On row 8, A was written after jumping from column 60 to column 30 and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60.

![Correct result for “Jumping the cursor to a column on the same row”](../ecma-48/cursor/cha-moves-cursor-to-column/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-97109a3988ee)

<a id="b-ecma-48-cursor-hpa-moves-cursor-to-column"></a>

##### [Jumping the cursor to a column on the same row (second form)](../ecma-48/cursor/hpa-moves-cursor-to-column/README.md)

The standard has a second code that also moves the cursor to a given column on the same row. Some programs and terminal libraries send this form instead of the first, so a terminal has to understand both.

**In practice.** A print preview can start each amount at the same column, however long its label is.

**Expected result.** On row 8, A was written after jumping from column 60 to column 30 with the second form and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60.

![Correct result for “Jumping the cursor to a column on the same row (second form)”](../ecma-48/cursor/hpa-moves-cursor-to-column/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-6eabb06ac2db)

<a id="b-ecma-48-cursor-vpa-moves-cursor-to-line"></a>

##### [Jumping the cursor to a row in the same column](../ecma-48/cursor/vpa-moves-cursor-to-line/README.md)

A program can move the cursor to a given row while it stays in the same column. Programs that draw vertical bars or columns of figures use it to go to the right row without working out the column again.

**In practice.** A table viewer editing one column of numbers can jump straight to row 18 while keeping its current horizontal column unchanged.

**Expected result.** A was written after jumping from row 20 to row 15 in column 10 and covers the dot there. B was written after a jump with no number given (meaning row 1) from row 20, column 70, and covers the dot at the right of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still on row 20.

![Correct result for “Jumping the cursor to a row in the same column”](../ecma-48/cursor/vpa-moves-cursor-to-line/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-390c6ffac892)

<a id="b-ecma-48-cursor-cnl-moves-to-start-of-later-line"></a>

##### [Moving the cursor to the start of a later row](../ecma-48/cursor/cnl-moves-to-start-of-later-line/README.md)

A program can move the cursor down a given number of rows and back to the left edge in one step. It saves a program from sending two separate moves when it starts a new block of text further down.

**In practice.** A table renderer skips two blank spacer rows and lands at column 1 in a single move before printing the next section.

**Expected result.** A was written after moving 3 rows down from row 5, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 12, column 40, and covers the dot at the start of row 13. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 1". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40.

![Correct result for “Moving the cursor to the start of a later row”](../ecma-48/cursor/cnl-moves-to-start-of-later-line/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-d22154b3ea37)

<a id="b-ecma-48-cursor-cpl-moves-to-start-of-earlier-line"></a>

##### [Moving the cursor to the start of an earlier row](../ecma-48/cursor/cpl-moves-to-start-of-earlier-line/README.md)

A program can move the cursor up a given number of rows and back to the left edge in one step. Programs that redraw a few lines of status output use it to go back to the start of the first of those lines.

**In practice.** A multi-line test runner rewinds four rows and lands at column 1 in one command before rewriting its worker status lines.

**Expected result.** A was written after moving 3 rows up from row 11, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 14, column 40, and covers the dot at the start of row 13. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 1". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40.

![Correct result for “Moving the cursor to the start of an earlier row”](../ecma-48/cursor/cpl-moves-to-start-of-earlier-line/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-6f1aebc8fa3b)

<a id="b-ecma-48-cursor-hpr-moves-cursor-right"></a>

##### [Moving the cursor right (second form)](../ecma-48/cursor/hpr-moves-cursor-right/README.md)

The standard has a second code for moving the cursor a given number of columns to the right on the same row. Some programs send it instead of the usual one, so a terminal has to understand both.

**In practice.** An invoice program can move past the units field to fill in the price without having to know where the row starts.

**Expected result.** On row 8, A was written after moving 20 columns right with the second form from the bar in column 10 and covers the dot in column 30. On row 12, B was written after the same move with no number given (meaning 1 column) and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Correct result for “Moving the cursor right (second form)”](../ecma-48/cursor/hpr-moves-cursor-right/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-e7ac6c32a1be)

<a id="b-ecma-48-cursor-vpr-moves-cursor-down"></a>

##### [Moving the cursor down (second form)](../ecma-48/cursor/vpr-moves-cursor-down/README.md)

The standard has a second code for moving the cursor down a given number of rows in the same column. Some programs send it instead of the usual one, so a terminal has to understand both.

**In practice.** To compare Monday’s sales with Friday’s in the same column, a spreadsheet can move down four rows without calculating Friday’s row number.

**Expected result.** Two letters were written after moving down from row 8 with the second form: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row.

![Correct result for “Moving the cursor down (second form)”](../ecma-48/cursor/vpr-moves-cursor-down/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-5c4ca0557a1c)

<a id="b-ecma-48-cursor-cht-moves-to-later-tab-stop"></a>

##### [Jumping forward several tab stops at once](../ecma-48/cursor/cht-moves-to-later-tab-stop/README.md)

Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor forward over a given number of them in one step, which helps programs that lay text out in tab-aligned columns skip empty columns.

**In practice.** A table formatter can reach the fourth field from the first in one move, even if the three intervening gaps have different widths.

**Expected result.** Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 3 stops forward from column 1 and covers the dot under the stop at column 30. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 1 and covers the dot under the stop at column 10. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands under another stop or at the left edge.

![Correct result for “Jumping forward several tab stops at once”](../ecma-48/cursor/cht-moves-to-later-tab-stop/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-cc9f0228233c)

<a id="b-ecma-48-cursor-cbt-moves-to-earlier-tab-stop"></a>

##### [Jumping back to an earlier tab stop](../ecma-48/cursor/cbt-moves-to-earlier-tab-stop/README.md)

Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor backwards to an earlier stop, which form-filling programs use when you move back to the previous field with Shift+Tab.

**In practice.** When you press Shift-Tab on a data-entry screen, the form program sends one backward-tab command to jump the cursor to the previous field boundary.

**Expected result.** Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 2 stops back from column 55 and covers the dot under the stop at column 40. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 35 and covers the dot under the stop at column 30. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jump goes wrong, a dot stays visible and its letter lands under another stop or stays where the jump started.

![Correct result for “Jumping back to an earlier tab stop”](../ecma-48/cursor/cbt-moves-to-earlier-tab-stop/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-5da462bea1ab)

<a id="from-ecma-48-area-edit"></a>

#### Editing

- [Opening a gap in a row](#b-ecma-48-edit-ich-inserts-blank-characters)
- [Deleting characters from a row](#b-ecma-48-edit-dch-deletes-characters)
- [Inserting blank rows](#b-ecma-48-edit-il-inserts-blank-lines)
- [Deleting rows](#b-ecma-48-edit-dl-deletes-lines)
- [Typing in insert mode](#b-ecma-48-edit-irm-inserts-written-characters)

<a id="b-ecma-48-edit-ich-inserts-blank-characters"></a>

##### [Opening a gap in a row](../ecma-48/edit/ich-inserts-blank-characters/README.md)

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**In practice.** An editor opens a six-column blank gap at the cursor in one step before writing a six-letter word into the middle of an existing line.

**Expected result.** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Correct result for “Opening a gap in a row”](../ecma-48/edit/ich-inserts-blank-characters/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-3f96e2fd5728)

<a id="b-ecma-48-edit-dch-deletes-characters"></a>

##### [Deleting characters from a row](../ecma-48/edit/dch-deletes-characters/README.md)

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**In practice.** When you delete a letter midway through a 70-character command, the shell sends one delete-character code so the terminal pulls the tail left without re-sending it.

**Expected result.** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Correct result for “Deleting characters from a row”](../ecma-48/edit/dch-deletes-characters/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-dbed14ac45aa)

<a id="b-ecma-48-edit-il-inserts-blank-lines"></a>

##### [Inserting blank rows](../ecma-48/edit/il-inserts-blank-lines/README.md)

A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below.

**In practice.** When you split a paragraph, an editor can ask the terminal to make room for the new line. It only has to send the text that changed.

**Expected result.** Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height.

![Correct result for “Inserting blank rows”](../ecma-48/edit/il-inserts-blank-lines/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-ec2e664e31e0)

<a id="b-ecma-48-edit-dl-deletes-lines"></a>

##### [Deleting rows](../ecma-48/edit/dl-deletes-lines/README.md)

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**In practice.** Cutting a line in an editor sends one delete-line command to pull lower rows up, leaving only the single newly exposed bottom line to transmit.

**Expected result.** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Correct result for “Deleting rows”](../ecma-48/edit/dl-deletes-lines/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-c7bdceb45172)

<a id="b-ecma-48-edit-irm-inserts-written-characters"></a>

##### [Typing in insert mode](../ecma-48/edit/irm-inserts-written-characters/README.md)

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**In practice.** On a slow line, the difference can be an entire sentence. Inserting a missing ASCII letter takes just one byte once insert mode is on.

**Expected result.** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Correct result for “Typing in insert mode”](../ecma-48/edit/irm-inserts-written-characters/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-bf01e51aa654)

<a id="from-ecma-48-area-erase"></a>

#### Erasing

- [Erasing from the cursor to the end of the screen](#b-ecma-48-erase-ed-zero-erases-to-end-of-screen)
- [Erasing from the top of the screen to the cursor](#b-ecma-48-erase-ed-one-erases-from-start-of-screen)
- [Clearing the whole screen](#b-ecma-48-erase-ed-two-erases-whole-screen)
- [Erasing from the cursor to the end of the row](#b-ecma-48-erase-el-zero-erases-to-end-of-line)
- [Erasing from the start of the row to the cursor](#b-ecma-48-erase-el-one-erases-from-start-of-line)
- [Erasing the whole row](#b-ecma-48-erase-el-two-erases-whole-line)
- [Blanking out a few characters](#b-ecma-48-erase-ech-erases-characters-at-cursor)

<a id="b-ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

##### [Erasing from the cursor to the end of the screen](../ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**In practice.** When you dismiss a list of possible completions, the shell can remove all the suggestions below the prompt in one go.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Correct result for “Erasing from the cursor to the end of the screen”](../ecma-48/erase/ed-zero-erases-to-end-of-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-f1a52ca03473)

<a id="b-ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

##### [Erasing from the top of the screen to the cursor](../ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**In practice.** A chat program can clear the conversation without losing a half-written message on row 24. It starts the erase at the last column of row 23.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Correct result for “Erasing from the top of the screen to the cursor”](../ecma-48/erase/ed-one-erases-from-start-of-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-c87556c4c38f)

<a id="b-ecma-48-erase-ed-two-erases-whole-screen"></a>

##### [Clearing the whole screen](../ecma-48/erase/ed-two-erases-whole-screen/README.md)

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**In practice.** A repeating status monitor wipes the whole screen every two seconds before drawing a fresh snapshot of system figures.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Correct result for “Clearing the whole screen”](../ecma-48/erase/ed-two-erases-whole-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-2feec50f7c94)

<a id="b-ecma-48-erase-el-zero-erases-to-end-of-line"></a>

##### [Erasing from the cursor to the end of the row](../ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**In practice.** Recalling a short command over a longer one in shell history prints the short command and erases to the end of the row so leftover letters vanish.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Correct result for “Erasing from the cursor to the end of the row”](../ecma-48/erase/el-zero-erases-to-end-of-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-6c5fbb37cdfb)

<a id="b-ecma-48-erase-el-one-erases-from-start-of-line"></a>

##### [Erasing from the start of the row to the cursor](../ecma-48/erase/el-one-erases-from-start-of-line/README.md)

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**In practice.** A time-stamped log can hide the time by erasing back to the start of the row from the last digit. The message stays in place.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Correct result for “Erasing from the start of the row to the cursor”](../ecma-48/erase/el-one-erases-from-start-of-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-debfad6e3532)

<a id="b-ecma-48-erase-el-two-erases-whole-line"></a>

##### [Erasing the whole row](../ecma-48/erase/el-two-erases-whole-line/README.md)

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**In practice.** An installer wipes an entire temporary spinner row clean and returns to column 1 before printing a permanent completion line.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Correct result for “Erasing the whole row”](../ecma-48/erase/el-two-erases-whole-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-dd9a07b68140)

<a id="b-ecma-48-erase-ech-erases-characters-at-cursor"></a>

##### [Blanking out a few characters](../ecma-48/erase/ech-erases-characters-at-cursor/README.md)

A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it.

**In practice.** A form screen blanks an eight-character postcode field in place while leaving the vertical box border in column 9 untouched.

**Expected result.** Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left.

![Correct result for “Blanking out a few characters”](../ecma-48/erase/ech-erases-characters-at-cursor/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-4dcce9791ce3)

<a id="from-ecma-48-area-reports"></a>

#### Reports

- [Asking the terminal where the cursor is](#b-ecma-48-reports-cpr-reply)
- [Asking the terminal what kind of device it is](#b-ecma-48-reports-da-request-answered)
- [Asking the terminal whether it is working](#b-ecma-48-reports-dsr-five-answered-with-status)

<a id="b-ecma-48-reports-cpr-reply"></a>

##### [Asking the terminal where the cursor is](../ecma-48/reports/cpr-reply/README.md)

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**In practice.** Before printing a fresh prompt, a shell asks where the cursor sits so a column past 1 reveals a previous command whose output lacked a final newline.

**Expected result.** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Correct result for “Asking the terminal where the cursor is”](../ecma-48/reports/cpr-reply/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](ecma-48/_tests-1.md#c-1b369e36860f)

<a id="b-ecma-48-reports-da-request-answered"></a>

##### [Asking the terminal what kind of device it is](../ecma-48/reports/da-request-answered/README.md)

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**In practice.** A program can follow an optional query with an identity request. When the identity reply arrives, it knows it can stop waiting for the earlier answer.

**Expected result.** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Correct result for “Asking the terminal what kind of device it is”](../ecma-48/reports/da-request-answered/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-1f00584f0828)

<a id="b-ecma-48-reports-dsr-five-answered-with-status"></a>

##### [Asking the terminal whether it is working](../ecma-48/reports/dsr-five-answered-with-status/README.md)

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**In practice.** A host can check a serial terminal before sending a login screen. If the reply reports a fault, the host can alert the operator.

**Expected result.** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Correct result for “Asking the terminal whether it is working”](../ecma-48/reports/dsr-five-answered-with-status/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-1cc7655397eb)

<a id="from-ecma-48-area-scroll"></a>

#### Scrolling

- [Scrolling the screen content up](#b-ecma-48-scroll-su-moves-content-up)
- [Scrolling the screen content down](#b-ecma-48-scroll-sd-moves-content-down)
- [Scrolling the content leaves the cursor where it was](#b-ecma-48-scroll-su-sd-leave-cursor-in-place)
- [Going to the start of the next row in one step](#b-ecma-48-scroll-nel-moves-to-start-of-next-line)
- [Stepping the cursor up one row](#b-ecma-48-scroll-ri-moves-cursor-up-one-line)

<a id="b-ecma-48-scroll-su-moves-content-up"></a>

##### [Scrolling the screen content up](../ecma-48/scroll/su-moves-content-up/README.md)

A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. Programs that show a scrolling log or chat in part of the screen use it to make room for new lines without moving the cursor.

**In practice.** Paging forward twelve lines in an editor slides existing screen rows up twelve places in one command so only the bottom twelve rows need drawing.

**Expected result.** Four lines, each saying which row it was written on (rows 10, 12, 14 and 24), were written and the screen content was then moved up 3 rows. Each line now sits 3 rows higher, next to a marker on its right that names the row it is on: row 7, 9, 11 and 21. Rows 22 to 24 are new and empty. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll in the wrong direction or by the wrong amount leaves them next to blank space.

![Correct result for “Scrolling the screen content up”](../ecma-48/scroll/su-moves-content-up/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-1375eadc1909)

<a id="b-ecma-48-scroll-sd-moves-content-down"></a>

##### [Scrolling the screen content down](../ecma-48/scroll/sd-moves-content-down/README.md)

A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. Pagers and editors use it when you scroll back towards the start of a file, so that only the new top rows have to be drawn.

**In practice.** Rolling a scroll wheel upwards by three lines tells the editor to shift screen rows down three places in one command and fill in the top three lines.

**Expected result.** Four lines, each saying which row it was written on (rows 5, 7, 9 and 23), were written and the screen content was then moved down 3 rows. The first three lines now sit 3 rows lower, next to markers on their right naming rows 8, 10 and 12; the line written on row 23 was pushed off the bottom and is gone. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll the wrong way or by the wrong amount leaves them next to blank space.

![Correct result for “Scrolling the screen content down”](../ecma-48/scroll/sd-moves-content-down/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-debf8bdd56f7)

<a id="b-ecma-48-scroll-su-sd-leave-cursor-in-place"></a>

##### [Scrolling the content leaves the cursor where it was](../ecma-48/scroll/su-sd-leave-cursor-in-place/README.md)

When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. Programs rely on this to keep writing at the place they expect after scrolling part of the display.

**In practice.** A log viewer can leave the cursor at the bottom left and scroll up one row. It is already in position to write the next entry.

**Expected result.** The cursor was put on row 12, column 40, the content was moved up 5 rows, and the terminal was asked where the cursor is: the line "Terminal answered:" matches "Correct answer: row 12, column 40". Then the content was moved up 3 and down 3 rows and an X was written at the cursor; the X sits between the brackets, which were drawn afterwards around row 12, column 40. When the scroll drags the cursor along, the answer names another row and the X lands above or below the brackets.

![Correct result for “Scrolling the content leaves the cursor where it was”](../ecma-48/scroll/su-sd-leave-cursor-in-place/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-41b09dc070bb)

<a id="b-ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

##### [Going to the start of the next row in one step](../ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**In practice.** A program displaying one record per line can finish each record with a single control. The next record starts against the left margin.

**Expected result.** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Correct result for “Going to the start of the next row in one step”](../ecma-48/scroll/nel-moves-to-start-of-next-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-6eb10d8a6a3c)

<a id="b-ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

##### [Stepping the cursor up one row](../ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**In practice.** An editor can revisit the line above without knowing its row number. At the top margin the same command makes room for an earlier line.

**Expected result.** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Correct result for “Stepping the cursor up one row”](../ecma-48/scroll/ri-moves-cursor-up-one-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-aeb2d43a9522)

<a id="from-ecma-48-area-sgr"></a>

#### Text styles

- [Bold text](#b-ecma-48-sgr-sgr-one-selects-bold)
- [Underlined text](#b-ecma-48-sgr-sgr-four-selects-underline)
- [Blinking text](#b-ecma-48-sgr-sgr-five-selects-blink)
- [Reverse-video text](#b-ecma-48-sgr-sgr-seven-selects-negative-image)
- [Switching all text styles off at once](#b-ecma-48-sgr-sgr-zero-cancels-all-renditions)
- [Switching one text style off](#b-ecma-48-sgr-sgr-cancel-codes-clear-one-rendition)

<a id="b-ecma-48-sgr-sgr-one-selects-bold"></a>

##### [Bold text](../ecma-48/sgr/sgr-one-selects-bold/README.md)

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**In practice.** A manual page turns bold on for section headings and command flags so key terms stand out on monochrome and colour screens alike.

**Expected result.** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Correct result for “Bold text”](../ecma-48/sgr/sgr-one-selects-bold/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-df6506743ea3)

<a id="b-ecma-48-sgr-sgr-four-selects-underline"></a>

##### [Underlined text](../ecma-48/sgr/sgr-four-selects-underline/README.md)

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**In practice.** A compiler diagnostic underlines the offending variable name directly inside the quoted line of source code.

**Expected result.** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Correct result for “Underlined text”](../ecma-48/sgr/sgr-four-selects-underline/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-e14e494d72dc)

<a id="b-ecma-48-sgr-sgr-five-selects-blink"></a>

##### [Blinking text](../ecma-48/sgr/sgr-five-selects-blink/README.md)

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**In practice.** A control panel can flash a pump number until the operator acknowledges the fault. The number then stays visible while the pump is out of service.

**Expected result.** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Correct result for “Blinking text”](../ecma-48/sgr/sgr-five-selects-blink/exemplar.gif)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-f2644fed726f)

<a id="b-ecma-48-sgr-sgr-seven-selects-negative-image"></a>

##### [Reverse-video text](../ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**In practice.** A file viewer can highlight a search result by exchanging the text and background colours, even on a display with only two colours.

**Expected result.** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Correct result for “Reverse-video text”](../ecma-48/sgr/sgr-seven-selects-negative-image/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-41b4d5629d78)

<a id="b-ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

##### [Switching all text styles off at once](../ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**In practice.** A shell ends every coloured prompt with a full style reset so commands you type afterwards appear in plain default text.

**Expected result.** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Correct result for “Switching all text styles off at once”](../ecma-48/sgr/sgr-zero-cancels-all-renditions/exemplar.gif)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-66c01ab23aa2)

<a id="b-ecma-48-sgr-sgr-cancel-codes-clear-one-rendition"></a>

##### [Switching one text style off](../ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)

A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over.

**In practice.** Inside a bold heading, a document viewer can underline one linked phrase and switch off the underline alone while keeping the rest of the heading bold.

**Expected result.** Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain.

![Correct result for “Switching one text style off”](../ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/exemplar.gif)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 5 tests](ecma-48/_tests-1.md#c-6b26cd819e55)

<a id="from-ecma-48-area-tabs"></a>

#### Tab stops

- [Setting a tab stop](#b-ecma-48-tabs-hts-sets-tab-stop)
- [Removing one tab stop](#b-ecma-48-tabs-tbc-zero-clears-stop-at-cursor)
- [Removing one tab stop with the short form](#b-ecma-48-tabs-tbc-no-parameter-means-zero)
- [Removing all tab stops](#b-ecma-48-tabs-tbc-three-clears-all-stops)

<a id="b-ecma-48-tabs-hts-sets-tab-stop"></a>

##### [Setting a tab stop](../ecma-48/tabs/hts-sets-tab-stop/README.md)

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**In practice.** A tab-setup command steps across the row and plants a tab stop every four columns so tab-indented source files line up at four-space intervals.

**Expected result.** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Correct result for “Setting a tab stop”](../ecma-48/tabs/hts-sets-tab-stop/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](ecma-48/_tests-1.md#c-619ffb7cae51)

<a id="b-ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

##### [Removing one tab stop](../ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**In practice.** A report viewer merging two adjacent columns moves to the dividing tab stop and clears that single stop while leaving every other column stop intact.

**Expected result.** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Correct result for “Removing one tab stop”](../ecma-48/tabs/tbc-zero-clears-stop-at-cursor/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-6eca0095b912)

<a id="b-ecma-48-tabs-tbc-no-parameter-means-zero"></a>

##### [Removing one tab stop with the short form](../ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**In practice.** A formatter that leaves out the optional number can remove a single unwanted tab stop without losing the layout of the remaining columns.

**Expected result.** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Correct result for “Removing one tab stop with the short form”](../ecma-48/tabs/tbc-no-parameter-means-zero/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-cedce7a77e60)

<a id="b-ecma-48-tabs-tbc-three-clears-all-stops"></a>

##### [Removing all tab stops](../ecma-48/tabs/tbc-three-clears-all-stops/README.md)

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**In practice.** Before setting custom column widths for a table, a formatter clears all existing eight-column stops in one command so old stops cannot snag tabs.

**Expected result.** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Correct result for “Removing all tab stops”](../ecma-48/tabs/tbc-three-clears-all-stops/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](ecma-48/_tests-1.md#c-d11a1e778636)

<a id="results"></a>

## Results

**[Compare individual tests](ecma-48/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](ecma-48/alacritty.md) | [134/142](ecma-48/alacritty.md) | [8](ecma-48/alacritty.md#tests-failed) | 0 | 0 | 0 |
| [common-term (cross-check)](ecma-48/common-term.md) | [142/142](ecma-48/common-term.md) | 0 | 0 | 0 | 0 |
| [contour](ecma-48/contour.md) | [142/142](ecma-48/contour.md) | 0 | 0 | 0 | 0 |
| [foot](ecma-48/foot.md) | [142/142](ecma-48/foot.md) | 0 | 0 | 0 | 0 |
| [Ghostty](ecma-48/ghostty.md) | [142/142](ecma-48/ghostty.md) | 0 | 0 | 0 | 0 |
| [libghostty-vt (engine)](ecma-48/ghostty-vt.md) | [140/142](ecma-48/ghostty-vt.md) | [2](ecma-48/ghostty-vt.md#tests-failed) | 0 | 0 | 0 |
| [kitty](ecma-48/kitty.md) | [137/142](ecma-48/kitty.md) | [5](ecma-48/kitty.md#tests-failed) | 0 | 0 | 0 |
| [rio](ecma-48/rio.md) | [132/142](ecma-48/rio.md) | 0 | 0 | [10](ecma-48/rio.md#tests-inconclusive) | 0 |
| [st](ecma-48/st.md) | [142/142](ecma-48/st.md) | 0 | 0 | 0 | 0 |
| [VT100 (emulated)](ecma-48/terminal-simulator-vt100.md) | [75/142](ecma-48/terminal-simulator-vt100.md) | [64](ecma-48/terminal-simulator-vt100.md#tests-failed) | 0 | 0 | [3](ecma-48/terminal-simulator-vt100.md#tests-blocked) |
| [tmux in xterm](ecma-48/tmux-in-xterm.md) | [133/142](ecma-48/tmux-in-xterm.md) | [9](ecma-48/tmux-in-xterm.md#tests-failed) | 0 | 0 | 0 |
| [rxvt-unicode](ecma-48/urxvt.md) | [142/142](ecma-48/urxvt.md) | 0 | 0 | 0 | 0 |
| [WezTerm](ecma-48/wezterm.md) | [142/142](ecma-48/wezterm.md) | 0 | 0 | 0 | 0 |
| [WezTerm (kitty keys)](ecma-48/wezterm-kitty-keyboard.md) | [142/142](ecma-48/wezterm-kitty-keyboard.md) | 0 | 0 | 0 | 0 |
| [xterm](ecma-48/xterm.md) | [142/142](ecma-48/xterm.md) | 0 | 0 | 0 | 0 |
| [xterm VT102](ecma-48/xterm-102.md) | [142/142](ecma-48/xterm-102.md) | 0 | 0 | 0 | 0 |
| [xterm VT220](ecma-48/xterm-220.md) | [142/142](ecma-48/xterm-220.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](ecma-48/xterm-220-8bit.md) | [142/142](ecma-48/xterm-220-8bit.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (German)](ecma-48/xterm-220-nrcs.md) | [142/142](ecma-48/xterm-220-nrcs.md) | 0 | 0 | 0 | 0 |
| [xterm VT220 (UDK)](ecma-48/xterm-220-udk.md) | [142/142](ecma-48/xterm-220-udk.md) | 0 | 0 | 0 | 0 |
| [xterm VT320](ecma-48/xterm-320.md) | [142/142](ecma-48/xterm-320.md) | 0 | 0 | 0 | 0 |
| [xterm VT420](ecma-48/xterm-420.md) | [142/142](ecma-48/xterm-420.md) | 0 | 0 | 0 | 0 |
| [xterm VT520](ecma-48/xterm-520.md) | [142/142](ecma-48/xterm-520.md) | 0 | 0 | 0 | 0 |
| [xterm VT525](ecma-48/xterm-525.md) | [142/142](ecma-48/xterm-525.md) | 0 | 0 | 0 | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the ECMA-48 Control Functions for Coded Character Sets (5th edition) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). Every cell comes from that column's own scorecard; nothing is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/ecma-48.card.md) | [common-term · cross-checks only](../../results/common-term/ecma-48.card.md) | [contour](../../results/contour/ecma-48.card.md) | [foot](../../results/foot/ecma-48.card.md) | [Ghostty](../../results/ghostty/ecma-48.card.md) | [libghostty-vt](../../results/ghostty-vt/ecma-48.card.md) | [kitty](../../results/kitty/ecma-48.card.md) | [rio](../../results/rio/ecma-48.card.md) | [st](../../results/st/ecma-48.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/ecma-48.card.md) | [tmux in xterm](../../results/tmux-in-xterm/ecma-48.card.md) | [rxvt-unicode](../../results/urxvt/ecma-48.card.md) | [WezTerm](../../results/wezterm/ecma-48.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/ecma-48.card.md) | [xterm](../../results/xterm/ecma-48.card.md) | [xterm VT102](../../results/xterm-102/ecma-48.card.md) | [xterm VT220](../../results/xterm-220/ecma-48.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/ecma-48.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/ecma-48.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/ecma-48.card.md) | [xterm VT320](../../results/xterm-320/ecma-48.card.md) | [xterm VT420](../../results/xterm-420/ecma-48.card.md) | [xterm VT520](../../results/xterm-520/ecma-48.card.md) | [xterm VT525](../../results/xterm-525/ecma-48.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Moving back one character](../ecma-48/controls/bs-moves-back-one-position/README.md) <sub>`ecma-48/controls/bs-moves-back-one-position`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/contour/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/foot/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/rio/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-controls-bs-moves-back-one-position) |
| [Returning to the start of a line](../ecma-48/controls/cr-moves-to-line-home/README.md) <sub>`ecma-48/controls/cr-moves-to-line-home`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/contour/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/foot/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/rio/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-controls-cr-moves-to-line-home) |
| [Moving down without returning left](../ecma-48/controls/lf-moves-to-following-line/README.md) <sub>`ecma-48/controls/lf-moves-to-following-line`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/contour/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/foot/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/rio/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-controls-lf-moves-to-following-line) |
| [Keeping the column during a vertical tab](../ecma-48/controls/vt-preserves-character-position/README.md) <sub>`ecma-48/controls/vt-preserves-character-position`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/contour/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/foot/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/rio/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-controls-vt-preserves-character-position) |
| [Keeping the column during a form feed](../ecma-48/controls/ff-preserves-character-position/README.md) <sub>`ecma-48/controls/ff-preserves-character-position`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/contour/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/foot/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/rio/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-controls-ff-preserves-character-position) |
| [Jumping the cursor to a row and column](../ecma-48/cursor/cup/README.md) <sub>`ecma-48/cursor/cup`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/st/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cup) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-cup) |
| [Leaving out the row or column of a cursor jump](../ecma-48/cursor/cup-default-parameters/README.md) <sub>`ecma-48/cursor/cup-default-parameters`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-cup-default-parameters) |
| [Moving the cursor up](../ecma-48/cursor/cuu-moves-cursor-up/README.md) <sub>`ecma-48/cursor/cuu-moves-cursor-up`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-cuu-moves-cursor-up) |
| [Moving the cursor down](../ecma-48/cursor/cud-moves-cursor-down/README.md) <sub>`ecma-48/cursor/cud-moves-cursor-down`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-cud-moves-cursor-down) |
| [Moving the cursor right](../ecma-48/cursor/cuf-moves-cursor-right/README.md) <sub>`ecma-48/cursor/cuf-moves-cursor-right`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-cuf-moves-cursor-right) |
| [Moving the cursor left](../ecma-48/cursor/cub-moves-cursor-left/README.md) <sub>`ecma-48/cursor/cub-moves-cursor-left`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-cub-moves-cursor-left) |
| [Jumping the cursor to a row and column (second form)](../ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md) <sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) |
| [Jumping the cursor to a column on the same row](../ecma-48/cursor/cha-moves-cursor-to-column/README.md) <sub>`ecma-48/cursor/cha-moves-cursor-to-column`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/st/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-cha-moves-cursor-to-column) |
| [Jumping the cursor to a column on the same row (second form)](../ecma-48/cursor/hpa-moves-cursor-to-column/README.md) <sub>`ecma-48/cursor/hpa-moves-cursor-to-column`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/st/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-hpa-moves-cursor-to-column) |
| [Jumping the cursor to a row in the same column](../ecma-48/cursor/vpa-moves-cursor-to-line/README.md) <sub>`ecma-48/cursor/vpa-moves-cursor-to-line`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/st/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-vpa-moves-cursor-to-line) |
| [Moving the cursor to the start of a later row](../ecma-48/cursor/cnl-moves-to-start-of-later-line/README.md) <sub>`ecma-48/cursor/cnl-moves-to-start-of-later-line`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/st/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-cnl-moves-to-start-of-later-line) |
| [Moving the cursor to the start of an earlier row](../ecma-48/cursor/cpl-moves-to-start-of-earlier-line/README.md) <sub>`ecma-48/cursor/cpl-moves-to-start-of-earlier-line`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/st/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) |
| [Moving the cursor right (second form)](../ecma-48/cursor/hpr-moves-cursor-right/README.md) <sub>`ecma-48/cursor/hpr-moves-cursor-right`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/st/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [❌](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-hpr-moves-cursor-right) |
| [Moving the cursor down (second form)](../ecma-48/cursor/vpr-moves-cursor-down/README.md) <sub>`ecma-48/cursor/vpr-moves-cursor-down`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/st/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [❌](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-vpr-moves-cursor-down) |
| [Jumping forward several tab stops at once](../ecma-48/cursor/cht-moves-to-later-tab-stop/README.md) <sub>`ecma-48/cursor/cht-moves-to-later-tab-stop`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/st/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [❌](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-cht-moves-to-later-tab-stop) |
| [Jumping back to an earlier tab stop](../ecma-48/cursor/cbt-moves-to-earlier-tab-stop/README.md) <sub>`ecma-48/cursor/cbt-moves-to-earlier-tab-stop`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/contour/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/foot/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/rio/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/st/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) |
| [Opening a gap in a row](../ecma-48/edit/ich-inserts-blank-characters/README.md) <sub>`ecma-48/edit/ich-inserts-blank-characters`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/contour/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/foot/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/rio/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/st/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-edit-ich-inserts-blank-characters) |
| [Deleting characters from a row](../ecma-48/edit/dch-deletes-characters/README.md) <sub>`ecma-48/edit/dch-deletes-characters`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/contour/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/foot/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/rio/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) |  | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-edit-dch-deletes-characters) |
| [Inserting blank rows](../ecma-48/edit/il-inserts-blank-lines/README.md) <sub>`ecma-48/edit/il-inserts-blank-lines`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/contour/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/foot/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/rio/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) |  | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-edit-il-inserts-blank-lines) |
| [Deleting rows](../ecma-48/edit/dl-deletes-lines/README.md) <sub>`ecma-48/edit/dl-deletes-lines`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/contour/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/foot/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/rio/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) |  | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-edit-dl-deletes-lines) |
| [Typing in insert mode](../ecma-48/edit/irm-inserts-written-characters/README.md) <sub>`ecma-48/edit/irm-inserts-written-characters`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/contour/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/foot/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/rio/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) |  | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-edit-irm-inserts-written-characters) |
| [Erasing from the cursor to the end of the screen](../ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md) <sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/contour/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/foot/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/rio/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) |
| [Erasing from the top of the screen to the cursor](../ecma-48/erase/ed-one-erases-from-start-of-screen/README.md) <sub>`ecma-48/erase/ed-one-erases-from-start-of-screen`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/contour/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/foot/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/rio/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) |
| [Clearing the whole screen](../ecma-48/erase/ed-two-erases-whole-screen/README.md) <sub>`ecma-48/erase/ed-two-erases-whole-screen`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/contour/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/foot/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/rio/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-erase-ed-two-erases-whole-screen) |
| [Erasing from the cursor to the end of the row](../ecma-48/erase/el-zero-erases-to-end-of-line/README.md) <sub>`ecma-48/erase/el-zero-erases-to-end-of-line`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/contour/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/foot/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/rio/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) |
| [Erasing from the start of the row to the cursor](../ecma-48/erase/el-one-erases-from-start-of-line/README.md) <sub>`ecma-48/erase/el-one-erases-from-start-of-line`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/contour/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/foot/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/rio/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-erase-el-one-erases-from-start-of-line) |
| [Erasing the whole row](../ecma-48/erase/el-two-erases-whole-line/README.md) <sub>`ecma-48/erase/el-two-erases-whole-line`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/contour/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/foot/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/rio/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-erase-el-two-erases-whole-line) |
| [Blanking out a few characters](../ecma-48/erase/ech-erases-characters-at-cursor/README.md) <sub>`ecma-48/erase/ech-erases-characters-at-cursor`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/contour/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/foot/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/rio/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/st/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-erase-ech-erases-characters-at-cursor) |
| [Asking the terminal where the cursor is](../ecma-48/reports/cpr-reply/README.md) <sub>`ecma-48/reports/cpr-reply`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/contour/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/foot/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/rio/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/st/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-reports-cpr-reply) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-reports-cpr-reply) |
| [Asking the terminal what kind of device it is](../ecma-48/reports/da-request-answered/README.md) <sub>`ecma-48/reports/da-request-answered`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/contour/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/foot/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/rio/ecma-48.card.md#ecma-48-reports-da-request-answered) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-reports-da-request-answered) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-reports-da-request-answered) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-reports-da-request-answered) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-reports-da-request-answered) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-reports-da-request-answered) |
| [Asking the terminal whether it is working](../ecma-48/reports/dsr-five-answered-with-status/README.md) <sub>`ecma-48/reports/dsr-five-answered-with-status`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/contour/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/foot/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/rio/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-reports-dsr-five-answered-with-status) |
| [Scrolling the screen content up](../ecma-48/scroll/su-moves-content-up/README.md) <sub>`ecma-48/scroll/su-moves-content-up`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/contour/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/foot/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/rio/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/st/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-scroll-su-moves-content-up) |
| [Scrolling the screen content down](../ecma-48/scroll/sd-moves-content-down/README.md) <sub>`ecma-48/scroll/sd-moves-content-down`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/contour/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/foot/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/rio/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/st/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-scroll-sd-moves-content-down) |
| [Scrolling the content leaves the cursor where it was](../ecma-48/scroll/su-sd-leave-cursor-in-place/README.md) <sub>`ecma-48/scroll/su-sd-leave-cursor-in-place`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/contour/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/foot/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/rio/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/st/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [❔ blocked by another check](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-scroll-su-sd-leave-cursor-in-place) |
| [Going to the start of the next row in one step](../ecma-48/scroll/nel-moves-to-start-of-next-line/README.md) <sub>`ecma-48/scroll/nel-moves-to-start-of-next-line`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/contour/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/foot/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/rio/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) |
| [Stepping the cursor up one row](../ecma-48/scroll/ri-moves-cursor-up-one-line/README.md) <sub>`ecma-48/scroll/ri-moves-cursor-up-one-line`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/contour/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/foot/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/rio/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) |
| [Bold text](../ecma-48/sgr/sgr-one-selects-bold/README.md) <sub>`ecma-48/sgr/sgr-one-selects-bold`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/contour/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/foot/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [❌](../../results/kitty/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/rio/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) |  | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-sgr-sgr-one-selects-bold) |
| [Underlined text](../ecma-48/sgr/sgr-four-selects-underline/README.md) <sub>`ecma-48/sgr/sgr-four-selects-underline`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/contour/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/foot/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/rio/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) |  | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-sgr-sgr-four-selects-underline) |
| [Blinking text](../ecma-48/sgr/sgr-five-selects-blink/README.md) <sub>`ecma-48/sgr/sgr-five-selects-blink`</sub> | [❌](../../results/alacritty/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/contour/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/foot/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [❔ not checked yet](../../results/rio/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) |  | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [❔ not every required step measured](../../results/xterm/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-sgr-sgr-five-selects-blink) |
| [Reverse-video text](../ecma-48/sgr/sgr-seven-selects-negative-image/README.md) <sub>`ecma-48/sgr/sgr-seven-selects-negative-image`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/contour/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/foot/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/rio/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) |
| [Switching all text styles off at once](../ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md) <sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions`</sub> | [❌](../../results/alacritty/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/contour/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/foot/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [❔ not checked yet](../../results/rio/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) |  | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) |
| [Switching one text style off](../ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md) <sub>`ecma-48/sgr/sgr-cancel-codes-clear-one-rendition`</sub> | [❌](../../results/alacritty/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/contour/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/foot/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [❌](../../results/kitty/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [❔ not checked yet](../../results/rio/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/st/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [❌](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) |
| [Setting a tab stop](../ecma-48/tabs/hts-sets-tab-stop/README.md) <sub>`ecma-48/tabs/hts-sets-tab-stop`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/contour/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/foot/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/rio/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/st/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/urxvt/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-220-8bit/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-tabs-hts-sets-tab-stop) |
| [Removing one tab stop](../ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md) <sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/contour/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/foot/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/rio/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) |
| [Removing one tab stop with the short form](../ecma-48/tabs/tbc-no-parameter-means-zero/README.md) <sub>`ecma-48/tabs/tbc-no-parameter-means-zero`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/contour/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/foot/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [❌](../../results/ghostty-vt/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/rio/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) |
| [Removing all tab stops](../ecma-48/tabs/tbc-three-clears-all-stops/README.md) <sub>`ecma-48/tabs/tbc-three-clears-all-stops`</sub> | [✅](../../results/alacritty/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/common-term/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/contour/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/foot/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/ghostty/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/ghostty-vt/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/kitty/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/rio/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) |  | [✅](../../results/terminal-simulator-vt100/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/tmux-in-xterm/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) |  | [✅](../../results/wezterm/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/wezterm-kitty-keyboard/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) |  | [✅](../../results/xterm-102/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/xterm-220/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) |  | [✅](../../results/xterm-220-nrcs/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/xterm-220-udk/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/xterm-320/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/xterm-420/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/xterm-520/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) | [✅](../../results/xterm-525/ecma-48.card.md#ecma-48-tabs-tbc-three-clears-all-stops) |
| gave a definite result | 51 of 51 | 51 of 51 | 51 of 51 | 51 of 51 | 51 of 51 | 51 of 51 | 51 of 51 | 48 of 51 | 18 of 51 | 50 of 51 | 51 of 51 | 23 of 51 | 51 of 51 | 51 of 51 | 12 of 51 | 51 of 51 | 51 of 51 | 15 of 51 | 51 of 51 | 51 of 51 | 51 of 51 | 51 of 51 | 51 of 51 | 51 of 51 |

See also: [the behaviours of ECMA-48 Control Functions for Coded Character Sets (5th edition)](../README.md#ecma-48) · [overview](../../README.md) · [test coverage](../coverage.md)

</details>
