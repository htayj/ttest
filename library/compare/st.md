# st (suckless simple terminal)

[About](#about) · [Behaviours](#behaviours) · [Results for 24 terminals](#results)

<a id="about"></a>

## About

The suckless project’s st is a small terminal emulator for the X Window System. These tests cover the subset of VT100 and VT102 behaviour that the scorecard uses for st.

### History

The st source grew out of Aurélien Aptel’s bt terminal. Its authors wanted a small C program that was easy to read and change. Users can edit the configuration header and recompile to change fonts, colours and shortcuts.

### Why it matters

A terminal emulator can support a full-screen editor without reproducing every feature of the hardware it descends from. The st profile leaves out VT52 mode, switching between 80 and 132 columns, and double-size lettering.

### In use today

An editor still needs to know whether moving the cursor can scroll the page and what happens after the last column fills. Those are among the behaviours compared here.

### References

- [st home page](https://st.suckless.org/)
- [st README](https://git.suckless.org/st/file/README.html)

<a id="behaviours"></a>

## Tested behaviours

The tests cover 109 behaviours. Captures come from passing runs. Illustrations show the expected screen or the messages exchanged.

<a id="from-ecma-48"></a>

<details><summary>From ECMA-48 · 36 behaviours</summary>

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

[Compare terminals on 2 tests](st/_tests-1.md#c-35f28f8e741c)

<a id="b-ecma-48-controls-cr-moves-to-line-home"></a>

##### [Returning to the start of a line](../ecma-48/controls/cr-moves-to-line-home/README.md)

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**In practice.** A file downloader updates 42% to 43% on one row by sending a carriage return to jump back to column 1 without moving down.

**Expected result.** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

![Correct result for “Returning to the start of a line”](../ecma-48/controls/cr-moves-to-line-home/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-c3c3ead07720)

<a id="b-ecma-48-controls-lf-moves-to-following-line"></a>

##### [Moving down without returning left](../ecma-48/controls/lf-moves-to-following-line/README.md)

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**In practice.** When automatic newline translation is off, a program must pair carriage return with line feed because a bare line feed drops straight down the current column and staggers text.

**Expected result.** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

![Correct result for “Moving down without returning left”](../ecma-48/controls/lf-moves-to-following-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-34df4c0c5c92)

<a id="b-ecma-48-controls-vt-preserves-character-position"></a>

##### [Keeping the column during a vertical tab](../ecma-48/controls/vt-preserves-character-position/README.md)

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**In practice.** A column of figures stays aligned if a report starts each new line with a vertical tab while the cursor is at the start of the column.

**Expected result.** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Correct result for “Keeping the column during a vertical tab”](../ecma-48/controls/vt-preserves-character-position/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-9c0ee8689b98)

<a id="b-ecma-48-controls-ff-preserves-character-position"></a>

##### [Keeping the column during a form feed](../ecma-48/controls/ff-preserves-character-position/README.md)

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**In practice.** A viewer showing a printer file must also send a carriage return if it wants the text after a page break to start at the left edge.

**Expected result.** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Correct result for “Keeping the column during a form feed”](../ecma-48/controls/ff-preserves-character-position/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-67c71f0da6c1)

<a id="from-ecma-48-area-cursor"></a>

#### Cursor

- [Jumping the cursor to a row and column](#b-ecma-48-cursor-cup)
- [Leaving out the row or column of a cursor jump](#b-ecma-48-cursor-cup-default-parameters)
- [Moving the cursor up](#b-ecma-48-cursor-cuu-moves-cursor-up)
- [Moving the cursor down](#b-ecma-48-cursor-cud-moves-cursor-down)
- [Moving the cursor right](#b-ecma-48-cursor-cuf-moves-cursor-right)
- [Moving the cursor left](#b-ecma-48-cursor-cub-moves-cursor-left)
- [Jumping the cursor to a row and column (second form)](#b-ecma-48-cursor-hvp-moves-cursor-to-line-and-column)

<a id="b-ecma-48-cursor-cup"></a>

##### [Jumping the cursor to a row and column](../ecma-48/cursor/cup/README.md)

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**In practice.** To change the last digit of a spreadsheet total, the program can jump straight to row 14, column 28 and send one digit.

**Expected result.** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Correct result for “Jumping the cursor to a row and column”](../ecma-48/cursor/cup/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-0f53f376d8a8)

<a id="b-ecma-48-cursor-cup-default-parameters"></a>

##### [Leaving out the row or column of a cursor jump](../ecma-48/cursor/cup-default-parameters/README.md)

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**In practice.** A system monitor can start every refresh in the top-left corner with three bytes on a seven-bit connection.

**Expected result.** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Correct result for “Leaving out the row or column of a cursor jump”](../ecma-48/cursor/cup-default-parameters/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 5 tests](st/_tests-1.md#c-fe2386148702)

<a id="b-ecma-48-cursor-cuu-moves-cursor-up"></a>

##### [Moving the cursor up](../ecma-48/cursor/cuu-moves-cursor-up/README.md)

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**In practice.** A multi-line build display climbs up five rows in one move to rewrite five parallel progress bars in place.

**Expected result.** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Correct result for “Moving the cursor up”](../ecma-48/cursor/cuu-moves-cursor-up/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-c45199e546cc)

<a id="b-ecma-48-cursor-cud-moves-cursor-down"></a>

##### [Moving the cursor down](../ecma-48/cursor/cud-moves-cursor-down/README.md)

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**In practice.** A screen library steps straight down three rows in column 40 with a single cursor-down command when nothing in between needs changing.

**Expected result.** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Correct result for “Moving the cursor down”](../ecma-48/cursor/cud-moves-cursor-down/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-8929e9012000)

<a id="b-ecma-48-cursor-cuf-moves-cursor-right"></a>

##### [Moving the cursor right](../ecma-48/cursor/cuf-moves-cursor-right/README.md)

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**In practice.** When you change the quantity and price on an invoice, the program can skip over the unchanged item description between them.

**Expected result.** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Correct result for “Moving the cursor right”](../ecma-48/cursor/cuf-moves-cursor-right/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-edd6751192c0)

<a id="b-ecma-48-cursor-cub-moves-cursor-left"></a>

##### [Moving the cursor left](../ecma-48/cursor/cub-moves-cursor-left/README.md)

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**In practice.** A shell can take the cursor back over a mistyped file name so you can correct the first letter without retyping the rest.

**Expected result.** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Correct result for “Moving the cursor left”](../ecma-48/cursor/cub-moves-cursor-left/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-37a81077e369)

<a id="b-ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

##### [Jumping the cursor to a row and column (second form)](../ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**In practice.** A viewer opening a saved text drawing may find both forms of the cursor jump in the file. Missing one can put a whole border in the wrong place.

**Expected result.** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Correct result for “Jumping the cursor to a row and column (second form)”](../ecma-48/cursor/hvp-moves-cursor-to-line-and-column/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 5 tests](st/_tests-1.md#c-e433ca270d4a)

<a id="from-ecma-48-area-edit"></a>

#### Editing

- [Deleting characters from a row](#b-ecma-48-edit-dch-deletes-characters)
- [Inserting blank rows](#b-ecma-48-edit-il-inserts-blank-lines)
- [Deleting rows](#b-ecma-48-edit-dl-deletes-lines)
- [Typing in insert mode](#b-ecma-48-edit-irm-inserts-written-characters)

<a id="b-ecma-48-edit-dch-deletes-characters"></a>

##### [Deleting characters from a row](../ecma-48/edit/dch-deletes-characters/README.md)

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**In practice.** When you delete a letter midway through a 70-character command, the shell sends one delete-character code so the terminal pulls the tail left without re-sending it.

**Expected result.** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Correct result for “Deleting characters from a row”](../ecma-48/edit/dch-deletes-characters/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](st/_tests-1.md#c-dbed14ac45aa)

<a id="b-ecma-48-edit-il-inserts-blank-lines"></a>

##### [Inserting blank rows](../ecma-48/edit/il-inserts-blank-lines/README.md)

A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below.

**In practice.** When you split a paragraph, an editor can ask the terminal to make room for the new line. It only has to send the text that changed.

**Expected result.** Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height.

![Correct result for “Inserting blank rows”](../ecma-48/edit/il-inserts-blank-lines/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](st/_tests-1.md#c-ec2e664e31e0)

<a id="b-ecma-48-edit-dl-deletes-lines"></a>

##### [Deleting rows](../ecma-48/edit/dl-deletes-lines/README.md)

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**In practice.** Cutting a line in an editor sends one delete-line command to pull lower rows up, leaving only the single newly exposed bottom line to transmit.

**Expected result.** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Correct result for “Deleting rows”](../ecma-48/edit/dl-deletes-lines/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](st/_tests-1.md#c-c7bdceb45172)

<a id="b-ecma-48-edit-irm-inserts-written-characters"></a>

##### [Typing in insert mode](../ecma-48/edit/irm-inserts-written-characters/README.md)

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**In practice.** On a slow line, the difference can be an entire sentence. Inserting a missing ASCII letter takes just one byte once insert mode is on.

**Expected result.** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Correct result for “Typing in insert mode”](../ecma-48/edit/irm-inserts-written-characters/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](st/_tests-1.md#c-bf01e51aa654)

<a id="from-ecma-48-area-erase"></a>

#### Erasing

- [Erasing from the cursor to the end of the screen](#b-ecma-48-erase-ed-zero-erases-to-end-of-screen)
- [Erasing from the top of the screen to the cursor](#b-ecma-48-erase-ed-one-erases-from-start-of-screen)
- [Clearing the whole screen](#b-ecma-48-erase-ed-two-erases-whole-screen)
- [Erasing from the cursor to the end of the row](#b-ecma-48-erase-el-zero-erases-to-end-of-line)
- [Erasing from the start of the row to the cursor](#b-ecma-48-erase-el-one-erases-from-start-of-line)
- [Erasing the whole row](#b-ecma-48-erase-el-two-erases-whole-line)

<a id="b-ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

##### [Erasing from the cursor to the end of the screen](../ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**In practice.** When you dismiss a list of possible completions, the shell can remove all the suggestions below the prompt in one go.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Correct result for “Erasing from the cursor to the end of the screen”](../ecma-48/erase/ed-zero-erases-to-end-of-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-f1a52ca03473)

<a id="b-ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

##### [Erasing from the top of the screen to the cursor](../ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**In practice.** A chat program can clear the conversation without losing a half-written message on row 24. It starts the erase at the last column of row 23.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Correct result for “Erasing from the top of the screen to the cursor”](../ecma-48/erase/ed-one-erases-from-start-of-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-c87556c4c38f)

<a id="b-ecma-48-erase-ed-two-erases-whole-screen"></a>

##### [Clearing the whole screen](../ecma-48/erase/ed-two-erases-whole-screen/README.md)

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**In practice.** A repeating status monitor wipes the whole screen every two seconds before drawing a fresh snapshot of system figures.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Correct result for “Clearing the whole screen”](../ecma-48/erase/ed-two-erases-whole-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-2feec50f7c94)

<a id="b-ecma-48-erase-el-zero-erases-to-end-of-line"></a>

##### [Erasing from the cursor to the end of the row](../ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**In practice.** Recalling a short command over a longer one in shell history prints the short command and erases to the end of the row so leftover letters vanish.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Correct result for “Erasing from the cursor to the end of the row”](../ecma-48/erase/el-zero-erases-to-end-of-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-6c5fbb37cdfb)

<a id="b-ecma-48-erase-el-one-erases-from-start-of-line"></a>

##### [Erasing from the start of the row to the cursor](../ecma-48/erase/el-one-erases-from-start-of-line/README.md)

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**In practice.** A time-stamped log can hide the time by erasing back to the start of the row from the last digit. The message stays in place.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Correct result for “Erasing from the start of the row to the cursor”](../ecma-48/erase/el-one-erases-from-start-of-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-debfad6e3532)

<a id="b-ecma-48-erase-el-two-erases-whole-line"></a>

##### [Erasing the whole row](../ecma-48/erase/el-two-erases-whole-line/README.md)

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**In practice.** An installer wipes an entire temporary spinner row clean and returns to column 1 before printing a permanent completion line.

**Expected result.** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Correct result for “Erasing the whole row”](../ecma-48/erase/el-two-erases-whole-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-dd9a07b68140)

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

[Compare terminals on 4 tests](st/_tests-1.md#c-1b369e36860f)

<a id="b-ecma-48-reports-da-request-answered"></a>

##### [Asking the terminal what kind of device it is](../ecma-48/reports/da-request-answered/README.md)

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**In practice.** A program can follow an optional query with an identity request. When the identity reply arrives, it knows it can stop waiting for the earlier answer.

**Expected result.** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Correct result for “Asking the terminal what kind of device it is”](../ecma-48/reports/da-request-answered/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-1f00584f0828)

<a id="b-ecma-48-reports-dsr-five-answered-with-status"></a>

##### [Asking the terminal whether it is working](../ecma-48/reports/dsr-five-answered-with-status/README.md)

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**In practice.** A host can check a serial terminal before sending a login screen. If the reply reports a fault, the host can alert the operator.

**Expected result.** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Correct result for “Asking the terminal whether it is working”](../ecma-48/reports/dsr-five-answered-with-status/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-1cc7655397eb)

<a id="from-ecma-48-area-scroll"></a>

#### Scrolling

- [Going to the start of the next row in one step](#b-ecma-48-scroll-nel-moves-to-start-of-next-line)
- [Stepping the cursor up one row](#b-ecma-48-scroll-ri-moves-cursor-up-one-line)

<a id="b-ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

##### [Going to the start of the next row in one step](../ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**In practice.** A program displaying one record per line can finish each record with a single control. The next record starts against the left margin.

**Expected result.** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Correct result for “Going to the start of the next row in one step”](../ecma-48/scroll/nel-moves-to-start-of-next-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-6eb10d8a6a3c)

<a id="b-ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

##### [Stepping the cursor up one row](../ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**In practice.** An editor can revisit the line above without knowing its row number. At the top margin the same command makes room for an earlier line.

**Expected result.** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Correct result for “Stepping the cursor up one row”](../ecma-48/scroll/ri-moves-cursor-up-one-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-2.md#c-aeb2d43a9522)

<a id="from-ecma-48-area-sgr"></a>

#### Text styles

- [Bold text](#b-ecma-48-sgr-sgr-one-selects-bold)
- [Underlined text](#b-ecma-48-sgr-sgr-four-selects-underline)
- [Blinking text](#b-ecma-48-sgr-sgr-five-selects-blink)
- [Reverse-video text](#b-ecma-48-sgr-sgr-seven-selects-negative-image)
- [Switching all text styles off at once](#b-ecma-48-sgr-sgr-zero-cancels-all-renditions)

<a id="b-ecma-48-sgr-sgr-one-selects-bold"></a>

##### [Bold text](../ecma-48/sgr/sgr-one-selects-bold/README.md)

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**In practice.** A manual page turns bold on for section headings and command flags so key terms stand out on monochrome and colour screens alike.

**Expected result.** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Correct result for “Bold text”](../ecma-48/sgr/sgr-one-selects-bold/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](st/_tests-2.md#c-df6506743ea3)

<a id="b-ecma-48-sgr-sgr-four-selects-underline"></a>

##### [Underlined text](../ecma-48/sgr/sgr-four-selects-underline/README.md)

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**In practice.** A compiler diagnostic underlines the offending variable name directly inside the quoted line of source code.

**Expected result.** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Correct result for “Underlined text”](../ecma-48/sgr/sgr-four-selects-underline/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](st/_tests-2.md#c-e14e494d72dc)

<a id="b-ecma-48-sgr-sgr-five-selects-blink"></a>

##### [Blinking text](../ecma-48/sgr/sgr-five-selects-blink/README.md)

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**In practice.** A control panel can flash a pump number until the operator acknowledges the fault. The number then stays visible while the pump is out of service.

**Expected result.** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Correct result for “Blinking text”](../ecma-48/sgr/sgr-five-selects-blink/exemplar.gif)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](st/_tests-2.md#c-f2644fed726f)

<a id="b-ecma-48-sgr-sgr-seven-selects-negative-image"></a>

##### [Reverse-video text](../ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**In practice.** A file viewer can highlight a search result by exchanging the text and background colours, even on a display with only two colours.

**Expected result.** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Correct result for “Reverse-video text”](../ecma-48/sgr/sgr-seven-selects-negative-image/exemplar.png)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 2 tests](st/_tests-2.md#c-41b4d5629d78)

<a id="b-ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

##### [Switching all text styles off at once](../ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**In practice.** A shell ends every coloured prompt with a full style reset so commands you type afterwards appear in plain default text.

**Expected result.** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Correct result for “Switching all text styles off at once”](../ecma-48/sgr/sgr-zero-cancels-all-renditions/exemplar.gif)

*Passing demo with **xterm acting as a VT420** as a stand-in.*

[Compare terminals on 3 tests](st/_tests-2.md#c-66c01ab23aa2)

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

[Compare terminals on 3 tests](st/_tests-2.md#c-619ffb7cae51)

<a id="b-ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

##### [Removing one tab stop](../ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**In practice.** A report viewer merging two adjacent columns moves to the dividing tab stop and clears that single stop while leaving every other column stop intact.

**Expected result.** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Correct result for “Removing one tab stop”](../ecma-48/tabs/tbc-zero-clears-stop-at-cursor/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-2.md#c-6eca0095b912)

<a id="b-ecma-48-tabs-tbc-no-parameter-means-zero"></a>

##### [Removing one tab stop with the short form](../ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**In practice.** A formatter that leaves out the optional number can remove a single unwanted tab stop without losing the layout of the remaining columns.

**Expected result.** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Correct result for “Removing one tab stop with the short form”](../ecma-48/tabs/tbc-no-parameter-means-zero/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-2.md#c-cedce7a77e60)

<a id="b-ecma-48-tabs-tbc-three-clears-all-stops"></a>

##### [Removing all tab stops](../ecma-48/tabs/tbc-three-clears-all-stops/README.md)

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**In practice.** Before setting custom column widths for a table, a formatter clears all existing eight-column stops in one command so old stops cannot snag tabs.

**Expected result.** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Correct result for “Removing all tab stops”](../ecma-48/tabs/tbc-three-clears-all-stops/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-2.md#c-d11a1e778636)

</details>

<a id="from-ecma-35"></a>

<details><summary>From ECMA-35 · 8 behaviours</summary>

[Designating character sets](#from-ecma-35-area-designation) · [Invoking character sets](#from-ecma-35-area-invocation)

<a id="from-ecma-35-area-designation"></a>

#### Designating character sets

- [Switching the main character set](#b-ecma-35-designation-scs-into-g0-takes-effect-at-once)
- [Loading the second character set does not switch to it](#b-ecma-35-designation-scs-into-g1-waits-for-shift-out)
- [Flipping between the two character sets](#b-ecma-35-designation-locking-shifts-invoke-g0-and-g1)
- [Switching sets does not forget what was loaded](#b-ecma-35-designation-designation-survives-locking-shifts)

<a id="b-ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

##### [Switching the main character set](../ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**In practice.** A simple box-drawing routine loads the line-drawing set straight into G0, sends lowercase letters to paint a top border, and loads ASCII back for the text inside.

**Expected result.** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Correct result for “Switching the main character set”](../ecma-35/designation/scs-into-g0-takes-effect-at-once/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-2.md#c-ff75b1102146)

<a id="b-ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

##### [Loading the second character set does not switch to it](../ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**In practice.** A full-screen program preloads line-drawing pieces into slot G1 during startup while plain startup text continues printing normally from G0.

**Expected result.** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Correct result for “Loading the second character set does not switch to it”](../ecma-35/designation/scs-into-g1-waits-for-shift-out/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-2.md#c-01872c2c9c20)

<a id="b-ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

##### [Flipping between the two character sets](../ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**In practice.** Once slot G1 holds line-drawing pieces, a file manager flips between vertical frame bars and filenames using one shift-out byte and one shift-in byte per span.

**Expected result.** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Correct result for “Flipping between the two character sets”](../ecma-35/designation/locking-shifts-invoke-g0-and-g1/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-2.md#c-54472988558f)

<a id="b-ecma-35-designation-designation-survives-locking-shifts"></a>

##### [Switching sets does not forget what was loaded](../ecma-35/designation/designation-survives-locking-shifts/README.md)

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**In practice.** A monitor can alternate between a chart and its labels on every refresh. It only has to load the line-drawing set once.

**Expected result.** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Correct result for “Switching sets does not forget what was loaded”](../ecma-35/designation/designation-survives-locking-shifts/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-2.md#c-78b367af22ef)

<a id="from-ecma-35-area-invocation"></a>

#### Invoking character sets

- [Using character slot G2 until switching back](#b-ecma-35-invocation-ls2-invokes-g2-until-shift-in)
- [Using character slot G2 for just one character](#b-ecma-35-invocation-ss2-invokes-g2-for-one-character)
- [Using character slot G3 until switching back](#b-ecma-35-invocation-ls3-invokes-g3-until-shift-in)
- [Using character slot G3 for just one character](#b-ecma-35-invocation-ss3-invokes-g3-for-one-character)

<a id="b-ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

##### [Using character slot G2 until switching back](../ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**In practice.** A multilingual form keeping plain ASCII in G0 and box pieces in G1 can load accented letters into G2 and switch to G2 across a whole paragraph.

**Expected result.** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G2 until switching back”](../../results/media/3d/3d4d718e40e7ef47142fc68949cd947d86680fd6888ba9a063c5578c726abdb8.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](st/_tests-2.md#c-065f05b8decc)

<a id="b-ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

##### [Using character slot G2 for just one character](../ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**In practice.** With ordinary text selected in G0, a program can borrow one accented letter from G2. The following letter comes from G0 automatically.

**Expected result.** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G2 for just one character”](../../results/media/5d/5d83b3c4c62873ade3e4d8696af5ed2a30c3d3dad2b11c697d402c868a6b4bfc.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](st/_tests-2.md#c-0df31221b3aa)

<a id="b-ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

##### [Using character slot G3 until switching back](../ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**In practice.** A technical display holding a custom symbol set in G3 can switch to G3 across a circuit diagram while keeping G0, G1, and G2 undisturbed.

**Expected result.** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G3 until switching back”](../../results/media/a9/a93986ca805a516f26610093d238936a9426c5df0b5c880fdeed35152e1e2bcb.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](st/_tests-2.md#c-4aa269e54b14)

<a id="b-ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

##### [Using character slot G3 for just one character](../ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**In practice.** Printing one special currency or maths symbol from G3 inside plain text takes a single shift before that byte and needs no restore sequence afterwards.

**Expected result.** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Correct result for “Using character slot G3 for just one character”](../../results/media/ea/ea4c5d5d4e6d80bffca8a81feb6410934c4af2b8bad1654f72aaa7c4209d2f21.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](st/_tests-2.md#c-586597420c0b)

</details>

<a id="from-dec-vt100"></a>

<details><summary>From VT100 · 51 behaviours</summary>

[Character sets](#from-dec-vt100-area-charset) · [Cursor](#from-dec-vt100-area-cursor) · [Erasing](#from-dec-vt100-area-erase) · [Keyboard](#from-dec-vt100-area-keyboard) · [Modes](#from-dec-vt100-area-modes) · [Rendering](#from-dec-vt100-area-rendering) · [Reports](#from-dec-vt100-area-reports) · [Reset](#from-dec-vt100-area-reset) · [Scrolling](#from-dec-vt100-area-scroll) · [Text styles](#from-dec-vt100-area-sgr) · [Tab stops](#from-dec-vt100-area-tabs) · [Line wrapping](#from-dec-vt100-area-wrap)

<a id="from-dec-vt100-area-charset"></a>

#### Character sets

- [Drawing boxes with the line-drawing characters](#b-dec-vt100-charset-special-graphics-draws-lines)
- [The British character set shows a pound sign for #](#b-dec-vt100-charset-scs-uk-set-shows-pound)

<a id="b-dec-vt100-charset-special-graphics-draws-lines"></a>

##### [Drawing boxes with the line-drawing characters](../dec-vt100/charset/special-graphics-draws-lines/README.md)

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**In practice.** A menu can draw a border with square corners using only characters that fit through a seven-bit connection.

**Expected result.** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Correct result for “Drawing boxes with the line-drawing characters”](../dec-vt100/charset/special-graphics-draws-lines/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-48a6cc25137b)

<a id="b-dec-vt100-charset-scs-uk-set-shows-pound"></a>

##### [The British character set shows a pound sign for #](../dec-vt100/charset/scs-uk-set-shows-pound/README.md)

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**In practice.** An invoice program running over a 7-bit link selects the British character set so byte 35 prints pound signs beside sterling totals.

**Expected result.** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![Correct result for “The British character set shows a pound sign for #”](../dec-vt100/charset/scs-uk-set-shows-pound/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-b7b5096e0512)

<a id="from-dec-vt100-area-cursor"></a>

#### Cursor

- [Jumping past the edge of the screen stops at the edge](#b-dec-vt100-cursor-cup-clamps-to-screen)
- [A zero row or column in a cursor jump means 1](#b-dec-vt100-cursor-cup-zero-parameter-means-one)
- [Cursor jumps inside a scrolling region (origin mode)](#b-dec-vt100-cursor-cup-honours-origin-mode)
- [Moving the cursor up stops at the top of the scrolling region](#b-dec-vt100-cursor-cuu-stops-at-top-margin)
- [Moving the cursor down stops at the bottom of the scrolling region](#b-dec-vt100-cursor-cud-stops-at-bottom-margin)
- [Moving the cursor right stops at the right edge](#b-dec-vt100-cursor-cuf-stops-at-right-margin)
- [Moving the cursor left stops at the left edge](#b-dec-vt100-cursor-cub-stops-at-left-margin)
- [A cursor move of zero steps moves one step](#b-dec-vt100-cursor-cursor-moves-treat-zero-as-one)
- [Moving the cursor never scrolls the screen](#b-dec-vt100-cursor-cursor-moves-never-scroll)
- [Backspace in the first column stays put](#b-dec-vt100-cursor-bs-stops-at-left-margin)
- [Vertical tab and form feed act as a line feed](#b-dec-vt100-cursor-vt-and-ff-act-as-line-feed)
- [Saving and restoring the cursor position](#b-dec-vt100-cursor-decsc-saves-cursor-position)
- [Saving and restoring the text style](#b-dec-vt100-cursor-decsc-saves-graphic-rendition)
- [Saving and restoring the character set](#b-dec-vt100-cursor-decsc-saves-character-set)
- [Saving and restoring origin mode](#b-dec-vt100-cursor-decsc-saves-origin-mode)

<a id="b-dec-vt100-cursor-cup-clamps-to-screen"></a>

##### [Jumping past the edge of the screen stops at the edge](../dec-vt100/cursor/cup-clamps-to-screen/README.md)

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**In practice.** A file viewer can use the last row number to decide how much text fits above its prompt. On a 24-line screen it shows 23 lines at a time.

**Expected result.** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Correct result for “Jumping past the edge of the screen stops at the edge”](../dec-vt100/cursor/cup-clamps-to-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](st/_tests-1.md#c-583f1431b511)

<a id="b-dec-vt100-cursor-cup-zero-parameter-means-one"></a>

##### [A zero row or column in a cursor jump means 1](../dec-vt100/cursor/cup-zero-parameter-means-one/README.md)

DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this.

**In practice.** An editor can use a zero row number to return to the top of a particular column, for instance to rewrite a table heading.

**Expected result.** On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Correct result for “A zero row or column in a cursor jump means 1”](../dec-vt100/cursor/cup-zero-parameter-means-one/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](st/_tests-1.md#c-f55d604a4bab)

<a id="b-dec-vt100-cursor-cup-honours-origin-mode"></a>

##### [Cursor jumps inside a scrolling region (origin mode)](../dec-vt100/cursor/cup-honours-origin-mode/README.md)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**In practice.** A form viewer that pins a two-row header above a scrolling work area turns on origin mode so its drawing routine can address the work area starting at row 1.

**Expected result.** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Correct result for “Cursor jumps inside a scrolling region (origin mode)”](../dec-vt100/cursor/cup-honours-origin-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-489a35b4136b)

<a id="b-dec-vt100-cursor-cuu-stops-at-top-margin"></a>

##### [Moving the cursor up stops at the top of the scrolling region](../dec-vt100/cursor/cuu-stops-at-top-margin/README.md)

When a program moves the cursor up by more rows than there are, the terminal stops it instead of wrapping around or scrolling. Inside a scrolling region it stops on the region's first row, so a program cannot accidentally leave the area it is drawing in.

**In practice.** An editor can move up 99 lines to reach the first line of its text area. The title above that area stays out of reach.

**Expected result.** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 8, the region's first row, although it was moved up 20 rows from row 12. The letter B covers the dot at the end of the top row: it started on row 5, above the region, and stopped on row 1. When the region is ignored, A lands on row 1 and overwrites part of the title; when the cursor wraps around, a letter turns up near the bottom of the screen and its dot stays visible.

![Correct result for “Moving the cursor up stops at the top of the scrolling region”](../dec-vt100/cursor/cuu-stops-at-top-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](st/_tests-1.md#c-6906b486a305)

<a id="b-dec-vt100-cursor-cud-stops-at-bottom-margin"></a>

##### [Moving the cursor down stops at the bottom of the scrolling region](../dec-vt100/cursor/cud-stops-at-bottom-margin/README.md)

When a program moves the cursor down by more rows than there are, the terminal stops it instead of scrolling or wrapping around. Inside a scrolling region it stops on the region's last row, so a status line kept below the region is never overwritten by accident.

**In practice.** A chat program can move down to the last message without taking the cursor into the input line below it.

**Expected result.** Two bars of = mark the scrolling region, rows 8 to 14. The letter A covers the dot on row 14, the region's last row, although it was moved down 20 rows from row 9. The letter B covers the dot on the bottom row of the screen: it started on row 18, below the region. When the region is ignored, A lands on the bottom row next to B; when the screen scrolls, the bars and the title move up.

![Correct result for “Moving the cursor down stops at the bottom of the scrolling region”](../dec-vt100/cursor/cud-stops-at-bottom-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](st/_tests-1.md#c-1e421c371fb2)

<a id="b-dec-vt100-cursor-cuf-stops-at-right-margin"></a>

##### [Moving the cursor right stops at the right edge](../dec-vt100/cursor/cuf-stops-at-right-margin/README.md)

When a program moves the cursor right by more columns than are left on the line, the terminal stops it at the last column instead of carrying it on to the next line. Programs use this to reach the right edge without knowing how wide the screen is.

**In practice.** To right-align an eight-character clock, a program can move to the last column, step back seven places and write the time.

**Expected result.** The letters A and B sit in the last column of rows 5 and 7, at the far right, each at the end of the arrow that points to its place. A was moved right 200 columns from the start of its row, B 40 columns from column 60. When the cursor wraps instead of stopping, the letters land at the start of rows 6 and 8, under the arrows.

![Correct result for “Moving the cursor right stops at the right edge”](../dec-vt100/cursor/cuf-stops-at-right-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-32e74a62ad08)

<a id="b-dec-vt100-cursor-cub-stops-at-left-margin"></a>

##### [Moving the cursor left stops at the left edge](../dec-vt100/cursor/cub-stops-at-left-margin/README.md)

When a program moves the cursor left by more columns than there are, the terminal stops it in the first column instead of carrying it back to the end of the line above. Programs rely on this to return to the start of a line without counting.

**In practice.** A progress display can return to column 1 by moving left 200 places, even if the last update printed only ten characters.

**Expected result.** The letters A and B cover the dots in the first column of rows 5 and 7. A was moved left 99 columns from column 40, B 3 columns from column 2. When the cursor wraps back instead of stopping, a letter lands at the end of the row above and its dot stays visible.

![Correct result for “Moving the cursor left stops at the left edge”](../dec-vt100/cursor/cub-stops-at-left-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-b04e1b18d6f8)

<a id="b-dec-vt100-cursor-cursor-moves-treat-zero-as-one"></a>

##### [A cursor move of zero steps moves one step](../dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md)

DEC terminals read a 0 in a cursor-movement command as 1, so "move up 0 rows" moves up one row. Software written for DEC terminals sometimes sends 0, and on a terminal that reads it literally the cursor would not move at all.

**In practice.** A screen library skips sending a relative cursor move whenever the computed distance is zero because a move count of zero still shifts the cursor by one cell.

**Expected result.** A plus sign marks the middle of a small cross on row 10. The letters U, D, R and L cover the dots directly above, below, right and left of it: each was written after moving the cursor 0 steps from the plus sign. When 0 means no movement, the letters all land on the plus sign itself (only the last, L, stays visible there) and the four dots remain.

![Correct result for “A cursor move of zero steps moves one step”](../dec-vt100/cursor/cursor-moves-treat-zero-as-one/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 5 tests](st/_tests-1.md#c-f0a46d7dd1bf)

<a id="b-dec-vt100-cursor-cursor-moves-never-scroll"></a>

##### [Moving the cursor never scrolls the screen](../dec-vt100/cursor/cursor-moves-never-scroll/README.md)

Moving the cursor up from the top row or down from the bottom row leaves the text on the screen where it is. Only line feeds and the index commands scroll; full-screen programs depend on this to move around without disturbing what is drawn.

**In practice.** At the end of a page an editor can move down once more without losing the first line of text.

**Expected result.** The title stays on the top row and the line "bottom row: this text must stay on row 24" stays on the bottom row, with the letters T and B covering the dots that mark where the cursor ended after moving 5 rows up from the top and 5 rows down from the bottom. When cursor movement scrolls, the title or the bottom line moves off its row and a blank row appears.

![Correct result for “Moving the cursor never scrolls the screen”](../dec-vt100/cursor/cursor-moves-never-scroll/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-8814f7929c53)

<a id="b-dec-vt100-cursor-bs-stops-at-left-margin"></a>

##### [Backspace in the first column stays put](../dec-vt100/cursor/bs-stops-at-left-margin/README.md)

Backspace moves the cursor one place to the left. In the first column there is nowhere to go, so a DEC terminal leaves the cursor where it is instead of jumping to the end of the line above; programs that send extra backspaces to be sure they reached the start of a line depend on it.

**In practice.** An extra backspace at an empty prompt in column 1 leaves the previous line of output alone.

**Expected result.** The letters A and B cover the dots in the first column of rows 5 and 7. A was written after five backspaces from column 3, B after three backspaces from column 1. When backspace wraps to the line above, a letter turns up at the end of the row above its dot and the dot stays visible.

![Correct result for “Backspace in the first column stays put”](../dec-vt100/cursor/bs-stops-at-left-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-88e401855a0d)

<a id="b-dec-vt100-cursor-vt-and-ff-act-as-line-feed"></a>

##### [Vertical tab and form feed act as a line feed](../dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md)

Two old printer controls, vertical tab and form feed, mean "skip to the next marked line" and "start a new page" on a printer. A DEC terminal simply moves the cursor down one row for each of them, as for an ordinary line feed, so text meant for a printer still comes out readable on the screen.

**In practice.** A page break in a printer report advances the display by one line, so the reader can still see the end of the previous page.

**Expected result.** The letters V and F cover the dots on rows 6 and 9, column 20: each was written after one vertical tab or form feed sent from the row above, column 20. The legend stays on screen. When form feed clears the screen, everything above F disappears; when either control jumps elsewhere, its letter lands on another row and its dot stays visible.

![Correct result for “Vertical tab and form feed act as a line feed”](../dec-vt100/cursor/vt-and-ff-act-as-line-feed/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-b06097912623)

<a id="b-dec-vt100-cursor-decsc-saves-cursor-position"></a>

##### [Saving and restoring the cursor position](../dec-vt100/cursor/decsc-saves-cursor-position/README.md)

A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly.

**In practice.** A clock can update in the top corner while you type. Saving and restoring the cursor puts the next letter back in your input field.

**Expected result.** The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write "far away". When restoring fails, A appears right after "far away" in the bottom-right corner, or at the top-left corner, and the dot stays visible.

![Correct result for “Saving and restoring the cursor position”](../dec-vt100/cursor/decsc-saves-cursor-position/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-b98a0ad5f2f9)

<a id="b-dec-vt100-cursor-decsc-saves-graphic-rendition"></a>

##### [Saving and restoring the text style](../dec-vt100/cursor/decsc-saves-graphic-rendition/README.md)

Along with the cursor position, the terminal remembers the current text style, such as reverse video, when a program saves the cursor, and brings it back on restore. A program can therefore draw something in a different style elsewhere and return without having to remember how it was writing before.

**In practice.** An editor can interrupt a bold heading to draw a ruler in reverse video. When it restores the cursor, the next letter of the heading is bold again.

**Expected result.** Row 6 shows REVERSE in reversed colours and row 8 shows normal in ordinary letters. Row 10 shows BLINKING flashing on and off. Each word was written after restoring a saved cursor and text style, with a different style selected in between. Missing reverse video, blinking, or plain text means a style was not restored.

![Correct result for “Saving and restoring the text style”](../dec-vt100/cursor/decsc-saves-graphic-rendition/exemplar.gif)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 4 tests](st/_tests-1.md#c-8dc3bba7c688)

<a id="b-dec-vt100-cursor-decsc-saves-character-set"></a>

##### [Saving and restoring the character set](../dec-vt100/cursor/decsc-saves-character-set/README.md)

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**In practice.** Midway through drawing a bordered box, a window routine can save the cursor, switch to plain letters for the title, and restore the line-drawing set in one step.

**Expected result.** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Correct result for “Saving and restoring the character set”](../../results/media/52/52a35337b17941e2c1a2e771876928317bad8693e32be7296dee92de0bc0e6ed.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-489c499c41b2)

<a id="b-dec-vt100-cursor-decsc-saves-origin-mode"></a>

##### [Saving and restoring origin mode](../dec-vt100/cursor/decsc-saves-origin-mode/README.md)

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**In practice.** An editor can leave its scrolling area to update a status line on row 24. After it restores the cursor, row 1 once again means the first line of the document area.

**Expected result.** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

![Correct result for “Saving and restoring origin mode”](../dec-vt100/cursor/decsc-saves-origin-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-826f449333b3)

<a id="from-dec-vt100-area-erase"></a>

#### Erasing

- [Erasing part of the screen leaves the cursor where it is](#b-dec-vt100-erase-ed-leaves-cursor-in-place)
- [Clearing the whole screen does not move the cursor](#b-dec-vt100-erase-ed-two-leaves-cursor-in-place)
- [Erasing part of a line leaves the cursor where it is](#b-dec-vt100-erase-el-leaves-cursor-in-place)

<a id="b-dec-vt100-erase-ed-leaves-cursor-in-place"></a>

##### [Erasing part of the screen leaves the cursor where it is](../dec-vt100/erase/ed-leaves-cursor-in-place/README.md)

A program can erase everything after the cursor, or everything before it, to clear part of the screen before redrawing. The cursor does not move, so the program can carry on writing at the same place.

**In practice.** A file viewer displaying a short ten-line note erases the leftover screen lines below and writes its end-of-file marker right where the cursor already sits.

**Expected result.** The rows above row 8 and the start of row 8 were erased, then the letter B was written: it sits right after the arrow on row 8. Rows 9 to 15 still show their x's. Everything after row 16, column 40 was erased, then A was written: it sits right after the arrow on row 16. When an erase moves the cursor, B or A appears somewhere else, often in a corner.

![Correct result for “Erasing part of the screen leaves the cursor where it is”](../dec-vt100/erase/ed-leaves-cursor-in-place/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](st/_tests-1.md#c-d4463abd592e)

<a id="b-dec-vt100-erase-ed-two-leaves-cursor-in-place"></a>

##### [Clearing the whole screen does not move the cursor](../dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md)

Clearing the whole screen on a DEC terminal does not send the cursor to the top-left corner; programs that want that send a separate "go home" command. Some other terminals (the IBM PC's ANSI.SYS, for one) do move it home, so a program that relies on either behaviour can draw in the wrong place.

**In practice.** A screen-clearing command follows its whole-screen erase with a separate jump to row 1, column 1 because erasing the screen leaves the cursor where the old prompt ended.

**Expected result.** The screen was full of x's and was cleared while the cursor was on row 12, column 40; then the letter A was written. A sits right after the arrow on row 12. When clearing moves the cursor home, A appears in the top-left corner (overwriting the title's first letter) and nothing follows the arrow.

![Correct result for “Clearing the whole screen does not move the cursor”](../dec-vt100/erase/ed-two-leaves-cursor-in-place/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-a6d088770619)

<a id="b-dec-vt100-erase-el-leaves-cursor-in-place"></a>

##### [Erasing part of a line leaves the cursor where it is](../dec-vt100/erase/el-leaves-cursor-in-place/README.md)

A program can erase the rest of a line, the start of it, or all of it, for example to clear an old status message before writing a new one. The cursor stays where it was, so the program can write straight away.

**In practice.** A live download meter erases old digits from the cursor to the end of the row and writes the new speed right at that column.

**Expected result.** Rows 6, 8 and 10 were full of x's. On row 6 everything from column 40 on was erased, on row 8 everything up to column 40, and row 10 completely, each time with the cursor on column 40; then A, B and C were written. A follows the remaining x's on row 6; B and C sit right after their arrows on rows 8 and 10. When an erase moves the cursor, the letter appears at the start or end of its row instead.

![Correct result for “Erasing part of a line leaves the cursor where it is”](../dec-vt100/erase/el-leaves-cursor-in-place/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](st/_tests-1.md#c-171e1178f9f3)

<a id="from-dec-vt100-area-keyboard"></a>

#### Keyboard

- [Arrow keys switch their reports](#b-dec-vt100-keyboard-decckm-selects-cursor-encoding)
- [The keypad can send application reports](#b-dec-vt100-keyboard-deckpam-selects-application-keypad)
- [The keypad returns to numbers](#b-dec-vt100-keyboard-deckpnm-restores-numeric-keypad)

<a id="b-dec-vt100-keyboard-decckm-selects-cursor-encoding"></a>

##### [Arrow keys switch their reports](../dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md)

The four arrow keys send cursor movements in normal mode and application reports in application mode. The demo taps Up, Down, Right and Left in that order in each mode.

**In practice.** An editor expecting an application-mode Up key may ignore the normal arrow sequence. Both sides need to agree on the mode before the first keypress.

**Expected result.** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Correct result for “Arrow keys switch their reports”](../../results/media/25/25962afd2e22510436506930154ef175f9a135b7239dc72d9d83acc28b0d66cc.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-d4123b6dc552)

<a id="b-dec-vt100-keyboard-deckpam-selects-application-keypad"></a>

##### [The keypad can send application reports](../dec-vt100/keyboard/deckpam-selects-application-keypad/README.md)

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting application mode. They send short escape reports instead of a number and carriage return.

**In practice.** An editor can assign keypad 1 to “go to the end” while the 1 above the letters still types a digit.

**Expected result.** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Correct result for “The keypad can send application reports”](../../results/media/f2/f2c240e51f78f8f0a663d27b5b143647b5028048aa642677c94a0cec6d2ec137.png)

*Passing demo on **common-term in an isolated X11 window**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-5775a3a57018)

<a id="b-dec-vt100-keyboard-deckpnm-restores-numeric-keypad"></a>

##### [The keypad returns to numbers](../dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md)

The demo presses the physical-keypad identities KP\_1 and KP\_Enter after selecting numeric mode. They send the digit 1 and a carriage return instead of application reports.

**In practice.** After a full-screen program exits, you should be able to type a number at the command prompt with the keypad again.

**Expected result.** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Correct result for “The keypad returns to numbers”](../../results/media/40/409f8b0d6c5e36cdae3539fcec527ac8033f7875fd299769bc55f5cbaa9f6f07.png)

*Passing demo on **foot on an isolated Wayland display**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-f7727a38e6b0)

<a id="from-dec-vt100-area-modes"></a>

#### Modes

- [New-line mode also applies to vertical tab and form feed](#b-dec-vt100-modes-lnm-applies-to-vt-and-ff)
- [Switching the whole screen to dark-on-light](#b-dec-vt100-modes-decscnm-is-a-mode)

<a id="b-dec-vt100-modes-lnm-applies-to-vt-and-ff"></a>

##### [New-line mode also applies to vertical tab and form feed](../dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md)

On a DEC terminal in new-line mode, a line feed also returns the cursor to the start of the line. The terminal treats vertical tab and form feed as line feeds, so in this mode they too go to the start of the next line.

**In practice.** A report viewer can start each section at the left edge even when one page break uses a form feed and another uses a vertical tab.

**Expected result.** The letters V and F cover the dots at the start of rows 6 and 9: each was written after one vertical tab or form feed sent from column 30 of the row above, with new-line mode on. When new-line mode does not apply to them, the letters land in column 30 of those rows and the dots stay visible.

![Correct result for “New-line mode also applies to vertical tab and form feed”](../dec-vt100/modes/lnm-applies-to-vt-and-ff/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-a95d4935eea1)

<a id="b-dec-vt100-modes-decscnm-is-a-mode"></a>

##### [Switching the whole screen to dark-on-light](../dec-vt100/modes/decscnm-is-a-mode/README.md)

A DEC terminal can turn its whole screen to dark letters on a light background and back. Programs use it as a visual bell, flashing the screen instead of beeping. This checks that the terminal keeps track of the setting; how the screen actually looks is checked from the pictures.

**In practice.** A program that flashes the display for an alert can restore the user’s original screen setting afterwards.

**Expected result.** The whole screen is light with dark letters, and the text says so. When the screen stays dark with light letters, the setting was ignored.

![Correct result for “Switching the whole screen to dark-on-light”](../dec-vt100/modes/decscnm-is-a-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-4f5440fdd47d)

<a id="from-dec-vt100-area-rendering"></a>

#### Rendering

- [Reversing the screen colours](#b-dec-vt100-rendering-decscnm-reverses-screen)
- [A wide line drawn at normal width again](#b-dec-vt100-rendering-decswl-draws-single-width-again)
- [An erased wide line drawn at normal width again](#b-dec-vt100-rendering-erase-draws-single-width-again)

<a id="b-dec-vt100-rendering-decscnm-reverses-screen"></a>

##### [Reversing the screen colours](../dec-vt100/rendering/decscnm-reverses-screen/README.md)

Screen reversal exchanges the foreground and background for the whole page. This demo draws NORMAL COLOURS and then reverses the screen.

**In practice.** A brief reversal of the screen gives a visible warning when a bell would be hard to hear.

**Expected result.** The page has a light background and dark letters, including NORMAL COLOURS on row 6. The dark default background should have become light across the entire page.

![Correct result for “Reversing the screen colours”](../../results/media/0b/0b6e7f298293922a7d7078129bb4dbe5ab37d4eeb7bf34436f04556e81633b26.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-2e766576fbf9)

<a id="b-dec-vt100-rendering-decswl-draws-single-width-again"></a>

##### [A wide line drawn at normal width again](../dec-vt100/rendering/decswl-draws-single-width-again/README.md)

Row 5 is first made double width and BIG is written on it. The row is then switched back to single width and a Z is written at column 30. The letters already on the row and the new Z should now be drawn at normal width.

**In practice.** A menu can reuse the row that held its wide title for a line of ordinary instructions. Otherwise only half the words may fit.

**Expected result.** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. A Z twice as wide, about halfway across the screen, means the row stayed wide.

![Correct result for “A wide line drawn at normal width again”](../../results/media/1f/1fe9caa5c41468ee8167c24cc56f5fac39224fdeeb77077382b750187f749234.png)

*Passing demo on **xterm acting as an eight-bit VT220**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-32391fc50ca0)

<a id="b-dec-vt100-rendering-erase-draws-single-width-again"></a>

##### [An erased wide line drawn at normal width again](../dec-vt100/rendering/erase-draws-single-width-again/README.md)

Row 5 is first made double width and WIDE is written on it. The screen, or the part from row 4 down, is then erased, which returns every completely erased line to single width. BIG and a Z at column 30 written afterwards should be drawn at normal width.

**In practice.** Clearing the screen after showing a wide banner returns every cleared row to normal letter width so the next prompt does not appear stretched.

**Expected result.** BIG at normal width at the left edge of row 5, and a normal-width Z at column 30 of the same row. Wide letters on row 5 mean the erase did not return the line to single width.

![Correct result for “An erased wide line drawn at normal width again”](../../results/media/40/40d8ccd8096b001cdd996fbfaedbed0a92e174a64c4d60827487e3b3d183ea47.png)

*Passing demo on **xterm acting as an eight-bit VT220**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-f08e970579a4)

<a id="from-dec-vt100-area-reports"></a>

#### Reports

<a id="b-dec-vt100-reports-cpr-honours-origin-mode"></a>

##### [Cursor reports inside a scrolling region (origin mode)](../dec-vt100/reports/cpr-honours-origin-mode/README.md)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**In practice.** A form can record the row of an unfinished field and jump back to it later. It needn’t add the height of the fixed header to the number in the reply.

**Expected result.** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Correct result for “Cursor reports inside a scrolling region (origin mode)”](../dec-vt100/reports/cpr-honours-origin-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](st/_tests-1.md#c-d8e5b97d88c6)

<a id="from-dec-vt100-area-reset"></a>

#### Reset

- [How long a full reset keeps the terminal from answering](#b-dec-vt100-reset-ris-reply-timing)
- [A full reset removes the scrolling region](#b-dec-vt100-reset-ris-resets-margins-and-origin-mode)
- [The screen-alignment test pattern](#b-dec-vt100-reset-decaln-fills-screen-with-e)
- [The test pattern also removes the scrolling region](#b-dec-vt100-reset-decaln-resets-margins-and-origin-mode)

<a id="b-dec-vt100-reset-ris-reply-timing"></a>

##### [How long a full reset keeps the terminal from answering](../dec-vt100/reset/ris-reply-timing/README.md)

A full reset makes a VT100 run its power-on self-test, and DEC's guide warns that characters arriving during it are thrown away. This check measures that pause. It resets the terminal, asks for the cursor position on a fixed timetable, notes when the first answer comes back and counts every answer. It then waits for a quiet line before reading the screen state once. The same timetable without the reset is the comparison. This is a measurement for the test suite's own use, not a conformance check.

**In practice.** A login script that sends its prompt too soon after a reset may lose the first few letters while the terminal runs its self-test.

**Expected result.** The top rows explain the check: rows 5 to 10 were a scrolling region with origin mode on, then the terminal was fully reset and left alone for ten seconds before it was asked three times where its cursor was. Row 15 is empty: a line written there before the reset was erased by it. The bottom row starts with the letter A, written after a jump to row 99, and after a gap reads "&lt;- A belongs here". If an answer is missing or the jump does not reach the bottom row, the check stops before the picture is taken and reports why, including how long the terminal stayed silent.

![Correct result for “How long a full reset keeps the terminal from answering”](../../results/media/dd/dd229b95d5bcb71ee3c3a3471b293ba81573ec351ac56daaf37d469607e20984.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 5 tests](st/_tests-1.md#c-832cbc6012c2)

<a id="b-dec-vt100-reset-ris-resets-margins-and-origin-mode"></a>

##### [A full reset removes the scrolling region](../dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md)

The full-reset command puts the terminal back as it was at power-on: the screen is cleared, the cursor goes home, any scrolling region is removed and origin mode is switched off. Settings the user chose in the terminal's setup screen (such as automatic wrapping and tab stops) come back from that setup, so they are not checked here.

**In practice.** If a crashed program leaves a three-line scrolling area behind, a reset lets the shell use the whole screen again.

**Expected result.** The screen was reset with a scrolling region (rows 5 to 10) and origin mode on; afterwards this explanation was drawn and the letter A written after a jump to row 99. A covers the dot at the start of the bottom row. When the region or origin mode survives the reset, A lands on row 10 or is mixed into the explanation, and the dot stays visible.

![Correct result for “A full reset removes the scrolling region”](../../results/media/95/95c7c848c218e7a8f07a5471c6a43635582015770ee4c714243d435637c247c8.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-0ad7ab82deeb)

<a id="b-dec-vt100-reset-decaln-fills-screen-with-e"></a>

##### [The screen-alignment test pattern](../dec-vt100/reset/decaln-fills-screen-with-e/README.md)

DEC service engineers used a test pattern that fills the whole screen with the letter E to adjust the picture. Terminal test suites use the same command to fill the screen quickly, so emulators are expected to support it.

**In practice.** On a cathode-ray display, a technician could check the alignment of the letters at the corners against those in the middle.

**Expected result.** The whole screen is filled with the letter E, except for a box in the middle holding this explanation. A star sits in the top-left corner: it was written right after the pattern was drawn, so the cursor was at home. When the pattern is not supported, the screen is empty around the box; when the cursor stays where it was, the star is elsewhere.

![Correct result for “The screen-alignment test pattern”](../dec-vt100/reset/decaln-fills-screen-with-e/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-13e20751e80b)

<a id="b-dec-vt100-reset-decaln-resets-margins-and-origin-mode"></a>

##### [The test pattern also removes the scrolling region](../dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md)

Drawing the screen-alignment pattern puts the terminal back into whole-screen addressing: any scrolling region is removed and origin mode is switched off. Test programs use the pattern as a quick way to start from a known screen, so the cursor rules afterwards must be the ordinary ones.

**In practice.** A diagnostic program can follow the alignment pattern with a check of all four corners, even if the last application left a narrow scrolling region.

**Expected result.** The screen is full of E's except a box in the middle holding this explanation. The bottom-left corner shows the letter A instead of an E: before the pattern, rows 5 to 10 were a scrolling region with origin mode on, and A was written after a jump to row 99 once the pattern had been drawn. When the region or origin mode survives, A replaces an E at the start of row 10 instead and the bottom-left corner shows E.

![Correct result for “The test pattern also removes the scrolling region”](../dec-vt100/reset/decaln-resets-margins-and-origin-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-3f2850bce549)

<a id="from-dec-vt100-area-scroll"></a>

#### Scrolling

- [Setting a scrolling region sends the cursor home](#b-dec-vt100-scroll-decstbm-homes-cursor)
- [Setting a scrolling region with origin mode on sends the cursor to the top of the region](#b-dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode)
- [A scrolling region must be at least two rows](#b-dec-vt100-scroll-decstbm-rejects-single-line-region)
- [Leaving out the region's limits means the whole screen](#b-dec-vt100-scroll-decstbm-defaults-to-full-screen)
- [Index: moving down one row](#b-dec-vt100-scroll-ind-moves-down-one-line)
- [Moving down at the bottom of the region keeps the cursor there](#b-dec-vt100-scroll-ind-stays-on-bottom-margin)
- [Scrolling up moves only the rows of the scrolling region](#b-dec-vt100-scroll-ind-scrolls-only-the-region)
- [Moving up at the top of the region keeps the cursor there](#b-dec-vt100-scroll-ri-stays-on-top-margin)
- [Scrolling down moves only the rows of the scrolling region](#b-dec-vt100-scroll-ri-scrolls-only-the-region)
- [Outside the scrolling region nothing scrolls](#b-dec-vt100-scroll-index-outside-region-never-scrolls)

<a id="b-dec-vt100-scroll-decstbm-homes-cursor"></a>

##### [Setting a scrolling region sends the cursor home](../dec-vt100/scroll/decstbm-homes-cursor/README.md)

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**In practice.** An editor that changes the margins to make room for a help line must then move the cursor back to the insertion point.

**Expected result.** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Correct result for “Setting a scrolling region sends the cursor home”](../dec-vt100/scroll/decstbm-homes-cursor/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-281b172e4391)

<a id="b-dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

##### [Setting a scrolling region with origin mode on sends the cursor to the top of the region](../dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**In practice.** A mail reader using origin mode can set aside rows 6 to 20 for a message and start writing the first sentence on row 6 without another cursor move.

**Expected result.** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Correct result for “Setting a scrolling region with origin mode on sends the cursor to the top of the region”](../dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-167bf4a4e1ab)

<a id="b-dec-vt100-scroll-decstbm-rejects-single-line-region"></a>

##### [A scrolling region must be at least two rows](../dec-vt100/scroll/decstbm-rejects-single-line-region/README.md)

The smallest scrolling region a DEC terminal accepts is two rows. A request for a one-row region, or one whose bottom is above its top, is ignored completely: the old region stays and the cursor stays where it was.

**In practice.** When a split pane shrinks to one row, the editor must handle scrolling itself. An attempt to set equal margins leaves the old region in force.

**Expected result.** Two bars of = mark a region, rows 5 to 10. The letter A covers the dot on row 7, where the cursor was when a one-row region (row 8 only) was requested: the request did nothing. B covers the dot on row 10: it was written after moving the cursor down 20 rows from A, which stops at the old region's last row. When the bad request is obeyed, A lands in the top-left corner, and B lands below the bars.

![Correct result for “A scrolling region must be at least two rows”](../dec-vt100/scroll/decstbm-rejects-single-line-region/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-1a75f0283c6a)

<a id="b-dec-vt100-scroll-decstbm-defaults-to-full-screen"></a>

##### [Leaving out the region's limits means the whole screen](../dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md)

When a program sets a scrolling region but leaves out its top or bottom row, the terminal uses the top or bottom of the screen. Sending it with no numbers at all is how programs switch the region off again before they exit.

**In practice.** Before exiting, a pager sends the margin command with no row numbers to restore full-screen scrolling regardless of how tall the window is.

**Expected result.** The letters A and B cover the dots on the bottom row and C covers the dot on row 10. Each was written after moving the cursor down 99 rows: after a region was cleared with no limits (A), after a region with only a top row, 5 (B), and after a region with only a bottom row, 10 (C). When a missing limit is not taken as the edge of the screen, a letter stops on an earlier row and its dot stays visible.

![Correct result for “Leaving out the region's limits means the whole screen”](../dec-vt100/scroll/decstbm-defaults-to-full-screen/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](st/_tests-1.md#c-419d3ecdf382)

<a id="b-dec-vt100-scroll-ind-moves-down-one-line"></a>

##### [Index: moving down one row](../dec-vt100/scroll/ind-moves-down-one-line/README.md)

With the terminal's new-line setting off, index moves the cursor straight down one row, keeping its column. Later DEC terminals keep that column even with the setting on, but the VT100 is documented as an exception, so this check uses the setting off.

**In practice.** A box-drawing routine can print a vertical bar character, step back one column with backspace, and move straight down the same column with an index command.

**Expected result.** The letters A and B cover the dots on rows 6 and 10, column 20: A was written after one index from row 5, B after two from row 8. When index does not move the cursor, the letters land on rows 5 and 8; when it also returns to the first column, they land at the start of the row.

![Correct result for “Index: moving down one row”](../dec-vt100/scroll/ind-moves-down-one-line/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-44828d952f83)

<a id="b-dec-vt100-scroll-ind-stays-on-bottom-margin"></a>

##### [Moving down at the bottom of the region keeps the cursor there](../dec-vt100/scroll/ind-stays-on-bottom-margin/README.md)

When the cursor is on the last row of the scrolling region and the program moves down a row, the text in the region scrolls up and the cursor stays on that last row. This is how a terminal keeps showing new output at the bottom of a window.

**In practice.** A live log pane sitting on its bottom row sends index commands as new lines arrive, scrolling older rows up while keeping the cursor on that bottom line.

**Expected result.** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region, ending with 3 on row 10, the region's last row: each digit was written after an index at the bottom row, so the earlier ones moved up with the scroll. Nothing is below the lower bar. When the cursor leaves the region, the digits land below the lower bar.

![Correct result for “Moving down at the bottom of the region keeps the cursor there”](../dec-vt100/scroll/ind-stays-on-bottom-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 5 tests](st/_tests-1.md#c-fc12023db9b0)

<a id="b-dec-vt100-scroll-ind-scrolls-only-the-region"></a>

##### [Scrolling up moves only the rows of the scrolling region](../dec-vt100/scroll/ind-scrolls-only-the-region/README.md)

When text scrolls inside a scrolling region, only the rows of the region move up; a header above it and a status line below it stay exactly where they are. Without a region the whole screen scrolls, which is what makes an ordinary command line move up as output arrives.

**In practice.** An installer can leave a progress bar on the bottom row while a list of installed files scrolls above it.

**Expected result.** The line "above the region" stays on row 4 and "below the region" on row 11. Between them the region rows now read "region row 7" to "region row 10", followed by two empty rows, because the region scrolled up twice. When the whole screen scrolls instead, the outside lines move up too or disappear; when nothing scrolls, the rows still start with "region row 5".

![Correct result for “Scrolling up moves only the rows of the scrolling region”](../dec-vt100/scroll/ind-scrolls-only-the-region/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 5 tests](st/_tests-1.md#c-e8b799b73e8c)

<a id="b-dec-vt100-scroll-ri-stays-on-top-margin"></a>

##### [Moving up at the top of the region keeps the cursor there](../dec-vt100/scroll/ri-stays-on-top-margin/README.md)

Reverse index moves the cursor up one row. When the cursor is already on the first row of the scrolling region, the region's text scrolls down instead and the cursor stays on that first row, which is how programs insert a line at the top of a window.

**In practice.** When a reader scrolls back one line, the editor only has to supply the newly exposed text at the top of the page.

**Expected result.** Two bars of = mark the region, rows 5 to 10. The digits 1, 2 and 3 form a staircase inside the region going up to 3 on row 5, the region's first row: each was written after a reverse index on that row, so the earlier ones moved down with the scroll. Nothing is above the upper bar. When the cursor leaves the region, the digits land above the upper bar.

![Correct result for “Moving up at the top of the region keeps the cursor there”](../dec-vt100/scroll/ri-stays-on-top-margin/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-a98097a9f385)

<a id="b-dec-vt100-scroll-ri-scrolls-only-the-region"></a>

##### [Scrolling down moves only the rows of the scrolling region](../dec-vt100/scroll/ri-scrolls-only-the-region/README.md)

Reverse index at the top of a scrolling region pushes the region's rows down by one and opens an empty row at its top; rows outside the region stay where they are. Editors use it to scroll a window backwards while keeping their header and status line fixed.

**In practice.** Scrolling backwards inside a mail reader's message pane shifts only the middle band of rows, holding both the top folder bar and bottom help line steady.

**Expected result.** The line "above the region" stays on row 4 and "below the region" on row 11. Between them rows 5 and 6 are empty and "region row 5" to "region row 8" now sit on rows 7 to 10, because the region scrolled down twice. When the whole screen scrolls instead, the outside lines move down too; when nothing scrolls, the region still starts with "region row 5" on row 5.

![Correct result for “Scrolling down moves only the rows of the scrolling region”](../dec-vt100/scroll/ri-scrolls-only-the-region/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-95d6b8f3f554)

<a id="b-dec-vt100-scroll-index-outside-region-never-scrolls"></a>

##### [Outside the scrolling region nothing scrolls](../dec-vt100/scroll/index-outside-region-never-scrolls/README.md)

Once a scrolling region is set, only the region scrolls. If the cursor has been placed on a row outside the region, for example on a status line at the bottom, line feeds and reverse index move it but never scroll anything: at the edge of the screen the cursor simply stays put.

**In practice.** Writing a notice on a status line below the scrolling region never nudges the document above it even if a stray line feed slips into the text.

**Expected result.** The title stays on the top row and the line "bottom row: must stay on row 24" stays on the bottom row. The letter L covers the dot at the end of the bottom row (written after a line feed there) and R covers the dot at the end of the top row (written after a reverse index there). Two bars of = mark the region, rows 5 to 10, which must be unchanged. When the screen scrolls, the title or the bottom line moves and a letter lands one row away from its dot.

![Correct result for “Outside the scrolling region nothing scrolls”](../dec-vt100/scroll/index-outside-region-never-scrolls/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](st/_tests-1.md#c-5af0bf24d983)

<a id="from-dec-vt100-area-sgr"></a>

#### Text styles

- [Text styles add up](#b-dec-vt100-sgr-sgr-attributes-combine)
- [A text style stays on when the cursor moves](#b-dec-vt100-sgr-sgr-persists-across-cursor-moves)
- [Erasing leaves plain blanks, whatever the style](#b-dec-vt100-sgr-erase-leaves-cells-unattributed)

<a id="b-dec-vt100-sgr-sgr-attributes-combine"></a>

##### [Text styles add up](../dec-vt100/sgr/sgr-attributes-combine/README.md)

With the Advanced Video Option fitted, bold, underline, blinking and reverse video are separate switches. Turning one on does not turn another off, so a program can show a word both bold and underlined. The base VT100 without that add-on cannot display these combinations.

**In practice.** A manual viewer can turn on bold for a heading and add underline to a filename inside it so that word shows both styles together.

**Expected result.** Row 6 shows ALL bold, underlined and reversed, flashing on and off. Row 8 shows BU bold and underlined, switched on one after the other, and staying steady. If styles replace each other rather than adding up, one or more of these effects is missing.

![Correct result for “Text styles add up”](../dec-vt100/sgr/sgr-attributes-combine/exemplar.gif)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](st/_tests-1.md#c-5dde64890321)

<a id="b-dec-vt100-sgr-sgr-persists-across-cursor-moves"></a>

##### [A text style stays on when the cursor moves](../dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md)

Once a style such as reverse video is on, every character written gets it until the program switches it off, even after the cursor jumps elsewhere or starts a new line. Programs that draw a highlighted block line by line depend on not having to repeat the style each time.

**In practice.** A menu panel turns reverse video on once and jumps across several rows to paint a solid highlighted box without repeating the style code on every line.

**Expected result.** The words one, two and three are all in reverse video: reverse video was switched on once before one, and the cursor then jumped to row 8 for two and started a new line for three. When the style is dropped on a cursor move, two or three comes out in ordinary letters.

![Correct result for “A text style stays on when the cursor moves”](../dec-vt100/sgr/sgr-persists-across-cursor-moves/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-aa7401041aa3)

<a id="b-dec-vt100-sgr-erase-leaves-cells-unattributed"></a>

##### [Erasing leaves plain blanks, whatever the style](../dec-vt100/sgr/erase-leaves-cells-unattributed/README.md)

When part of the screen is erased while a style such as reverse video is on, the erased area becomes ordinary empty space, not a bar of reversed blanks. Programs that erase a line while highlighting is on rely on not leaving coloured bars behind.

**In practice.** A highlighted menu item can shrink from “Save a copy” to “Save”. Erasing the tail removes the rest of the highlight too.

**Expected result.** Rows 6 and 8 each show the word keep followed by empty space: the rest of each row was erased (with an erase-line and an erase-display command) while reverse video was on. When erasing uses the current style, the erased part shows as a long light bar.

![Correct result for “Erasing leaves plain blanks, whatever the style”](../dec-vt100/sgr/erase-leaves-cells-unattributed/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-2a338987290e)

<a id="from-dec-vt100-area-tabs"></a>

#### Tab stops

<a id="b-dec-vt100-tabs-ht-stops-at-last-column"></a>

##### [A tab past the last tab stop stops at the right edge](../dec-vt100/tabs/ht-stops-at-last-column/README.md)

A tab moves the cursor to the next tab stop. When there are no more stops on the line, a DEC terminal moves the cursor to the last column and keeps it there, even with automatic wrapping on; it never continues onto the next line. Programs that line up columns with tabs depend on a tab never breaking a line.

**In practice.** A table writer can use a final tab to reach the right edge. If it still has a field to print, it must check how much room remains.

**Expected result.** On row 6, with tab stops only at columns 20 and 40, the digits 1, 2 and 3 cover the dots at columns 20, 40 and 80 (the far right): each was written after one tab. On row 8 the digit 4 covers the dot at the far right: it was written after three tabs from column 75. Row 9 stays empty. When a tab past the last stop wraps, 3 or 4 turns up at the start of the next row.

![Correct result for “A tab past the last tab stop stops at the right edge”](../dec-vt100/tabs/ht-stops-at-last-column/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 4 tests](st/_tests-1.md#c-89a8b1fcf2df)

<a id="from-dec-vt100-area-wrap"></a>

#### Line wrapping

- [Writing in the last column waits before wrapping](#b-dec-vt100-wrap-decawm-pending-wrap)
- [Moving the cursor away cancels a waiting wrap](#b-dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion)
- [Changing the text style keeps a waiting wrap](#b-dec-vt100-wrap-pending-wrap-survives-sgr)
- [With wrapping off, the last column is overwritten](#b-dec-vt100-wrap-decawm-reset-overwrites-last-column)

<a id="b-dec-vt100-wrap-decawm-pending-wrap"></a>

##### [Writing in the last column waits before wrapping](../dec-vt100/wrap/decawm-pending-wrap/README.md)

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**In practice.** A full-screen panel can draw a corner piece in row 24, column 80 without scrolling row 1 off the top because the terminal waits for another printable character before wrapping.

**Expected result.** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Correct result for “Writing in the last column waits before wrapping”](../dec-vt100/wrap/decawm-pending-wrap/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-21d9ac86431f)

<a id="b-dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion"></a>

##### [Moving the cursor away cancels a waiting wrap](../dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md)

After a character lands in the last column, the terminal waits to wrap until the next character arrives. If the program moves the cursor away from that column in between, for example back to the start of the line, the waiting wrap is cancelled and the next character goes where the cursor now is. Programs that redraw a full-width line rely on this to avoid an unwanted jump to the next line.

**In practice.** After writing an 80-character status bar right into the last column, sending a carriage return cancels the waiting wrap so the next update overwrites the same row.

**Expected result.** Row 5 starts with Y and ends with X: X was written in the last column, the cursor went back to the start of the line, and Y was written there. Row 8 ends with "YX": after X the cursor stepped one place left and Y was written there. The dots at the start of rows 6 and 9 stay uncovered. When the wrap is not cancelled, Y appears on row 6 or row 9 instead.

![Correct result for “Moving the cursor away cancels a waiting wrap”](../dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 4 tests](st/_tests-1.md#c-46a26bf434a0)

<a id="b-dec-vt100-wrap-pending-wrap-survives-sgr"></a>

##### [Changing the text style keeps a waiting wrap](../dec-vt100/wrap/pending-wrap-survives-sgr/README.md)

Changing the text style, for example switching reverse video off, does not move the cursor, so it must not cancel a wrap that is waiting in the last column. Programs that write coloured text right up to the edge of the screen depend on the next character still starting the next line.

**In practice.** If a highlighted search result ends in column 80, the first ordinary letter after it belongs at the start of the next line.

**Expected result.** Row 5 ends with X in the last column and row 6 starts with Y, covering the dot there: the style was switched between X and Y. When changing the style cancels the wrap, Y replaces X at the end of row 5 and the dot on row 6 stays visible.

![Correct result for “Changing the text style keeps a waiting wrap”](../dec-vt100/wrap/pending-wrap-survives-sgr/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-5bd80d3791ad)

<a id="b-dec-vt100-wrap-decawm-reset-overwrites-last-column"></a>

##### [With wrapping off, the last column is overwritten](../dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md)

With automatic wrapping switched off, text that runs past the right edge does not continue on the next line: each further character replaces the one in the last column. Programs switch wrapping off to write a long line without disturbing the rows below it.

**In practice.** A process viewer can keep each command on one row, however long its arguments are. It must truncate the text itself if it wants to preserve the first 80 characters.

**Expected result.** Row 5 ends with the letter Z in the last column: "XYZ" was written starting in that column with wrapping off, so Y replaced X and Z replaced Y. Row 6 starts with a dot that nothing covers. When the terminal wraps anyway, Y and Z appear at the start of row 6.

![Correct result for “With wrapping off, the last column is overwritten”](../dec-vt100/wrap/decawm-reset-overwrites-last-column/exemplar.png)

*Passing demo on **Genuine VT100 firmware (emulated)**.*

[Compare terminals on 3 tests](st/_tests-1.md#c-4601d99d7e2e)

</details>

<a id="from-dec-vt102"></a>

<details><summary>From VT102 · 14 behaviours</summary>

[Editing](#from-dec-vt102-area-edit) · [Printer port](#from-dec-vt102-area-printer) · [Reports](#from-dec-vt102-area-reports) · [Reset](#from-dec-vt102-area-reset)

<a id="from-dec-vt102-area-edit"></a>

#### Editing

- [Deleting more characters than the line has left](#b-dec-vt102-edit-dch-clamps-at-line-end)
- [Deleting characters leaves the cursor where it was](#b-dec-vt102-edit-dch-leaves-cursor-in-place)
- [A count of zero deletes or inserts one](#b-dec-vt102-edit-dch-il-dl-zero-means-one)
- [Inserting or deleting a line sends the cursor to the start of the line](#b-dec-vt102-edit-il-dl-move-cursor-to-column-one)
- [Inserting lines inside a scrolling region](#b-dec-vt102-edit-il-stays-inside-scrolling-region)
- [Deleting lines inside a scrolling region](#b-dec-vt102-edit-dl-stays-inside-scrolling-region)
- [Inserting or deleting lines outside the scrolling region does nothing](#b-dec-vt102-edit-il-dl-ignored-outside-scrolling-region)
- [Insert mode drops what is pushed off the right edge](#b-dec-vt102-edit-irm-drops-characters-past-right-edge)
- [Insert mode moves the cursor along as it writes](#b-dec-vt102-edit-irm-cursor-advances-as-in-replace)

<a id="b-dec-vt102-edit-dch-clamps-at-line-end"></a>

##### [Deleting more characters than the line has left](../dec-vt102/edit/dch-clamps-at-line-end/README.md)

A program can ask the terminal to delete characters at the cursor and pull the rest of the line left. When it asks for more characters than the line still holds, the terminal deletes only up to the end of the line, leaving the rest of that line blank. Editors rely on this to clear the tail of a line with one large delete without disturbing the line below.

**In practice.** On an 80-column screen, asking to delete 99 characters clears the rest of the current row. The field below it stays intact.

**Expected result.** Row 6 first held ABCD followed by a long run of x's reaching the right edge. The cursor went to the first x and the terminal was told to delete 99 characters, more than the row had left. Row 6 now reads only ABCD, every x is gone, and row 7 underneath is unchanged. A terminal that ignores an oversized count leaves the x's in place; one that carries the deletion onto the next row eats the start of row 7.

![Correct result for “Deleting more characters than the line has left”](../dec-vt102/edit/dch-clamps-at-line-end/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](st/_tests-1.md#c-25c158098a7a)

<a id="b-dec-vt102-edit-dch-leaves-cursor-in-place"></a>

##### [Deleting characters leaves the cursor where it was](../dec-vt102/edit/dch-leaves-cursor-in-place/README.md)

When a program deletes characters at the cursor, the rest of the line slides left to close the gap and the cursor stays put, now resting on the first character that slid in. Editors depend on this: after deleting a word they type the replacement at the same spot without moving the cursor again.

**In practice.** When replacing a word in place, an editor deletes the old letters at the cursor and immediately sends the new letters at that same unmoved column.

**Expected result.** Row 8 first read "Hello, XXXXworld". The cursor went to the first X, the terminal deleted four characters, and a capital W was then written wherever the cursor had stopped. Row 8 now reads "Hello, World", and the line "Terminal answered:" matches "Correct answer: row 8, column 8" above it. A terminal that moves the cursor while deleting puts the W somewhere else on the row and answers a different position.

![Correct result for “Deleting characters leaves the cursor where it was”](../dec-vt102/edit/dch-leaves-cursor-in-place/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 4 tests](st/_tests-1.md#c-e3f7a9c3320a)

<a id="b-dec-vt102-edit-dch-il-dl-zero-means-one"></a>

##### [A count of zero deletes or inserts one](../dec-vt102/edit/dch-il-dl-zero-means-one/README.md)

Commands that delete characters, insert lines or delete lines take a count. DEC terminals read a count of 0 the same as 1, so the command always does something. Programs that compute the count and send 0 for "just one" rely on this; a terminal that treats 0 as "do nothing" leaves their screens out of date.

**In practice.** A screen library skips sending an insert-line or delete-character command when its computed count is zero because sending zero still shifts one row or cell.

**Expected result.** Each edit below was sent with a count of 0. On row 5 the X has been deleted, so the digits read 1234 without a gap. Under "Insert one blank line above B" a blank row now separates A from B, and C follows B. Under "Delete the X line" the X line is gone, so E sits directly under D. A terminal that treats 0 as "nothing" still shows 12X34, no blank row between A and B, and the X line between D and E.

![Correct result for “A count of zero deletes or inserts one”](../dec-vt102/edit/dch-il-dl-zero-means-one/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 4 tests](st/_tests-1.md#c-ef4d9807103c)

<a id="b-dec-vt102-edit-il-dl-move-cursor-to-column-one"></a>

##### [Inserting or deleting a line sends the cursor to the start of the line](../dec-vt102/edit/il-dl-move-cursor-to-column-one/README.md)

When a program inserts a blank line or deletes a line at the cursor, the cursor stays on that line but moves to its first column, ready for the program to write the new line from the start. A program that assumes this, and writes straight after inserting a line, puts its text in the wrong place on a terminal that leaves the cursor where it was.

**In practice.** An editor can insert a line from the middle of a paragraph. It can then send the new text straight away because the cursor is already at the left edge.

**Expected result.** The cursor was placed in column 40 of row 18 and a blank line was inserted there; the letter I and its label were then written wherever the cursor stood, so they start in column 1 of row 18. Then a line was deleted from column 40 of row 21, and the letter D with its label starts in column 1 of row 21. Both "Terminal answered:" lines match the "Correct answer:" lines above them. A terminal that leaves the cursor in column 40 answers column 40 and writes the I and D lines halfway across the screen.

![Correct result for “Inserting or deleting a line sends the cursor to the start of the line”](../dec-vt102/edit/il-dl-move-cursor-to-column-one/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 5 tests](st/_tests-1.md#c-7b25f0517765)

<a id="b-dec-vt102-edit-il-stays-inside-scrolling-region"></a>

##### [Inserting lines inside a scrolling region](../dec-vt102/edit/il-stays-inside-scrolling-region/README.md)

A program can fence off a band of rows, called the scrolling region, and work inside it while the rows above and below stay fixed, as a status bar or a pane in a split screen does. Inserting blank lines inside the band pushes the band's lower lines down; the ones that reach the bottom of the band disappear rather than spilling onto the fixed rows below.

**In practice.** Opening a blank line inside the upper pane of a horizontal split shifts only that pane's rows down while the lower pane stays still.

**Expected result.** Rows 10 to 15 formed a scrolling region and two blank lines were inserted at row 12. Rows 12 and 13 are now blank. The lines that said "moves down two rows" sit on rows 14 and 15, which is what their text says. The two lines marked "must vanish" are gone, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pushes the row 16 line down to row 18 and keeps the "must vanish" lines on the screen.

![Correct result for “Inserting lines inside a scrolling region”](../dec-vt102/edit/il-stays-inside-scrolling-region/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](st/_tests-1.md#c-7155659d8bd7)

<a id="b-dec-vt102-edit-dl-stays-inside-scrolling-region"></a>

##### [Deleting lines inside a scrolling region](../dec-vt102/edit/dl-stays-inside-scrolling-region/README.md)

Inside a scrolling region, the band of rows a program has fenced off, deleting lines pulls the band's lower lines up to close the gap, and blank lines appear at the bottom of the band. Rows below the band, such as a status line, must not be pulled up into it.

**In practice.** Deleting an item in a mail reader's top message list pulls the remaining subject lines up inside that band while leaving the message preview below untouched.

**Expected result.** Rows 10 to 15 formed a scrolling region and two lines were deleted at row 12. The two lines marked "must vanish" are gone. The lines that said "moves up two rows" now sit on rows 12 and 13, which is what their text says, rows 14 and 15 are blank, and the lines on rows 9, 10, 11 and 16 have not moved. A terminal that ignores the region pulls the row 16 line up to row 14 and leaves row 16 empty.

![Correct result for “Deleting lines inside a scrolling region”](../dec-vt102/edit/dl-stays-inside-scrolling-region/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](st/_tests-1.md#c-17f2abc37373)

<a id="b-dec-vt102-edit-il-dl-ignored-outside-scrolling-region"></a>

##### [Inserting or deleting lines outside the scrolling region does nothing](../dec-vt102/edit/il-dl-ignored-outside-scrolling-region/README.md)

When a program has fenced off a band of rows as its scrolling region, the rows outside the band are fixed, for example a title bar or a status line. Asking to insert or delete lines while the cursor is on one of those fixed rows is ignored, so the fixed rows can never be shifted by accident.

**In practice.** A spreadsheet must move the cursor off the frozen heading and into the data before it can open a gap for a new row.

**Expected result.** Rows 6 to 9 formed a scrolling region and the cursor was on row 12, below it, in column 30. The terminal was told to insert one line and then to delete two. Rows 12, 13 and 14 still say they are on rows 12, 13 and 14, and the line "Terminal answered:" matches "Correct answer: row 12, column 30". A terminal that carries out the commands anyway moves or removes those lines and usually answers column 1.

![Correct result for “Inserting or deleting lines outside the scrolling region does nothing”](../dec-vt102/edit/il-dl-ignored-outside-scrolling-region/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 5 tests](st/_tests-1.md#c-0e7ffedee38d)

<a id="b-dec-vt102-edit-irm-drops-characters-past-right-edge"></a>

##### [Insert mode drops what is pushed off the right edge](../dec-vt102/edit/irm-drops-characters-past-right-edge/README.md)

In insert mode, each new character pushes the rest of its line one place to the right instead of writing over it. Whatever is pushed past the right edge of the screen is thrown away; it does not reappear on the next line. Programs that insert text in the middle of a line count on the line below staying as it was.

**In practice.** When you insert a digit into a full row, the figure at the far right falls off the screen. An editor must save it if it belongs on the next row.

**Expected result.** Row 7 ended in ABCDEFGH at the right edge of the screen. In insert mode, 1234 was written just before the A: the letters slid right, so row 7 now ends in 1234ABCD at the right edge, and EFGH were dropped. Row 8 is unchanged. A terminal without insert mode writes over the letters and shows 1234EFGH; one that wraps the pushed letters shows EFGH at the start of row 8.

![Correct result for “Insert mode drops what is pushed off the right edge”](../dec-vt102/edit/irm-drops-characters-past-right-edge/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](st/_tests-1.md#c-4a9fc58647db)

<a id="b-dec-vt102-edit-irm-cursor-advances-as-in-replace"></a>

##### [Insert mode moves the cursor along as it writes](../dec-vt102/edit/irm-cursor-advances-as-in-replace/README.md)

In insert mode the terminal makes room for each new character, but the cursor still steps one column to the right after every character, just as when typing over text. Programs rely on this to know where the cursor is after inserting a word, so they can carry on writing without asking.

**In practice.** A line editor can turn insert mode on, send a five-letter word into the middle of a line, and advance its own column count by five without asking where the cursor moved.

**Expected result.** Row 8 read "In insert mode: \[\] &lt;- ..." and the cursor went to the \] before the word "inserted" was written in insert mode. The word now sits between the brackets, the \] and the rest of the sentence moved right, and the line "Terminal answered:" matches "Correct answer: row 8, column 26", the column of the \]. A terminal that does not move the cursor while inserting answers column 18; one without insert mode writes over the \] and the text after it.

![Correct result for “Insert mode moves the cursor along as it writes”](../dec-vt102/edit/irm-cursor-advances-as-in-replace/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 3 tests](st/_tests-1.md#c-067a0418c845)

<a id="from-dec-vt102-area-printer"></a>

#### Printer port

- [Printing the displayed page](#b-dec-vt102-printer-mc-zero-prints-screen)
- [Sending raw text to the printer](#b-dec-vt102-printer-mc-five-routes-to-printer)
- [Returning from the printer to the screen](#b-dec-vt102-printer-mc-four-resumes-display)

<a id="b-dec-vt102-printer-mc-zero-prints-screen"></a>

##### [Printing the displayed page](../dec-vt102/printer/mc-zero-prints-screen/README.md)

The program writes SCREEN at the top of an otherwise blank 24-row page and requests a screen print. The printer sink should receive the displayed text and line endings.

**In practice.** A warehouse operator can print the completed order exactly as it appears on screen. The host needn’t send the order a second time.

**Expected result.** SCREEN stays at the top of the page. Below the explanation, Observed escaped bytes shows what the xterm sink received: a single-width line marker and an attribute reset, SCREEN, another attribute reset and a carriage return with line feed, then a bare carriage return and line feed for each of the 23 empty rows. On a terminal whose print carries plain text only, the expected bytes are SCREEN, a carriage return and a line feed, then a carriage return and line feed for each empty row; a terminal that ends its lines with a line feed alone shows only line feeds there.

![Correct result for “Printing the displayed page”](../../results/media/4c/4cf6cb118c318183907d8c4218992d6dbec04135bd1a2508652724832ae09c99.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-0202cdb83afd)

<a id="b-dec-vt102-printer-mc-five-routes-to-printer"></a>

##### [Sending raw text to the printer](../dec-vt102/printer/mc-five-routes-to-printer/README.md)

Printer-controller mode routes RAW and a carriage-return/line-feed pair to the printer sink instead of treating it as ordinary screen text.

**In practice.** A dispensary program turns printer-controller mode on to stream bottle-label text straight through the terminal to a local label printer without cluttering the screen.

**Expected result.** The printer sink line shows RAW then 0x0D 0x0A, not just a line feed. The explanatory text is drawn only after printer-controller mode is turned off.

![Correct result for “Sending raw text to the printer”](../../results/media/84/8462053c0fa911e8eb4196564ec7bb5836fa7b613cbe5acf5e51a33ab3c75f51.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-91e10a50d705)

<a id="b-dec-vt102-printer-mc-four-resumes-display"></a>

##### [Returning from the printer to the screen](../dec-vt102/printer/mc-four-resumes-display/README.md)

The screen starts with EARLIER. Printer-controller mode sends RAW to the printer without changing that line. After printer-controller mode is turned off, DISPLAY replaces EARLIER on screen and does not go to the printer.

**In practice.** After printing a label, the program can send the prompt for the next item to the screen without wasting another label.

**Expected result.** DISPLAY replaces EARLIER at the top left. The observed printer bytes contain RAW and its carriage-return/line-feed pair, with no DISPLAY text.

![Correct result for “Returning from the printer to the screen”](../../results/media/c4/c43856fbc4b54119f29e82812de3a0909e4529b7bae3d034c05e309564f4633f.png)

*Passing demo on **Native xterm in an isolated X11 window**.*

[Compare terminals on 2 tests](st/_tests-1.md#c-7462f54fdfd4)

<a id="from-dec-vt102-area-reports"></a>

#### Reports

<a id="b-dec-vt100-reports-da1-vt100-parameters-in-dec-vt102"></a>

##### [Identifying as a VT102](../dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt102)

Asked what kind of device it is, a VT102 answers with the code for a VT102. Programs use the answer to tell a VT102 from a VT100, and so to know they can use the VT102's extra editing functions: deleting characters, inserting and deleting lines, and insert mode.

**In practice.** An editor starting up checks for the VT102 identity code before using character-delete and line-insert commands in place of full-screen redraws.

**Expected result.** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 6 c, matching the correct answer printed below it. A VT100-style answer such as ESC \[ ? 1 ; 2 c, or any other code, means the terminal is not identifying as a VT102.

![Correct result for “Identifying as a VT102”](../dec-vt100/reports/da1-vt100-parameters/in-dec-vt102/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 2 tests](st/_tests-1.md#c-05f7220b7f01)

<a id="from-dec-vt102-area-reset"></a>

#### Reset

<a id="b-dec-vt102-reset-ris-resets-insert-mode"></a>

##### [A full reset turns insert mode off](../dec-vt102/reset/ris-resets-insert-mode/README.md)

A full reset puts the terminal back to how it was when it was switched on. Insert mode cannot be chosen in the VT102's set-up screen, so after a reset it is always off and new characters type over old ones. A program that resets the terminal before it starts relies on this; if insert mode survived, everything it wrote over old text would push that text along instead.

**In practice.** Sending a full reset after an editor crashes with insert mode switched on restores normal typing over old text so the next prompt stops pushing stale letters right.

**Expected result.** Insert mode was switched on, the terminal was fully reset (which also clears the screen), and then this explanation was drawn. Row 8 first read "XXXXX &lt;- HELLO must replace these five X's"; then HELLO was written at the start of row 8. Row 8 now reads "HELLO &lt;- HELLO must replace these five X's" with no X left. If insert mode survived the reset, the X's are pushed right and row 8 reads "HELLOXXXXX &lt;- ...".

![Correct result for “A full reset turns insert mode off”](../dec-vt102/reset/ris-resets-insert-mode/exemplar.png)

*Passing demo with **xterm acting as a VT102** as a stand-in.*

[Compare terminals on 2 tests](st/_tests-1.md#c-90f55f968d6c)

</details>

<a id="results"></a>

## Results

**[Compare individual tests](st/_tests-1.md)** · [All targets](../../README.md). Select a terminal for its results or a count to see those tests.

| Terminal | Passed / applicable | Failed | Unsupported | Inconclusive | Blocked |
|---|--:|--:|--:|--:|--:|
| [Alacritty](st/alacritty.md) | [256/323](st/alacritty.md) | [52](st/alacritty.md#tests-failed) | 0 | [9](st/alacritty.md#tests-inconclusive) | [6](st/alacritty.md#tests-blocked) |
| [common-term (cross-check)](st/common-term.md) | [302/323](st/common-term.md) | [15](st/common-term.md#tests-failed) | 0 | [6](st/common-term.md#tests-inconclusive) | 0 |
| [contour](st/contour.md) | [293/323](st/contour.md) | [22](st/contour.md#tests-failed) | 0 | [6](st/contour.md#tests-inconclusive) | [2](st/contour.md#tests-blocked) |
| [foot](st/foot.md) | [287/323](st/foot.md) | [21](st/foot.md#tests-failed) | 0 | [9](st/foot.md#tests-inconclusive) | [6](st/foot.md#tests-blocked) |
| [Ghostty](st/ghostty.md) | [299/323](st/ghostty.md) | [15](st/ghostty.md#tests-failed) | 0 | [9](st/ghostty.md#tests-inconclusive) | 0 |
| [libghostty-vt (engine)](st/ghostty-vt.md) | [300/323](st/ghostty-vt.md) | [12](st/ghostty-vt.md#tests-failed) | 0 | [11](st/ghostty-vt.md#tests-inconclusive) | 0 |
| [kitty](st/kitty.md) | [282/323](st/kitty.md) | [32](st/kitty.md#tests-failed) | 0 | [9](st/kitty.md#tests-inconclusive) | 0 |
| [rio](st/rio.md) | [253/323](st/rio.md) | [48](st/rio.md#tests-failed) | 0 | [16](st/rio.md#tests-inconclusive) | [6](st/rio.md#tests-blocked) |
| [st](st/st.md) | [273/323](st/st.md) | [40](st/st.md#tests-failed) | 0 | [7](st/st.md#tests-inconclusive) | [3](st/st.md#tests-blocked) |
| [VT100 (emulated)](st/terminal-simulator-vt100.md) | [249/321](st/terminal-simulator-vt100.md) | [58](st/terminal-simulator-vt100.md#tests-failed) | 0 | [14](st/terminal-simulator-vt100.md#tests-inconclusive) | 0 |
| [tmux in xterm](st/tmux-in-xterm.md) | [267/323](st/tmux-in-xterm.md) | [45](st/tmux-in-xterm.md#tests-failed) | 0 | [11](st/tmux-in-xterm.md#tests-inconclusive) | 0 |
| [rxvt-unicode](st/urxvt.md) | [270/323](st/urxvt.md) | [48](st/urxvt.md#tests-failed) | 0 | [5](st/urxvt.md#tests-inconclusive) | 0 |
| [WezTerm](st/wezterm.md) | [283/323](st/wezterm.md) | [28](st/wezterm.md#tests-failed) | 0 | [12](st/wezterm.md#tests-inconclusive) | 0 |
| [WezTerm (kitty keys)](st/wezterm-kitty-keyboard.md) | [281/323](st/wezterm-kitty-keyboard.md) | [28](st/wezterm-kitty-keyboard.md#tests-failed) | 0 | [14](st/wezterm-kitty-keyboard.md#tests-inconclusive) | 0 |
| [xterm](st/xterm.md) | [315/323](st/xterm.md) | [8](st/xterm.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT102](st/xterm-102.md) | [309/323](st/xterm-102.md) | [14](st/xterm-102.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220](st/xterm-220.md) | [315/321](st/xterm-220.md) | [6](st/xterm-220.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (8-bit)](st/xterm-220-8bit.md) | [315/321](st/xterm-220-8bit.md) | [6](st/xterm-220-8bit.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT220 (German)](st/xterm-220-nrcs.md) | [313/321](st/xterm-220-nrcs.md) | [6](st/xterm-220-nrcs.md#tests-failed) | 0 | [2](st/xterm-220-nrcs.md#tests-inconclusive) | 0 |
| [xterm VT220 (UDK)](st/xterm-220-udk.md) | [317/321](st/xterm-220-udk.md) | [2](st/xterm-220-udk.md#tests-failed) | 0 | [2](st/xterm-220-udk.md#tests-inconclusive) | 0 |
| [xterm VT320](st/xterm-320.md) | [315/321](st/xterm-320.md) | [6](st/xterm-320.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT420](st/xterm-420.md) | [315/321](st/xterm-420.md) | [6](st/xterm-420.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT520](st/xterm-520.md) | [315/321](st/xterm-520.md) | [6](st/xterm-520.md#tests-failed) | 0 | 0 | 0 |
| [xterm VT525](st/xterm-525.md) | [313/321](st/xterm-525.md) | [6](st/xterm-525.md#tests-failed) | 0 | [2](st/xterm-525.md#tests-inconclusive) | 0 |

The total includes unsupported, blocked and inconclusive tests. Unsupported applies to the requested feature or report. A blocked test lacked a prerequisite, confirmed input or a usable run. An inconclusive test ran without enough evidence for a verdict. Tests that do not apply to a configuration are excluded.

<details><summary>Compare whole behaviours from direct runs</summary>

A behaviour can involve several tests. This table groups them by behaviour and shows runs made for this standard. The totals above also count identical tests that the same terminal ran for other standards.

Each row is one behaviour that the st (suckless simple terminal) scorecard counts, and each column is a terminal with its own scorecard for it, in the order of the [overview](../../README.md). A mark opens that terminal's scorecard at the behaviour; the behaviour's name opens its page in the [behaviour library](../README.md). No result is taken from another terminal or another standard.

✅ passed · ❌ failed · 🚫 not supported · ➖ does not apply · ❔ no definite result, followed by the reason. ‡ cannot be run on this route; opens the scorecard, which names the route gaps. These are not failures and count in neither part of passed/total. A blank cell has no result on that behaviour scorecard. The last row, “gave a definite result”, counts for each terminal how many of the behaviours that apply gave a definite result, out of how many apply.

| behaviour | [Alacritty](../../results/alacritty/st.card.md) | [common-term · cross-checks only](../../results/common-term/st.card.md) | [contour](../../results/contour/st.card.md) | [foot](../../results/foot/st.card.md) | [Ghostty](../../results/ghostty/st.card.md) | [libghostty-vt](../../results/ghostty-vt/st.card.md) | [kitty](../../results/kitty/st.card.md) | [rio](../../results/rio/st.card.md) | [st](../../results/st/st.card.md) | [VT100 (emulated)](../../results/terminal-simulator-vt100/st.card.md) | [tmux in xterm](../../results/tmux-in-xterm/st.card.md) | [rxvt-unicode](../../results/urxvt/st.card.md) | [WezTerm](../../results/wezterm/st.card.md) | [wezterm-kitty-keyboard](../../results/wezterm-kitty-keyboard/st.card.md) | [xterm](../../results/xterm/st.card.md) | [xterm VT102](../../results/xterm-102/st.card.md) | [xterm VT220](../../results/xterm-220/st.card.md) | [xterm VT220 (8-bit)](../../results/xterm-220-8bit/st.card.md) | [xterm VT220 (German)](../../results/xterm-220-nrcs/st.card.md) | [xterm VT220 (UDK)](../../results/xterm-220-udk/st.card.md) | [xterm VT320](../../results/xterm-320/st.card.md) | [xterm VT420](../../results/xterm-420/st.card.md) | [xterm VT520](../../results/xterm-520/st.card.md) | [xterm VT525](../../results/xterm-525/st.card.md) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| [Deleting more characters than the line has left](../dec-vt102/edit/dch-clamps-at-line-end/README.md) <sub>`dec-vt102/edit/dch-clamps-at-line-end`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt102-edit-dch-clamps-at-line-end) |  |  | [✅](../../results/st/st.card.md#dec-vt102-edit-dch-clamps-at-line-end) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Deleting characters leaves the cursor where it was](../dec-vt102/edit/dch-leaves-cursor-in-place/README.md) <sub>`dec-vt102/edit/dch-leaves-cursor-in-place`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt102-edit-dch-leaves-cursor-in-place) |  |  | [✅](../../results/st/st.card.md#dec-vt102-edit-dch-leaves-cursor-in-place) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [A count of zero deletes or inserts one](../dec-vt102/edit/dch-il-dl-zero-means-one/README.md) <sub>`dec-vt102/edit/dch-il-dl-zero-means-one`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/st.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt102-edit-dch-il-dl-zero-means-one) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Inserting or deleting a line sends the cursor to the start of the line](../dec-vt102/edit/il-dl-move-cursor-to-column-one/README.md) <sub>`dec-vt102/edit/il-dl-move-cursor-to-column-one`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) |  |  | [❌](../../results/st/st.card.md#dec-vt102-edit-il-dl-move-cursor-to-column-one) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Inserting lines inside a scrolling region](../dec-vt102/edit/il-stays-inside-scrolling-region/README.md) <sub>`dec-vt102/edit/il-stays-inside-scrolling-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt102-edit-il-stays-inside-scrolling-region) |  |  | [✅](../../results/st/st.card.md#dec-vt102-edit-il-stays-inside-scrolling-region) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Deleting lines inside a scrolling region](../dec-vt102/edit/dl-stays-inside-scrolling-region/README.md) <sub>`dec-vt102/edit/dl-stays-inside-scrolling-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt102-edit-dl-stays-inside-scrolling-region) |  |  | [✅](../../results/st/st.card.md#dec-vt102-edit-dl-stays-inside-scrolling-region) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Inserting or deleting lines outside the scrolling region does nothing](../dec-vt102/edit/il-dl-ignored-outside-scrolling-region/README.md) <sub>`dec-vt102/edit/il-dl-ignored-outside-scrolling-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) |  |  | [✅](../../results/st/st.card.md#dec-vt102-edit-il-dl-ignored-outside-scrolling-region) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Insert mode drops what is pushed off the right edge](../dec-vt102/edit/irm-drops-characters-past-right-edge/README.md) <sub>`dec-vt102/edit/irm-drops-characters-past-right-edge`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt102-edit-irm-drops-characters-past-right-edge) |  |  | [✅](../../results/st/st.card.md#dec-vt102-edit-irm-drops-characters-past-right-edge) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Insert mode moves the cursor along as it writes](../dec-vt102/edit/irm-cursor-advances-as-in-replace/README.md) <sub>`dec-vt102/edit/irm-cursor-advances-as-in-replace`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) |  |  | [✅](../../results/st/st.card.md#dec-vt102-edit-irm-cursor-advances-as-in-replace) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Printing the displayed page](../dec-vt102/printer/mc-zero-prints-screen/README.md) <sub>`dec-vt102/printer/mc-zero-prints-screen`</sub> |  |  |  |  |  | [❔ cannot be checked here](../../results/ghostty-vt/st.card.md#dec-vt102-printer-mc-zero-prints-screen) |  |  | [❌](../../results/st/st.card.md#dec-vt102-printer-mc-zero-prints-screen) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Sending raw text to the printer](../dec-vt102/printer/mc-five-routes-to-printer/README.md) <sub>`dec-vt102/printer/mc-five-routes-to-printer`</sub> |  |  |  |  |  | [❔ cannot be checked here](../../results/ghostty-vt/st.card.md#dec-vt102-printer-mc-five-routes-to-printer) |  |  | [❌](../../results/st/st.card.md#dec-vt102-printer-mc-five-routes-to-printer) | [❔ not checked yet](../../results/terminal-simulator-vt100/st.card.md#dec-vt102-printer-mc-five-routes-to-printer) |  |  |  |  |  |  | [✅](../../results/xterm-220/st.card.md#dec-vt102-printer-mc-five-routes-to-printer) | [✅](../../results/xterm-220-8bit/st.card.md#dec-vt102-printer-mc-five-routes-to-printer) | [✅](../../results/xterm-220-nrcs/st.card.md#dec-vt102-printer-mc-five-routes-to-printer) | [✅](../../results/xterm-220-udk/st.card.md#dec-vt102-printer-mc-five-routes-to-printer) | [✅](../../results/xterm-320/st.card.md#dec-vt102-printer-mc-five-routes-to-printer) | [✅](../../results/xterm-420/st.card.md#dec-vt102-printer-mc-five-routes-to-printer) | [✅](../../results/xterm-520/st.card.md#dec-vt102-printer-mc-five-routes-to-printer) | [✅](../../results/xterm-525/st.card.md#dec-vt102-printer-mc-five-routes-to-printer) |
| [Returning from the printer to the screen](../dec-vt102/printer/mc-four-resumes-display/README.md) <sub>`dec-vt102/printer/mc-four-resumes-display`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/st.card.md#dec-vt102-printer-mc-four-resumes-display) |  |  | [❌](../../results/st/st.card.md#dec-vt102-printer-mc-four-resumes-display) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [A full reset turns insert mode off](../dec-vt102/reset/ris-resets-insert-mode/README.md) <sub>`dec-vt102/reset/ris-resets-insert-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt102-reset-ris-resets-insert-mode) |  |  | [✅](../../results/st/st.card.md#dec-vt102-reset-ris-resets-insert-mode) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Drawing boxes with the line-drawing characters](../dec-vt100/charset/special-graphics-draws-lines/README.md) <sub>`dec-vt100/charset/special-graphics-draws-lines`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-charset-special-graphics-draws-lines) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-charset-special-graphics-draws-lines) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [The British character set shows a pound sign for #](../dec-vt100/charset/scs-uk-set-shows-pound/README.md) <sub>`dec-vt100/charset/scs-uk-set-shows-pound`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-charset-scs-uk-set-shows-pound) |  |  | [❔ not checked yet](../../results/st/st.card.md#dec-vt100-charset-scs-uk-set-shows-pound) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Jumping past the edge of the screen stops at the edge](../dec-vt100/cursor/cup-clamps-to-screen/README.md) <sub>`dec-vt100/cursor/cup-clamps-to-screen`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-cup-clamps-to-screen) |  |  | [✅](../../results/st/st.card.md#dec-vt100-cursor-cup-clamps-to-screen) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [A zero row or column in a cursor jump means 1](../dec-vt100/cursor/cup-zero-parameter-means-one/README.md) <sub>`dec-vt100/cursor/cup-zero-parameter-means-one`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) |  |  | [✅](../../results/st/st.card.md#dec-vt100-cursor-cup-zero-parameter-means-one) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Cursor jumps inside a scrolling region (origin mode)](../dec-vt100/cursor/cup-honours-origin-mode/README.md) <sub>`dec-vt100/cursor/cup-honours-origin-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-cup-honours-origin-mode) |  |  | [❔ blocked by another check](../../results/st/st.card.md#dec-vt100-cursor-cup-honours-origin-mode) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving the cursor up stops at the top of the scrolling region](../dec-vt100/cursor/cuu-stops-at-top-margin/README.md) <sub>`dec-vt100/cursor/cuu-stops-at-top-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-cuu-stops-at-top-margin) |  |  | [❌](../../results/st/st.card.md#dec-vt100-cursor-cuu-stops-at-top-margin) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving the cursor down stops at the bottom of the scrolling region](../dec-vt100/cursor/cud-stops-at-bottom-margin/README.md) <sub>`dec-vt100/cursor/cud-stops-at-bottom-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-cud-stops-at-bottom-margin) |  |  | [❌](../../results/st/st.card.md#dec-vt100-cursor-cud-stops-at-bottom-margin) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving the cursor right stops at the right edge](../dec-vt100/cursor/cuf-stops-at-right-margin/README.md) <sub>`dec-vt100/cursor/cuf-stops-at-right-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-cuf-stops-at-right-margin) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-cursor-cuf-stops-at-right-margin) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving the cursor left stops at the left edge](../dec-vt100/cursor/cub-stops-at-left-margin/README.md) <sub>`dec-vt100/cursor/cub-stops-at-left-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-cub-stops-at-left-margin) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-cursor-cub-stops-at-left-margin) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [A cursor move of zero steps moves one step](../dec-vt100/cursor/cursor-moves-treat-zero-as-one/README.md) <sub>`dec-vt100/cursor/cursor-moves-treat-zero-as-one`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-cursor-moves-treat-zero-as-one) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-cursor-cursor-moves-treat-zero-as-one) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving the cursor never scrolls the screen](../dec-vt100/cursor/cursor-moves-never-scroll/README.md) <sub>`dec-vt100/cursor/cursor-moves-never-scroll`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-cursor-moves-never-scroll) |  |  | [✅](../../results/st/st.card.md#dec-vt100-cursor-cursor-moves-never-scroll) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Backspace in the first column stays put](../dec-vt100/cursor/bs-stops-at-left-margin/README.md) <sub>`dec-vt100/cursor/bs-stops-at-left-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-bs-stops-at-left-margin) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-cursor-bs-stops-at-left-margin) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Vertical tab and form feed act as a line feed](../dec-vt100/cursor/vt-and-ff-act-as-line-feed/README.md) <sub>`dec-vt100/cursor/vt-and-ff-act-as-line-feed`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-vt-and-ff-act-as-line-feed) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-cursor-vt-and-ff-act-as-line-feed) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Saving and restoring the cursor position](../dec-vt100/cursor/decsc-saves-cursor-position/README.md) <sub>`dec-vt100/cursor/decsc-saves-cursor-position`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-decsc-saves-cursor-position) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-cursor-decsc-saves-cursor-position) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Saving and restoring the text style](../dec-vt100/cursor/decsc-saves-graphic-rendition/README.md) <sub>`dec-vt100/cursor/decsc-saves-graphic-rendition`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-decsc-saves-graphic-rendition) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Saving and restoring the character set](../dec-vt100/cursor/decsc-saves-character-set/README.md) <sub>`dec-vt100/cursor/decsc-saves-character-set`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-decsc-saves-character-set) |  |  | [❌](../../results/st/st.card.md#dec-vt100-cursor-decsc-saves-character-set) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Saving and restoring origin mode](../dec-vt100/cursor/decsc-saves-origin-mode/README.md) <sub>`dec-vt100/cursor/decsc-saves-origin-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-cursor-decsc-saves-origin-mode) |  |  | [❔ blocked by another check](../../results/st/st.card.md#dec-vt100-cursor-decsc-saves-origin-mode) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Erasing part of the screen leaves the cursor where it is](../dec-vt100/erase/ed-leaves-cursor-in-place/README.md) <sub>`dec-vt100/erase/ed-leaves-cursor-in-place`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-erase-ed-leaves-cursor-in-place) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-erase-ed-leaves-cursor-in-place) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Clearing the whole screen does not move the cursor](../dec-vt100/erase/ed-two-leaves-cursor-in-place/README.md) <sub>`dec-vt100/erase/ed-two-leaves-cursor-in-place`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-erase-ed-two-leaves-cursor-in-place) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-erase-ed-two-leaves-cursor-in-place) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Erasing part of a line leaves the cursor where it is](../dec-vt100/erase/el-leaves-cursor-in-place/README.md) <sub>`dec-vt100/erase/el-leaves-cursor-in-place`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-erase-el-leaves-cursor-in-place) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-erase-el-leaves-cursor-in-place) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Arrow keys switch their reports](../dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md) <sub>`dec-vt100/keyboard/decckm-selects-cursor-encoding`</sub> |  |  |  |  | [‡](../../results/ghostty/st.card.md) | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-keyboard-decckm-selects-cursor-encoding) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [The keypad can send application reports](../dec-vt100/keyboard/deckpam-selects-application-keypad/README.md) <sub>`dec-vt100/keyboard/deckpam-selects-application-keypad`</sub> |  |  |  |  | [‡](../../results/ghostty/st.card.md) | [❌](../../results/ghostty-vt/st.card.md#dec-vt100-keyboard-deckpam-selects-application-keypad) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [The keypad returns to numbers](../dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md) <sub>`dec-vt100/keyboard/deckpnm-restores-numeric-keypad`</sub> |  |  |  |  | [‡](../../results/ghostty/st.card.md) | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-keyboard-deckpnm-restores-numeric-keypad) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [New-line mode also applies to vertical tab and form feed](../dec-vt100/modes/lnm-applies-to-vt-and-ff/README.md) <sub>`dec-vt100/modes/lnm-applies-to-vt-and-ff`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-modes-lnm-applies-to-vt-and-ff) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-modes-lnm-applies-to-vt-and-ff) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Switching the whole screen to dark-on-light](../dec-vt100/modes/decscnm-is-a-mode/README.md) <sub>`dec-vt100/modes/decscnm-is-a-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-modes-decscnm-is-a-mode) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-modes-decscnm-is-a-mode) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Reversing the screen colours](../dec-vt100/rendering/decscnm-reverses-screen/README.md) <sub>`dec-vt100/rendering/decscnm-reverses-screen`</sub> | [❔ not checked yet](../../results/alacritty/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [✅](../../results/common-term/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/contour/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/foot/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/ghostty/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ cannot be checked here](../../results/ghostty-vt/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/kitty/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/rio/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [✅](../../results/st/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/terminal-simulator-vt100/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/tmux-in-xterm/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/urxvt/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/wezterm/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/wezterm-kitty-keyboard/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/xterm/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/xterm-102/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/xterm-220/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/xterm-220-8bit/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/xterm-220-nrcs/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/xterm-220-udk/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/xterm-320/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/xterm-420/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/xterm-520/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) | [❔ not checked yet](../../results/xterm-525/st.card.md#dec-vt100-rendering-decscnm-reverses-screen) |
| [A wide line drawn at normal width again](../dec-vt100/rendering/decswl-draws-single-width-again/README.md) <sub>`dec-vt100/rendering/decswl-draws-single-width-again`</sub> |  |  |  |  |  | [❔ not checked yet](../../results/ghostty-vt/st.card.md#dec-vt100-rendering-decswl-draws-single-width-again) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [An erased wide line drawn at normal width again](../dec-vt100/rendering/erase-draws-single-width-again/README.md) <sub>`dec-vt100/rendering/erase-draws-single-width-again`</sub> |  |  |  |  |  | [❔ not checked yet](../../results/ghostty-vt/st.card.md#dec-vt100-rendering-erase-draws-single-width-again) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Cursor reports inside a scrolling region (origin mode)](../dec-vt100/reports/cpr-honours-origin-mode/README.md) <sub>`dec-vt100/reports/cpr-honours-origin-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-reports-cpr-honours-origin-mode) |  |  | [❌](../../results/st/st.card.md#dec-vt100-reports-cpr-honours-origin-mode) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Identifying as a VT102](../dec-vt100/reports/da1-vt100-parameters/README.md) <sub>`dec-vt100/reports/da1-vt100-parameters`</sub> | [✅](../../results/alacritty/st.card.md#dec-vt100-reports-da1-vt100-parameters) |  | [❌](../../results/contour/st.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/foot/st.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/ghostty/st.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/ghostty-vt/st.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/kitty/st.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/rio/st.card.md#dec-vt100-reports-da1-vt100-parameters) | [✅](../../results/st/st.card.md#dec-vt100-reports-da1-vt100-parameters) |  | [❌](../../results/tmux-in-xterm/st.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/urxvt/st.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/wezterm/st.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/wezterm-kitty-keyboard/st.card.md#dec-vt100-reports-da1-vt100-parameters) | [❌](../../results/xterm/st.card.md#dec-vt100-reports-da1-vt100-parameters) | [✅](../../results/xterm-102/st.card.md#dec-vt100-reports-da1-vt100-parameters) |  |  |  |  |  |  |  |  |
| [How long a full reset keeps the terminal from answering](../dec-vt100/reset/ris-reply-timing/README.md) <sub>`dec-vt100/reset/ris-reply-timing`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-reset-ris-reply-timing) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [A full reset removes the scrolling region](../dec-vt100/reset/ris-resets-margins-and-origin-mode/README.md) <sub>`dec-vt100/reset/ris-resets-margins-and-origin-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-reset-ris-resets-margins-and-origin-mode) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-reset-ris-resets-margins-and-origin-mode) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [The screen-alignment test pattern](../dec-vt100/reset/decaln-fills-screen-with-e/README.md) <sub>`dec-vt100/reset/decaln-fills-screen-with-e`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-reset-decaln-fills-screen-with-e) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-reset-decaln-fills-screen-with-e) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [The test pattern also removes the scrolling region](../dec-vt100/reset/decaln-resets-margins-and-origin-mode/README.md) <sub>`dec-vt100/reset/decaln-resets-margins-and-origin-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-reset-decaln-resets-margins-and-origin-mode) |  |  | [❌](../../results/st/st.card.md#dec-vt100-reset-decaln-resets-margins-and-origin-mode) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Setting a scrolling region sends the cursor home](../dec-vt100/scroll/decstbm-homes-cursor/README.md) <sub>`dec-vt100/scroll/decstbm-homes-cursor`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-scroll-decstbm-homes-cursor) |  |  | [✅](../../results/st/st.card.md#dec-vt100-scroll-decstbm-homes-cursor) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Setting a scrolling region with origin mode on sends the cursor to the top of the region](../dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md) <sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) |  |  | [❔ blocked by another check](../../results/st/st.card.md#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [A scrolling region must be at least two rows](../dec-vt100/scroll/decstbm-rejects-single-line-region/README.md) <sub>`dec-vt100/scroll/decstbm-rejects-single-line-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) |  |  | [❔ blocked by another check](../../results/st/st.card.md#dec-vt100-scroll-decstbm-rejects-single-line-region) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Leaving out the region's limits means the whole screen](../dec-vt100/scroll/decstbm-defaults-to-full-screen/README.md) <sub>`dec-vt100/scroll/decstbm-defaults-to-full-screen`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-scroll-decstbm-defaults-to-full-screen) |  |  | [❔ blocked by another check](../../results/st/st.card.md#dec-vt100-scroll-decstbm-defaults-to-full-screen) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Index: moving down one row](../dec-vt100/scroll/ind-moves-down-one-line/README.md) <sub>`dec-vt100/scroll/ind-moves-down-one-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-scroll-ind-moves-down-one-line) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-scroll-ind-moves-down-one-line) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving down at the bottom of the region keeps the cursor there](../dec-vt100/scroll/ind-stays-on-bottom-margin/README.md) <sub>`dec-vt100/scroll/ind-stays-on-bottom-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-scroll-ind-stays-on-bottom-margin) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-scroll-ind-stays-on-bottom-margin) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Scrolling up moves only the rows of the scrolling region](../dec-vt100/scroll/ind-scrolls-only-the-region/README.md) <sub>`dec-vt100/scroll/ind-scrolls-only-the-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-scroll-ind-scrolls-only-the-region) |  |  | [✅](../../results/st/st.card.md#dec-vt100-scroll-ind-scrolls-only-the-region) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving up at the top of the region keeps the cursor there](../dec-vt100/scroll/ri-stays-on-top-margin/README.md) <sub>`dec-vt100/scroll/ri-stays-on-top-margin`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-scroll-ri-stays-on-top-margin) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-scroll-ri-stays-on-top-margin) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Scrolling down moves only the rows of the scrolling region](../dec-vt100/scroll/ri-scrolls-only-the-region/README.md) <sub>`dec-vt100/scroll/ri-scrolls-only-the-region`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-scroll-ri-scrolls-only-the-region) |  |  | [✅](../../results/st/st.card.md#dec-vt100-scroll-ri-scrolls-only-the-region) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Outside the scrolling region nothing scrolls](../dec-vt100/scroll/index-outside-region-never-scrolls/README.md) <sub>`dec-vt100/scroll/index-outside-region-never-scrolls`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-scroll-index-outside-region-never-scrolls) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-scroll-index-outside-region-never-scrolls) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Text styles add up](../dec-vt100/sgr/sgr-attributes-combine/README.md) <sub>`dec-vt100/sgr/sgr-attributes-combine`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-sgr-sgr-attributes-combine) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-sgr-sgr-attributes-combine) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [A text style stays on when the cursor moves](../dec-vt100/sgr/sgr-persists-across-cursor-moves/README.md) <sub>`dec-vt100/sgr/sgr-persists-across-cursor-moves`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-sgr-sgr-persists-across-cursor-moves) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-sgr-sgr-persists-across-cursor-moves) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Erasing leaves plain blanks, whatever the style](../dec-vt100/sgr/erase-leaves-cells-unattributed/README.md) <sub>`dec-vt100/sgr/erase-leaves-cells-unattributed`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-sgr-erase-leaves-cells-unattributed) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-sgr-erase-leaves-cells-unattributed) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [A tab past the last tab stop stops at the right edge](../dec-vt100/tabs/ht-stops-at-last-column/README.md) <sub>`dec-vt100/tabs/ht-stops-at-last-column`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-tabs-ht-stops-at-last-column) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-tabs-ht-stops-at-last-column) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Writing in the last column waits before wrapping](../dec-vt100/wrap/decawm-pending-wrap/README.md) <sub>`dec-vt100/wrap/decawm-pending-wrap`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-wrap-decawm-pending-wrap) |  |  | [✅](../../results/st/st.card.md#dec-vt100-wrap-decawm-pending-wrap) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving the cursor away cancels a waiting wrap](../dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion/README.md) <sub>`dec-vt100/wrap/pending-wrap-cleared-by-cursor-motion`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) |  |  | [✅](../../results/st/st.card.md#dec-vt100-wrap-pending-wrap-cleared-by-cursor-motion) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Changing the text style keeps a waiting wrap](../dec-vt100/wrap/pending-wrap-survives-sgr/README.md) <sub>`dec-vt100/wrap/pending-wrap-survives-sgr`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-wrap-pending-wrap-survives-sgr) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-wrap-pending-wrap-survives-sgr) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [With wrapping off, the last column is overwritten](../dec-vt100/wrap/decawm-reset-overwrites-last-column/README.md) <sub>`dec-vt100/wrap/decawm-reset-overwrites-last-column`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#dec-vt100-wrap-decawm-reset-overwrites-last-column) |  |  | [❔ not every required step measured](../../results/st/st.card.md#dec-vt100-wrap-decawm-reset-overwrites-last-column) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving back one character](../ecma-48/controls/bs-moves-back-one-position/README.md) <sub>`ecma-48/controls/bs-moves-back-one-position`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-controls-bs-moves-back-one-position) |  |  | [✅](../../results/st/st.card.md#ecma-48-controls-bs-moves-back-one-position) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Returning to the start of a line](../ecma-48/controls/cr-moves-to-line-home/README.md) <sub>`ecma-48/controls/cr-moves-to-line-home`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-controls-cr-moves-to-line-home) |  |  | [✅](../../results/st/st.card.md#ecma-48-controls-cr-moves-to-line-home) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving down without returning left](../ecma-48/controls/lf-moves-to-following-line/README.md) <sub>`ecma-48/controls/lf-moves-to-following-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-controls-lf-moves-to-following-line) |  |  | [✅](../../results/st/st.card.md#ecma-48-controls-lf-moves-to-following-line) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Keeping the column during a vertical tab](../ecma-48/controls/vt-preserves-character-position/README.md) <sub>`ecma-48/controls/vt-preserves-character-position`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-controls-vt-preserves-character-position) |  |  | [✅](../../results/st/st.card.md#ecma-48-controls-vt-preserves-character-position) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Keeping the column during a form feed](../ecma-48/controls/ff-preserves-character-position/README.md) <sub>`ecma-48/controls/ff-preserves-character-position`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-controls-ff-preserves-character-position) |  |  | [✅](../../results/st/st.card.md#ecma-48-controls-ff-preserves-character-position) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Jumping the cursor to a row and column](../ecma-48/cursor/cup/README.md) <sub>`ecma-48/cursor/cup`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-cursor-cup) |  |  | [✅](../../results/st/st.card.md#ecma-48-cursor-cup) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Leaving out the row or column of a cursor jump](../ecma-48/cursor/cup-default-parameters/README.md) <sub>`ecma-48/cursor/cup-default-parameters`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-cursor-cup-default-parameters) |  |  | [✅](../../results/st/st.card.md#ecma-48-cursor-cup-default-parameters) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving the cursor up](../ecma-48/cursor/cuu-moves-cursor-up/README.md) <sub>`ecma-48/cursor/cuu-moves-cursor-up`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-cursor-cuu-moves-cursor-up) |  |  | [✅](../../results/st/st.card.md#ecma-48-cursor-cuu-moves-cursor-up) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving the cursor down](../ecma-48/cursor/cud-moves-cursor-down/README.md) <sub>`ecma-48/cursor/cud-moves-cursor-down`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-cursor-cud-moves-cursor-down) |  |  | [✅](../../results/st/st.card.md#ecma-48-cursor-cud-moves-cursor-down) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving the cursor right](../ecma-48/cursor/cuf-moves-cursor-right/README.md) <sub>`ecma-48/cursor/cuf-moves-cursor-right`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-cursor-cuf-moves-cursor-right) |  |  | [✅](../../results/st/st.card.md#ecma-48-cursor-cuf-moves-cursor-right) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Moving the cursor left](../ecma-48/cursor/cub-moves-cursor-left/README.md) <sub>`ecma-48/cursor/cub-moves-cursor-left`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-cursor-cub-moves-cursor-left) |  |  | [✅](../../results/st/st.card.md#ecma-48-cursor-cub-moves-cursor-left) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Jumping the cursor to a row and column (second form)](../ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md) <sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) |  |  | [✅](../../results/st/st.card.md#ecma-48-cursor-hvp-moves-cursor-to-line-and-column) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Deleting characters from a row](../ecma-48/edit/dch-deletes-characters/README.md) <sub>`ecma-48/edit/dch-deletes-characters`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-edit-dch-deletes-characters) |  |  | [✅](../../results/st/st.card.md#ecma-48-edit-dch-deletes-characters) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Inserting blank rows](../ecma-48/edit/il-inserts-blank-lines/README.md) <sub>`ecma-48/edit/il-inserts-blank-lines`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-edit-il-inserts-blank-lines) |  |  | [✅](../../results/st/st.card.md#ecma-48-edit-il-inserts-blank-lines) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Deleting rows](../ecma-48/edit/dl-deletes-lines/README.md) <sub>`ecma-48/edit/dl-deletes-lines`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-edit-dl-deletes-lines) |  |  | [✅](../../results/st/st.card.md#ecma-48-edit-dl-deletes-lines) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Typing in insert mode](../ecma-48/edit/irm-inserts-written-characters/README.md) <sub>`ecma-48/edit/irm-inserts-written-characters`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-edit-irm-inserts-written-characters) |  |  | [✅](../../results/st/st.card.md#ecma-48-edit-irm-inserts-written-characters) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Erasing from the cursor to the end of the screen](../ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md) <sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) |  |  | [✅](../../results/st/st.card.md#ecma-48-erase-ed-zero-erases-to-end-of-screen) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Erasing from the top of the screen to the cursor](../ecma-48/erase/ed-one-erases-from-start-of-screen/README.md) <sub>`ecma-48/erase/ed-one-erases-from-start-of-screen`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) |  |  | [✅](../../results/st/st.card.md#ecma-48-erase-ed-one-erases-from-start-of-screen) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Clearing the whole screen](../ecma-48/erase/ed-two-erases-whole-screen/README.md) <sub>`ecma-48/erase/ed-two-erases-whole-screen`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-erase-ed-two-erases-whole-screen) |  |  | [✅](../../results/st/st.card.md#ecma-48-erase-ed-two-erases-whole-screen) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Erasing from the cursor to the end of the row](../ecma-48/erase/el-zero-erases-to-end-of-line/README.md) <sub>`ecma-48/erase/el-zero-erases-to-end-of-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) |  |  | [✅](../../results/st/st.card.md#ecma-48-erase-el-zero-erases-to-end-of-line) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Erasing from the start of the row to the cursor](../ecma-48/erase/el-one-erases-from-start-of-line/README.md) <sub>`ecma-48/erase/el-one-erases-from-start-of-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-erase-el-one-erases-from-start-of-line) |  |  | [✅](../../results/st/st.card.md#ecma-48-erase-el-one-erases-from-start-of-line) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Erasing the whole row](../ecma-48/erase/el-two-erases-whole-line/README.md) <sub>`ecma-48/erase/el-two-erases-whole-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-erase-el-two-erases-whole-line) |  |  | [✅](../../results/st/st.card.md#ecma-48-erase-el-two-erases-whole-line) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Asking the terminal where the cursor is](../ecma-48/reports/cpr-reply/README.md) <sub>`ecma-48/reports/cpr-reply`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-reports-cpr-reply) |  |  | [✅](../../results/st/st.card.md#ecma-48-reports-cpr-reply) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Asking the terminal what kind of device it is](../ecma-48/reports/da-request-answered/README.md) <sub>`ecma-48/reports/da-request-answered`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-reports-da-request-answered) |  |  | [✅](../../results/st/st.card.md#ecma-48-reports-da-request-answered) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Asking the terminal whether it is working](../ecma-48/reports/dsr-five-answered-with-status/README.md) <sub>`ecma-48/reports/dsr-five-answered-with-status`</sub> | [✅](../../results/alacritty/st.card.md#ecma-48-reports-dsr-five-answered-with-status) |  | [✅](../../results/contour/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/foot/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/ghostty/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/ghostty-vt/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/kitty/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/rio/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/st/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/terminal-simulator-vt100/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/tmux-in-xterm/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/urxvt/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/wezterm/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/wezterm-kitty-keyboard/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-102/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-220/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-220-8bit/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-220-nrcs/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-220-udk/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-320/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-420/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-520/st.card.md#ecma-48-reports-dsr-five-answered-with-status) | [✅](../../results/xterm-525/st.card.md#ecma-48-reports-dsr-five-answered-with-status) |
| [Going to the start of the next row in one step](../ecma-48/scroll/nel-moves-to-start-of-next-line/README.md) <sub>`ecma-48/scroll/nel-moves-to-start-of-next-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) |  |  | [✅](../../results/st/st.card.md#ecma-48-scroll-nel-moves-to-start-of-next-line) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Stepping the cursor up one row](../ecma-48/scroll/ri-moves-cursor-up-one-line/README.md) <sub>`ecma-48/scroll/ri-moves-cursor-up-one-line`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) |  |  | [✅](../../results/st/st.card.md#ecma-48-scroll-ri-moves-cursor-up-one-line) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Bold text](../ecma-48/sgr/sgr-one-selects-bold/README.md) <sub>`ecma-48/sgr/sgr-one-selects-bold`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-sgr-sgr-one-selects-bold) |  |  | [✅](../../results/st/st.card.md#ecma-48-sgr-sgr-one-selects-bold) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Underlined text](../ecma-48/sgr/sgr-four-selects-underline/README.md) <sub>`ecma-48/sgr/sgr-four-selects-underline`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-sgr-sgr-four-selects-underline) |  |  | [✅](../../results/st/st.card.md#ecma-48-sgr-sgr-four-selects-underline) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Blinking text](../ecma-48/sgr/sgr-five-selects-blink/README.md) <sub>`ecma-48/sgr/sgr-five-selects-blink`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-sgr-sgr-five-selects-blink) |  |  | [✅](../../results/st/st.card.md#ecma-48-sgr-sgr-five-selects-blink) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Reverse-video text](../ecma-48/sgr/sgr-seven-selects-negative-image/README.md) <sub>`ecma-48/sgr/sgr-seven-selects-negative-image`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) |  |  | [✅](../../results/st/st.card.md#ecma-48-sgr-sgr-seven-selects-negative-image) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Switching all text styles off at once](../ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md) <sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) |  |  | [✅](../../results/st/st.card.md#ecma-48-sgr-sgr-zero-cancels-all-renditions) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Setting a tab stop](../ecma-48/tabs/hts-sets-tab-stop/README.md) <sub>`ecma-48/tabs/hts-sets-tab-stop`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-tabs-hts-sets-tab-stop) |  |  | [✅](../../results/st/st.card.md#ecma-48-tabs-hts-sets-tab-stop) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Removing one tab stop](../ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md) <sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) |  |  | [✅](../../results/st/st.card.md#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Removing one tab stop with the short form](../ecma-48/tabs/tbc-no-parameter-means-zero/README.md) <sub>`ecma-48/tabs/tbc-no-parameter-means-zero`</sub> |  |  |  |  |  | [❌](../../results/ghostty-vt/st.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) |  |  | [✅](../../results/st/st.card.md#ecma-48-tabs-tbc-no-parameter-means-zero) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Removing all tab stops](../ecma-48/tabs/tbc-three-clears-all-stops/README.md) <sub>`ecma-48/tabs/tbc-three-clears-all-stops`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-48-tabs-tbc-three-clears-all-stops) |  |  | [✅](../../results/st/st.card.md#ecma-48-tabs-tbc-three-clears-all-stops) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Switching the main character set](../ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md) <sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) |  |  | [❔ not every required step measured](../../results/st/st.card.md#ecma-35-designation-scs-into-g0-takes-effect-at-once) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Loading the second character set does not switch to it](../ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md) <sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |  |  | [❔ not every required step measured](../../results/st/st.card.md#ecma-35-designation-scs-into-g1-waits-for-shift-out) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Flipping between the two character sets](../ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md) <sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |  |  | [❔ not every required step measured](../../results/st/st.card.md#ecma-35-designation-locking-shifts-invoke-g0-and-g1) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Switching sets does not forget what was loaded](../ecma-35/designation/designation-survives-locking-shifts/README.md) <sub>`ecma-35/designation/designation-survives-locking-shifts`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-35-designation-designation-survives-locking-shifts) |  |  | [❔ not every required step measured](../../results/st/st.card.md#ecma-35-designation-designation-survives-locking-shifts) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Using character slot G2 until switching back](../ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md) <sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-35-invocation-ls2-invokes-g2-until-shift-in) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Using character slot G2 for just one character](../ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md) <sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-35-invocation-ss2-invokes-g2-for-one-character) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Using character slot G3 until switching back](../ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md) <sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-35-invocation-ls3-invokes-g3-until-shift-in) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| [Using character slot G3 for just one character](../ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md) <sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character`</sub> |  |  |  |  |  | [✅](../../results/ghostty-vt/st.card.md#ecma-35-invocation-ss3-invokes-g3-for-one-character) |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
| gave a definite result | 2 of 109 | 1 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 104 of 109 | 2 of 109 | 2 of 109 | 63 of 109 | 1 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 2 of 109 | 2 of 109 |

See also: [overview](../../README.md) · [test coverage](../coverage.md)

</details>
