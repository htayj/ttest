# How tmux inside xterm did against ECMA-48 Control Functions for Coded Character Sets (5th edition)

The tmux terminal multiplexer running in the "xterm acting as a VT102" window. tmux keeps its own copy of the screen and redraws it through xterm, so these results show how tmux handles what programs send, not how xterm does.

This run recorded outcomes for 23 behaviours: 23 pass.

<sub>Verification of the rules themselves: 23 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `tmux-in-xterm` 3.8 · standard `ecma-48`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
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
| ✅ pass | [Scrolling the screen content up](#ecma-48-scroll-su-moves-content-up) | A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. |
| ✅ pass | [Scrolling the screen content down](#ecma-48-scroll-sd-moves-content-down) | A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. |
| ✅ pass | [Scrolling the content leaves the cursor where it was](#ecma-48-scroll-su-sd-leave-cursor-in-place) | When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. |
| ✅ pass | [Bold text](#ecma-48-sgr-sgr-one-selects-bold) | A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. |
| ✅ pass | [Underlined text](#ecma-48-sgr-sgr-four-selects-underline) | A program can switch on underlining for whatever it writes next, until it switches it off again. |
| ✅ pass | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again. |
| ✅ pass | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back. |
| ✅ pass | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. |
| ✅ pass | [Switching one text style off](#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | A program can switch off just one style, such as underline, while keeping the others, such as bold. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/6/run.lisp.evidence/ecma-48/cursor/cup--demo.svg)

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

<sub>`ecma-48/cursor/cup` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ✅ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/9/run.lisp.evidence/ecma-48/edit/ich-inserts-blank-characters--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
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

![Deleting characters from a row on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/12/run.lisp.evidence/ecma-48/edit/dch-deletes-characters--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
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

![Inserting blank rows on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/15/run.lisp.evidence/ecma-48/edit/il-inserts-blank-lines--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dl-deletes-lines"></a>

## ✅ Deleting rows

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**What you should see:** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Deleting rows on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/18/run.lisp.evidence/ecma-48/edit/dl-deletes-lines--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ✅ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Typing in insert mode on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/21/run.lisp.evidence/ecma-48/edit/irm-inserts-written-characters--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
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

![Erasing from the cursor to the end of the screen on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/24/run.lisp.evidence/ecma-48/erase/ed-zero-erases-to-end-of-screen--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

## ✅ Erasing from the top of the screen to the cursor

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Erasing from the top of the screen to the cursor on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/26/run.lisp.evidence/ecma-48/erase/ed-one-erases-from-start-of-screen--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-two-erases-whole-screen"></a>

## ✅ Clearing the whole screen

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Clearing the whole screen on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/28/run.lisp.evidence/ecma-48/erase/ed-two-erases-whole-screen--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-zero-erases-to-end-of-line"></a>

## ✅ Erasing from the cursor to the end of the row

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Erasing from the cursor to the end of the row on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/31/run.lisp.evidence/ecma-48/erase/el-zero-erases-to-end-of-line--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-one-erases-from-start-of-line"></a>

## ✅ Erasing from the start of the row to the cursor

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Erasing from the start of the row to the cursor on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/33/run.lisp.evidence/ecma-48/erase/el-one-erases-from-start-of-line--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-two-erases-whole-line"></a>

## ✅ Erasing the whole row

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Erasing the whole row on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/35/run.lisp.evidence/ecma-48/erase/el-two-erases-whole-line--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ech-erases-characters-at-cursor"></a>

## ✅ Blanking out a few characters

A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it.

**What you should see:** Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left.

![Blanking out a few characters on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/38/run.lisp.evidence/ecma-48/erase/ech-erases-characters-at-cursor--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/4/run.lisp.evidence/ecma-48/reports/cpr-reply--demo.svg)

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

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-moves-content-up"></a>

## ✅ Scrolling the screen content up

A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. Programs that show a scrolling log or chat in part of the screen use it to make room for new lines without moving the cursor.

**What you should see:** Four lines, each saying which row it was written on (rows 10, 12, 14 and 24), were written and the screen content was then moved up 3 rows. Each line now sits 3 rows higher, next to a marker on its right that names the row it is on: row 7, 9, 11 and 21. Rows 22 to 24 are new and empty. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll in the wrong direction or by the wrong amount leaves them next to blank space.

![Scrolling the screen content up on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/41/run.lisp.evidence/ecma-48/scroll/su-moves-content-up--demo.svg)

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

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/su-moves-content-up/README.md)

<sub>`ecma-48/scroll/su-moves-content-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-moves-content-up#by-count` ✅, `ecma-48/scroll/su-moves-content-up#no-parameter` ✅, `ecma-48/scroll/su-moves-content-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-sd-moves-content-down"></a>

## ✅ Scrolling the screen content down

A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. Pagers and editors use it when you scroll back towards the start of a file, so that only the new top rows have to be drawn.

**What you should see:** Four lines, each saying which row it was written on (rows 5, 7, 9 and 23), were written and the screen content was then moved down 3 rows. The first three lines now sit 3 rows lower, next to markers on their right naming rows 8, 10 and 12; the line written on row 23 was pushed off the bottom and is gone. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll the wrong way or by the wrong amount leaves them next to blank space.

![Scrolling the screen content down on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/44/run.lisp.evidence/ecma-48/scroll/sd-moves-content-down--demo.svg)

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

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/sd-moves-content-down/README.md)

<sub>`ecma-48/scroll/sd-moves-content-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/sd-moves-content-down#by-count` ✅, `ecma-48/scroll/sd-moves-content-down#no-parameter` ✅, `ecma-48/scroll/sd-moves-content-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-sd-leave-cursor-in-place"></a>

## ✅ Scrolling the content leaves the cursor where it was

When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. Programs rely on this to keep writing at the place they expect after scrolling part of the display.

**What you should see:** The cursor was put on row 12, column 40, the content was moved up 5 rows, and the terminal was asked where the cursor is: the line "Terminal answered:" matches "Correct answer: row 12, column 40". Then the content was moved up 3 and down 3 rows and an X was written at the cursor; the X sits between the brackets, which were drawn afterwards around row 12, column 40. When the scroll drags the cursor along, the answer names another row and the X lands above or below the brackets.

![Scrolling the content leaves the cursor where it was on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/47/run.lisp.evidence/ecma-48/scroll/su-sd-leave-cursor-in-place--demo.svg)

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

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/su-sd-leave-cursor-in-place/README.md)

<sub>`ecma-48/scroll/su-sd-leave-cursor-in-place` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-up` ✅, `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-down` ✅, `ecma-48/scroll/su-sd-leave-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ✅ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/49/run.lisp.evidence/ecma-48/sgr/sgr-one-selects-bold--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ✅ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/51/run.lisp.evidence/ecma-48/sgr/sgr-four-selects-underline--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ✅ Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Blinking text on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/53/run.lisp.evidence/ecma-48/sgr/sgr-five-selects-blink--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ✅ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/55/run.lisp.evidence/ecma-48/sgr/sgr-seven-selects-negative-image--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ✅ Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Switching all text styles off at once on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/58/run.lisp.evidence/ecma-48/sgr/sgr-zero-cancels-all-renditions--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

</details>

<a id="ecma-48-sgr-sgr-cancel-codes-clear-one-rendition"></a>

## ✅ Switching one text style off

A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over.

**What you should see:** Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain.

No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.

![Switching one text style off on tmux inside xterm (test demo)](run.lisp.evidence/instances/1/63/run.lisp.evidence/ecma-48/sgr/sgr-cancel-codes-clear-one-rendition--demo.svg)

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

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo`: Readback: setting report (DECRQSS) unavailable: DECRQSS cannot report this setting; Readback: screen checksum (DECRQCRA) read through the tmux pane capture; Readback: screen grid attributes; No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.
- Picture check for snapshot default: visual-unconfirmed (No pixel animation available; drawn by ttest. Animation unobservable; cell attributes are unavailable.).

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
| ecma-48 | 100% (23/23) | 100% (23/23) | 23 | 23 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | 100% (23/23) | 100% (23/23) | 23 | 23 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-48 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?1;2;4c` |
| secondary device attributes (DA2) | `>84;0;0c` |
| version (XTVERSION) | `tmux 3.8` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 1 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |
| tmux pane capture (capture-pane) | `(:calibrated :rows 24 :cols 80 :attributes (:bold :underline :blink :reverse :invisible) :pane "%0" :server 2904649)` |

<details><summary>About this capture</summary>

- Run `2026-12-01T042923Z-e66c`, whole run, recorded 2026-12-01T04:29:23Z.
- Terminal `tmux-in-xterm 3.8` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e76775b3e191ef72f9b5b9e3e8e0e8e1eb66e018`
- Legacy capture: rendering environment unpinned.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- tmux keeps its own copy of the screen, and ttest read that copy out of band (capture-pane) after the terminal had answered a query that came after everything the test had written. On this instance ttest drew a known screen and checked that the capture reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents and the bold, underline, blink, reverse and invisible attributes were read from tmux's model, not from what xterm drew. A capture was used only when every character in it was printable ASCII, so other characters were not read this way; colours in the capture were ignored, and tmux keeps no record of protected cells.
