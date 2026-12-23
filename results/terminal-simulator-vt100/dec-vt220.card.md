# How Genuine VT100 firmware (emulated) did against DEC VT220 (DEC Level 2)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 43 behaviours: 12 pass, 18 fail, 3 unsupported, 10 unobservable. Of the unobservable ones: 7 blocked by another check, 3 not checked yet.

<sub>Verification of the rules themselves: 2 verified; 1 verified-provisional; 32 awaiting re-verification; 8 draft.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `dec-vt220`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 43 of the 164 behaviours in [DEC VT220 (DEC Level 2)](../../library/README.md#dec-vt220). The other 121 have not been run on Genuine VT100 firmware (emulated) for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ❌ fail | [Opening a gap in a row](#ecma-48-edit-ich-inserts-blank-characters) | A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. |
| ⏸️ blocked by another check | [Making room for "zero" characters makes room for one](#dec-vt220-edit-ich-zero-parameter-inserts-one) | Not scored: it relies on [“Opening a gap in a row”](#ecma-48-edit-ich-inserts-blank-characters), which came out fail on this terminal. |
| ❌ fail | [Typing in insert mode](#ecma-48-edit-irm-inserts-written-characters) | A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. |
| ⏸️ blocked by another check | [A soft reset switches typing over back on](#dec-vt220-reset-decstr-resets-insert-mode) | Not scored: it relies on [“Typing in insert mode”](#ecma-48-edit-irm-inserts-written-characters), which came out fail on this terminal. |
| ❌ fail | [Blanking out a few characters](#ecma-48-erase-ech-erases-characters-at-cursor) | A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. |
| ⏸️ blocked by another check | [Erasing "zero" characters erases one](#dec-vt220-erase-ech-zero-parameter-erases-one) | Not scored: it relies on [“Blanking out a few characters”](#ecma-48-erase-ech-erases-characters-at-cursor), which came out fail on this terminal. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ✅ pass | [Saving and restoring the cursor position](#dec-vt100-cursor-decsc-saves-cursor-position) | A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Making room for characters leaves the cursor where it is](#dec-vt220-edit-ich-leaves-cursor-in-place) | A program can open a gap of blank spaces at the cursor, pushing the rest of the line to the right, and then type into the gap. |
| ❌ fail | [Selective erase of the screen spares protected text](#dec-vt220-erase-decsed-skips-protected-cells) | A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. |
| ❌ fail | [Selective erase of a line spares protected text](#dec-vt220-erase-decsel-skips-protected-cells) | Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. |
| ⏸️ blocked by another check | [Saving the cursor also saves whether new text is protected](#dec-vt220-erase-decsc-saves-protection-state) | Not scored: it relies on [“Selective erase of a line spares protected text”](#dec-vt220-erase-decsel-skips-protected-cells), which came out fail on this terminal. |
| ✅ pass | [Ordinary erasing removes protected text too](#dec-vt220-erase-ed-and-el-ignore-protection) | Protecting text only shields it from the special "selective" erase. |
| ✅ pass | [Selective erasing leaves the cursor where it is](#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards. |
| ❌ fail | [Erasing a few characters leaves the cursor where it is](#dec-vt220-erase-ech-leaves-cursor-in-place) | A program can blank out a few characters starting at the cursor, for example to clear the old contents of a short field before typing new ones. |
| ❔ not checked yet | [A loaded Shift-function key sends its text](#dec-vt220-keyboard-decudk-invokes-loaded-string) | The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys.<br>*This could not be checked.* |
| ❌ fail | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ⏸️ blocked by another check | [Asking for a compatibility level that does not exist changes nothing](#dec-vt220-level-decscl-ignores-unsupported-level), [In VT100 mode the soft reset is ignored](#dec-vt220-level-decstr-ignored-at-level-one) | Not scored: they rely on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal. |
| ❌ fail | [Eight-bit replies use a one-byte command prefix](#dec-vt220-level-s8c1t-selects-eight-bit-replies) | A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. |
| ⏸️ blocked by another check | [Seven-bit replies use a two-byte command prefix](#dec-vt220-level-s7c1t-selects-seven-bit-replies) | Not scored: it relies on [“Eight-bit replies use a one-byte command prefix”](#dec-vt220-level-s8c1t-selects-eight-bit-replies), which came out fail on this terminal. |
| ❌ fail | [The compatibility command chooses the reply prefix](#dec-vt220-level-decscl-pc-selects-reply-form) | A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. |
| ❔ not checked yet | [Hiding and showing the cursor](#dec-vt220-modes-dectcem-is-a-mode) | Programs that draw animations, progress bars or full-screen pictures often hide the blinking cursor so it does not flicker around the screen, and show it again when they are done.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [Switching between national and international alphabets](#dec-vt220-modes-decnrcm-is-a-mode) | VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❌ fail | [Hiding the text cursor](#dec-vt220-rendering-dectcem-hides-cursor) | The cursor is positioned between two square brackets and switched off. |
| ❌ fail | [Drawing a small downloaded hollow box](#dec-vt220-rendering-decdld-loads-custom-glyph) | A program can supply its own tiny letter shapes. |
| ❌ fail | [Asking the terminal for its model number and version](#dec-vt220-reports-da2-reply-shape) | Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. |
| 🚫 unsupported | [Asking whether a printer is attached](#dec-vt220-reports-dsr-printer-status-answered) | A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. |
| 🚫 unsupported | [Asking whether the programmable keys are locked](#dec-vt220-reports-dsr-udk-status-answered) | On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. |
| 🚫 unsupported | [Asking which keyboard language is set](#dec-vt220-reports-dsr-keyboard-language-answered) | DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. |
| ❌ fail | [A soft reset does not move the cursor](#dec-vt220-reset-decstr-keeps-cursor-position) | A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. |
| ❌ fail | [A soft reset undoes a scrolling region and relative addressing](#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. |
| ❌ fail | [A soft reset turns automatic wrapping off](#dec-vt220-reset-decstr-turns-autowrap-off) | With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. |
| ❌ fail | [A soft reset makes new text plain and erasable again](#dec-vt220-reset-decstr-resets-character-attributes) | Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. |
| ❌ fail | [A soft reset forgets a saved cursor position](#dec-vt220-reset-decstr-resets-saved-cursor) | A program can save the cursor position and later jump back to it. |
| ❌ fail | [A soft reset brings back ordinary letters](#dec-vt220-reset-decstr-resets-character-sets) | Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on Genuine VT100 firmware (emulated) (test demo)](../media/4f/4f0ac7f5ee3fad620db61de4aea0990f3c1920f9335ff24083e86a37b1076417.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T012456Z-91c5`, primary cold run of a paired acquisition, recorded 2026-12-23T01:24:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9cc5ce1b2debac289fd09ff343297b9f44e3dbec`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 423d3279073b34ee4492b0fd537441a4cd2c2c154bf88ab6ea63504e5aec6c7e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ❌ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on Genuine VT100 firmware (emulated) (test demo)](../media/fc/fcb2876b688fc5b6a89921709c9d2d2e316b9ac6498b37a385425d43562a7953.png)

**What went wrong**

- Test *by-count*: expected row 5 to read “AB  CDEFGHIJ”; row 5 read “ABCDEFGHIJ”
- Test *no-parameter*: expected row 5 to read “AB CDEFGHIJ”; row 5 read “ABCDEFGHIJ”
- Test *demo*: expected row 8 to read “Terminal's result:   ABCDEFGHI     JKLMNOPQRSTUVWXYZ”; row 8 read “Terminal's result:   ABCDEFGHIJKLMNOPQRSTUVWXYZ”

One behaviour on this card relies on this one and was not scored: [Making room for "zero" characters makes room for one](#dec-vt220-edit-ich-zero-parameter-inserts-one).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/ich-inserts-blank-characters#by-count` ❌, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ❌, `ecma-48/edit/ich-inserts-blank-characters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153655Z-21b4`, single session with resets between cases, recorded 2026-12-19T15:36:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ❌ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Typing in insert mode on Genuine VT100 firmware (emulated) (test demo)](../media/99/99119f1c89f4b958f57fdd742e67217ea42633464204181bd0e665f35c7c875e.png)

**What went wrong**

- Test *insert*: expected row 5 to read “ABxyCDEFGHIJ”; row 5 read “ABxyEFGHIJ”
- Test *demo*: expected row 8 to read “Terminal's result:   ABCDEFGHIJ123KLMNOPQRSTUVWXYZ”; row 8 read “Terminal's result:   ABCDEFGHIJ123NOPQRSTUVWXYZ”

One behaviour on this card relies on this one and was not scored: [A soft reset switches typing over back on](#dec-vt220-reset-decstr-resets-insert-mode).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/irm-inserts-written-characters#insert` ❌, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ✅, `ecma-48/edit/irm-inserts-written-characters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153655Z-21b4`, single session with resets between cases, recorded 2026-12-19T15:36:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `ecma-48/edit/irm-inserts-written-characters#insert`: Readback: screen grid
- Note from test `ecma-48/edit/irm-inserts-written-characters#reset-replaces`: Readback: screen grid
- Note from test `ecma-48/edit/irm-inserts-written-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ech-erases-characters-at-cursor"></a>

## ❌ Blanking out a few characters

A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it.

**What you should see:** Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left.

![Blanking out a few characters on Genuine VT100 firmware (emulated) (test demo)](../media/fa/fa132ba8124246a7e85a5f977728cc641fcc5c460928fbaf9598c90b3f8a9189.png)

**What went wrong**

- Test *by-count*: expected row 4 to read “AB    GHIJ”; row 4 read “ABCDEFGHIJ”
- Test *no-parameter*: expected row 4 to read “AB DEFGHIJ”; row 4 read “ABCDEFGHIJ”
- Test *demo*: expected row 7 to read “EEEEEEEEEEEEEEEEEEE          EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE”; row 7 read “EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE”

One behaviour on this card relies on this one and was not scored: [Erasing "zero" characters erases one](#dec-vt220-erase-ech-zero-parameter-erases-one).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ech-erases-characters-at-cursor/README.md)

<sub>`ecma-48/erase/ech-erases-characters-at-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ech-erases-characters-at-cursor#by-count` ❌, `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter` ❌, `ecma-48/erase/ech-erases-characters-at-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153655Z-21b4`, single session with resets between cases, recorded 2026-12-19T15:36:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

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

- Run `2026-12-23T012456Z-91c5`, primary cold run of a paired acquisition, recorded 2026-12-23T01:24:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9cc5ce1b2debac289fd09ff343297b9f44e3dbec`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 423d3279073b34ee4492b0fd537441a4cd2c2c154bf88ab6ea63504e5aec6c7e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on Genuine VT100 firmware (emulated) (test demo)](../media/27/272d723dc9303bcedebd2bbf69f9b3c30ffec7c940f6f8c205d042bd2f48d8f2.png)

Screen measurements for test demo <img src="../media/09/095ec8ab722635e06001432efd57638b773af357ee8262652cee23ee88190b9d.png" alt="VT100 character reference" width="240"> <img src="../media/09/095ec8ab722635e06001432efd57638b773af357ee8262652cee23ee88190b9d.png" alt="VT100 character reference" width="240"> <img src="../media/2c/2c4846563999b767a033e9e42b1f623d04d8e2e52cff8b9969dc5fec0df3bfca.png" alt="VT100 character reference" width="240"> <img src="../media/09/095ec8ab722635e06001432efd57638b773af357ee8262652cee23ee88190b9d.png" alt="VT100 character reference" width="240"> <img src="../media/09/095ec8ab722635e06001432efd57638b773af357ee8262652cee23ee88190b9d.png" alt="VT100 character reference" width="240"> <img src="../media/2c/2c4846563999b767a033e9e42b1f623d04d8e2e52cff8b9969dc5fec0df3bfca.png" alt="VT100 character reference" width="240"> <img src="../media/27/272d723dc9303bcedebd2bbf69f9b3c30ffec7c940f6f8c205d042bd2f48d8f2.png" alt="VT100 cursor blink" width="240"> <img src="../media/27/272d723dc9303bcedebd2bbf69f9b3c30ffec7c940f6f8c205d042bd2f48d8f2.png" alt="VT100 cursor blink" width="240"> <img src="../media/9e/9e60e709e898c92f3eb39dc5722ee21265df7b68576d206cee60ab1f08f48942.png" alt="VT100 cursor blink" width="240"> <img src="../media/27/272d723dc9303bcedebd2bbf69f9b3c30ffec7c940f6f8c205d042bd2f48d8f2.png" alt="VT100 cursor blink" width="240"> <img src="../media/27/272d723dc9303bcedebd2bbf69f9b3c30ffec7c940f6f8c205d042bd2f48d8f2.png" alt="VT100 cursor blink" width="240"> <img src="../media/9e/9e60e709e898c92f3eb39dc5722ee21265df7b68576d206cee60ab1f08f48942.png" alt="VT100 cursor blink" width="240">

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/e9/e9964712c80a10a44ade63bedee78b9d1bc9e0c590ce63394547aaf07d01b1a3.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/f4/f46412964839c1b3a133206e7e88085e7f6861a4cdd97ee3928d4fe8d3e70e38.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/3e/3e4deb782a298d80db723becaa17a6e3da588d88c322cf3094799e48aedfc4f9.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-special-graphics)](../media/d1/d125d9308ea1c80a136efeef32ab4078ae60a1161acd0b05cf712ff8dbb9e371.png)

![Switching the main character set on Genuine VT100 firmware (emulated), enlarged (test designate-special-graphics)](../media/e2/e20a4e70875796c8d61338fc7a3a71c6b11ecc0911474556a0cdee829139df08.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/e0/e0dd510cda3a734373e199be76efcbf96664c54fe42edd3149cc0ac9b4936f03.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/b2/b2d38321fc4aa94be16b98cd304312fe32802501c9ce09708454e13ea7e1f866.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/e4/e48a56b20495186606388c53ef51ec1de9883f3c228bda2da663e743c28cfef0.png)

![Switching the main character set on Genuine VT100 firmware (emulated) (test designate-ascii-again)](../media/5c/5c627b7d484ddc56088030c7175112a9ae4d2f036ed3ad02e2d6fc7b1778a46c.png)

![Switching the main character set on Genuine VT100 firmware (emulated), enlarged (test designate-ascii-again)](../media/91/91dfa2dfb6e0beba89389fb94cfcb200e1d5381762c9dc1ea2176676e2c0fa66.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test designate-special-graphics: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/e9/e9964712c80a10a44ade63bedee78b9d1bc9e0c590ce63394547aaf07d01b1a3.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/3e/3e4deb782a298d80db723becaa17a6e3da588d88c322cf3094799e48aedfc4f9.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test designate-ascii-again: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/e0/e0dd510cda3a734373e199be76efcbf96664c54fe42edd3149cc0ac9b4936f03.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/e4/e48a56b20495186606388c53ef51ec1de9883f3c228bda2da663e743c28cfef0.png" alt="Whole screen with the reference characters added" width="240">.

- Test *designate-special-graphics*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.
- Test *designate-ascii-again*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T110348Z-cb49`, primary cold run of a paired acquisition, recorded 2026-12-20T11:03:48Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 972f9f597eaf502b9f1f086980828efda35ccf5c6be6f087ef8090bef020e9ef.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: glyph comparison
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: glyph comparison
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test demo)](../media/52/52a0b7cb1ee87bf393905e0baffebb554f826086604f91be39ae1bdd15ab523d.png)

Screen measurements for test demo <img src="../media/de/de40c89608794190c68944fba961d36d26d8916cb91fb70ed7b7e13eea47bf87.png" alt="VT100 character reference" width="240"> <img src="../media/de/de40c89608794190c68944fba961d36d26d8916cb91fb70ed7b7e13eea47bf87.png" alt="VT100 character reference" width="240"> <img src="../media/a6/a6c4b5baeefa66b0c1f81acbd8f8a9d35601d9069f5186ef1430b590e93d4b04.png" alt="VT100 character reference" width="240"> <img src="../media/de/de40c89608794190c68944fba961d36d26d8916cb91fb70ed7b7e13eea47bf87.png" alt="VT100 character reference" width="240"> <img src="../media/de/de40c89608794190c68944fba961d36d26d8916cb91fb70ed7b7e13eea47bf87.png" alt="VT100 character reference" width="240"> <img src="../media/a6/a6c4b5baeefa66b0c1f81acbd8f8a9d35601d9069f5186ef1430b590e93d4b04.png" alt="VT100 character reference" width="240"> <img src="../media/52/52a0b7cb1ee87bf393905e0baffebb554f826086604f91be39ae1bdd15ab523d.png" alt="VT100 cursor blink" width="240"> <img src="../media/52/52a0b7cb1ee87bf393905e0baffebb554f826086604f91be39ae1bdd15ab523d.png" alt="VT100 cursor blink" width="240"> <img src="../media/be/bed8a3ed7514c9910039754b4cdec7312b70aab35e12b4bd7ce0095262220927.png" alt="VT100 cursor blink" width="240"> <img src="../media/52/52a0b7cb1ee87bf393905e0baffebb554f826086604f91be39ae1bdd15ab523d.png" alt="VT100 cursor blink" width="240"> <img src="../media/52/52a0b7cb1ee87bf393905e0baffebb554f826086604f91be39ae1bdd15ab523d.png" alt="VT100 cursor blink" width="240"> <img src="../media/be/bed8a3ed7514c9910039754b4cdec7312b70aab35e12b4bd7ce0095262220927.png" alt="VT100 cursor blink" width="240">

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/04/04535ff286e6cbc35664292b0860049362ff1d31c1173b107756136ade9e12e9.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/3d/3d0a271722f945c70d66d6a3563f3e6f8c870ec9c60c429b6c21b7a09d2d77c5.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/5e/5e28ffe7e5bcfb15d7b1118c5d641b59f800f2f0609e6b6c83608fdeab99e7ab.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test so-then-si)](../media/f8/f8a237b3d0ce1babe3df41b8d9fb5bd9045a425a73ff834ee2f7ff6b4d4d6090.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated), enlarged (test so-then-si)](../media/8a/8abcbb939b1f5fef7553b0e6a4f7b9d3f605c9fe96c2dd8a4e6958d48b6143be.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/30/30960f806faf59f6fb8a2f36a74357e6c00a491dee67884d49f52701383b64e1.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/1d/1d63ff92b82053061c878ce7293611419832e9023fb65c23e47f56422b7d637b.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/c6/c6f95c41125b03670e35ffa12f137c9a4bf7d6ed824b1541d437a6b9820e2bda.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated) (test shift-lasts)](../media/36/36e7ad7c98c06557e6d1bf7cf1c53516513000f67be0ed789628096278b39bd3.png)

![Flipping between the two character sets on Genuine VT100 firmware (emulated), enlarged (test shift-lasts)](../media/0a/0a7f872f93915d444026d44e8d8d11542622c36e21b17138b4760e2302ad92f3.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test so-then-si: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/04/04535ff286e6cbc35664292b0860049362ff1d31c1173b107756136ade9e12e9.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/5e/5e28ffe7e5bcfb15d7b1118c5d641b59f800f2f0609e6b6c83608fdeab99e7ab.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test shift-lasts: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/30/30960f806faf59f6fb8a2f36a74357e6c00a491dee67884d49f52701383b64e1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/c6/c6f95c41125b03670e35ffa12f137c9a4bf7d6ed824b1541d437a6b9820e2bda.png" alt="Whole screen with the reference characters added" width="240">.

- Test *so-then-si*: The cells the test wrote look exactly like this terminal's own ─q, pixel for pixel, and not like its qq or its ──. The ─q was also checked against the pinned font.
- Test *shift-lasts*: The rows the test wrote look exactly like this terminal's own ─── / │, pixel for pixel, and not like its qqq / x. The ─── / │ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T110348Z-cb49`, primary cold run of a paired acquisition, recorded 2026-12-20T11:03:48Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 972f9f597eaf502b9f1f086980828efda35ccf5c6be6f087ef8090bef020e9ef.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: glyph comparison
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: glyph comparison
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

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

- Run `2026-12-21T020423Z-66d0`, primary cold run of a paired acquisition, recorded 2026-12-21T02:04:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Genuine VT100 firmware (emulated) (test demo)](../media/1f/1f91322ec9a73858d6c16ec43db23ec0ac3aab43529e89871e60a0d4a0a0ae6e.png)

Screen measurements for test relative-line <img src="../media/3d/3d7d2b017aed2cd3c8575f1e72576d659ffcd3fb0717f0265cda91f33b0062a0.png" alt="cursor on a space" width="240"> <img src="../media/3d/3d7d2b017aed2cd3c8575f1e72576d659ffcd3fb0717f0265cda91f33b0062a0.png" alt="cursor on a space" width="240"> <img src="../media/85/8526fffd6963f9ab8b7b55805a59bc763b47b46e4032f0ca627e0da527fbb023.png" alt="cursor on a space" width="240"> <img src="../media/3d/3d7d2b017aed2cd3c8575f1e72576d659ffcd3fb0717f0265cda91f33b0062a0.png" alt="cursor on a space" width="240"> <img src="../media/3d/3d7d2b017aed2cd3c8575f1e72576d659ffcd3fb0717f0265cda91f33b0062a0.png" alt="cursor on a space" width="240"> <img src="../media/85/8526fffd6963f9ab8b7b55805a59bc763b47b46e4032f0ca627e0da527fbb023.png" alt="cursor on a space" width="240"> <img src="../media/a1/a19d3e06f7dc3aae6fa2a7d390ed53ce68d95f283bd912d4f369ced5b1dd5215.png" alt="cursor on A" width="240"> <img src="../media/a1/a19d3e06f7dc3aae6fa2a7d390ed53ce68d95f283bd912d4f369ced5b1dd5215.png" alt="cursor on A" width="240"> <img src="../media/85/8526fffd6963f9ab8b7b55805a59bc763b47b46e4032f0ca627e0da527fbb023.png" alt="cursor on A" width="240"> <img src="../media/a1/a19d3e06f7dc3aae6fa2a7d390ed53ce68d95f283bd912d4f369ced5b1dd5215.png" alt="cursor on A" width="240"> <img src="../media/a1/a19d3e06f7dc3aae6fa2a7d390ed53ce68d95f283bd912d4f369ced5b1dd5215.png" alt="cursor on A" width="240"> <img src="../media/85/8526fffd6963f9ab8b7b55805a59bc763b47b46e4032f0ca627e0da527fbb023.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/ae/ae293ddfd10d91ed9b135ca6748f5bd2f8f30c516de26e8fc8666bea0090aeaf.png" alt="cursor on a space" width="240"> <img src="../media/ae/ae293ddfd10d91ed9b135ca6748f5bd2f8f30c516de26e8fc8666bea0090aeaf.png" alt="cursor on a space" width="240"> <img src="../media/47/4799681c248020a29cdfdc518044dd55fb018923c3ca650bae6141b8c8211587.png" alt="cursor on a space" width="240"> <img src="../media/ae/ae293ddfd10d91ed9b135ca6748f5bd2f8f30c516de26e8fc8666bea0090aeaf.png" alt="cursor on a space" width="240"> <img src="../media/ae/ae293ddfd10d91ed9b135ca6748f5bd2f8f30c516de26e8fc8666bea0090aeaf.png" alt="cursor on a space" width="240"> <img src="../media/47/4799681c248020a29cdfdc518044dd55fb018923c3ca650bae6141b8c8211587.png" alt="cursor on a space" width="240"> <img src="../media/1e/1eb49c6806e3f444cfc86ff9071e65892c0986c8a7bfb2685fd206ca9555eba3.png" alt="cursor on A" width="240"> <img src="../media/1e/1eb49c6806e3f444cfc86ff9071e65892c0986c8a7bfb2685fd206ca9555eba3.png" alt="cursor on A" width="240"> <img src="../media/47/4799681c248020a29cdfdc518044dd55fb018923c3ca650bae6141b8c8211587.png" alt="cursor on A" width="240"> <img src="../media/1e/1eb49c6806e3f444cfc86ff9071e65892c0986c8a7bfb2685fd206ca9555eba3.png" alt="cursor on A" width="240"> <img src="../media/1e/1eb49c6806e3f444cfc86ff9071e65892c0986c8a7bfb2685fd206ca9555eba3.png" alt="cursor on A" width="240"> <img src="../media/47/4799681c248020a29cdfdc518044dd55fb018923c3ca650bae6141b8c8211587.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="before reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="before reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="after reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="after reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/2e/2ef7d6f9606f593e78b5aff350534c432bb7c12eeec399d754cfad1902e4b3c9.png" alt="cursor on a space" width="240"> <img src="../media/2e/2ef7d6f9606f593e78b5aff350534c432bb7c12eeec399d754cfad1902e4b3c9.png" alt="cursor on a space" width="240"> <img src="../media/6e/6e92c5b6b68e31b014a48216181bdd97b943102ab8634539566655d8c1107f39.png" alt="cursor on a space" width="240"> <img src="../media/2e/2ef7d6f9606f593e78b5aff350534c432bb7c12eeec399d754cfad1902e4b3c9.png" alt="cursor on a space" width="240"> <img src="../media/2e/2ef7d6f9606f593e78b5aff350534c432bb7c12eeec399d754cfad1902e4b3c9.png" alt="cursor on a space" width="240"> <img src="../media/6e/6e92c5b6b68e31b014a48216181bdd97b943102ab8634539566655d8c1107f39.png" alt="cursor on a space" width="240"> <img src="../media/4b/4b662b38b969d50fc204b00502276324d1e975beca5a9cb2a5c784d9ab9c61b2.png" alt="cursor on A" width="240"> <img src="../media/4b/4b662b38b969d50fc204b00502276324d1e975beca5a9cb2a5c784d9ab9c61b2.png" alt="cursor on A" width="240"> <img src="../media/6e/6e92c5b6b68e31b014a48216181bdd97b943102ab8634539566655d8c1107f39.png" alt="cursor on A" width="240"> <img src="../media/4b/4b662b38b969d50fc204b00502276324d1e975beca5a9cb2a5c784d9ab9c61b2.png" alt="cursor on A" width="240"> <img src="../media/4b/4b662b38b969d50fc204b00502276324d1e975beca5a9cb2a5c784d9ab9c61b2.png" alt="cursor on A" width="240"> <img src="../media/6e/6e92c5b6b68e31b014a48216181bdd97b943102ab8634539566655d8c1107f39.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="before reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="before reading the screen" width="240"> <img src="../media/f5/f5ceb9b27c58368510260cea5da478577110c5efcbd8bfdf0973a05bc4cf8d95.png" alt="before reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="before reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="before reading the screen" width="240"> <img src="../media/f5/f5ceb9b27c58368510260cea5da478577110c5efcbd8bfdf0973a05bc4cf8d95.png" alt="before reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="after reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="after reading the screen" width="240"> <img src="../media/f5/f5ceb9b27c58368510260cea5da478577110c5efcbd8bfdf0973a05bc4cf8d95.png" alt="after reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="after reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="after reading the screen" width="240"> <img src="../media/f5/f5ceb9b27c58368510260cea5da478577110c5efcbd8bfdf0973a05bc4cf8d95.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T012456Z-91c5`, primary cold run of a paired acquisition, recorded 2026-12-23T01:24:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9cc5ce1b2debac289fd09ff343297b9f44e3dbec`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 423d3279073b34ee4492b0fd537441a4cd2c2c154bf88ab6ea63504e5aec6c7e.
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

- Run `2026-12-19T153655Z-21b4`, single session with resets between cases, recorded 2026-12-19T15:36:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Genuine VT100 firmware (emulated) (test demo)](../media/b1/b1f6ad233404e80b24a5d8fb864d00221752798b7bb65e2be94b0d5040d599d1.png)

Screen measurements for test home-of-region <img src="../media/df/df3b5c02afe4fbe9740470f36fa97f529a4d4c2879c0c1508c2a482f43b42eee.png" alt="cursor on a space" width="240"> <img src="../media/df/df3b5c02afe4fbe9740470f36fa97f529a4d4c2879c0c1508c2a482f43b42eee.png" alt="cursor on a space" width="240"> <img src="../media/81/81d02fe55e499f3cc577f0af06b269b2abf3a2c6c9f15a56adc938db4134e6b4.png" alt="cursor on a space" width="240"> <img src="../media/df/df3b5c02afe4fbe9740470f36fa97f529a4d4c2879c0c1508c2a482f43b42eee.png" alt="cursor on a space" width="240"> <img src="../media/df/df3b5c02afe4fbe9740470f36fa97f529a4d4c2879c0c1508c2a482f43b42eee.png" alt="cursor on a space" width="240"> <img src="../media/81/81d02fe55e499f3cc577f0af06b269b2abf3a2c6c9f15a56adc938db4134e6b4.png" alt="cursor on a space" width="240"> <img src="../media/b4/b4dae80b3ca72849e65550cff5701c7a4bae92b0811289a638a36b4bab91390f.png" alt="cursor on A" width="240"> <img src="../media/b4/b4dae80b3ca72849e65550cff5701c7a4bae92b0811289a638a36b4bab91390f.png" alt="cursor on A" width="240"> <img src="../media/81/81d02fe55e499f3cc577f0af06b269b2abf3a2c6c9f15a56adc938db4134e6b4.png" alt="cursor on A" width="240"> <img src="../media/b4/b4dae80b3ca72849e65550cff5701c7a4bae92b0811289a638a36b4bab91390f.png" alt="cursor on A" width="240"> <img src="../media/b4/b4dae80b3ca72849e65550cff5701c7a4bae92b0811289a638a36b4bab91390f.png" alt="cursor on A" width="240"> <img src="../media/81/81d02fe55e499f3cc577f0af06b269b2abf3a2c6c9f15a56adc938db4134e6b4.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/9b/9ba43d31cf99389159c7f980ce6b23fddd0446fc4cbfcb857656d0253d86d762.png" alt="cursor on a space" width="240"> <img src="../media/9b/9ba43d31cf99389159c7f980ce6b23fddd0446fc4cbfcb857656d0253d86d762.png" alt="cursor on a space" width="240"> <img src="../media/d4/d431c4dbaf36730c1d73991c178a505e712c6f42556018fe19b6bc238ff6583f.png" alt="cursor on a space" width="240"> <img src="../media/9b/9ba43d31cf99389159c7f980ce6b23fddd0446fc4cbfcb857656d0253d86d762.png" alt="cursor on a space" width="240"> <img src="../media/9b/9ba43d31cf99389159c7f980ce6b23fddd0446fc4cbfcb857656d0253d86d762.png" alt="cursor on a space" width="240"> <img src="../media/d4/d431c4dbaf36730c1d73991c178a505e712c6f42556018fe19b6bc238ff6583f.png" alt="cursor on a space" width="240"> <img src="../media/e2/e2c35516ae74f9504850fa740268bc235fc0e43ea4b987ea230c70b0ba280548.png" alt="cursor on A" width="240"> <img src="../media/e2/e2c35516ae74f9504850fa740268bc235fc0e43ea4b987ea230c70b0ba280548.png" alt="cursor on A" width="240"> <img src="../media/d4/d431c4dbaf36730c1d73991c178a505e712c6f42556018fe19b6bc238ff6583f.png" alt="cursor on A" width="240"> <img src="../media/e2/e2c35516ae74f9504850fa740268bc235fc0e43ea4b987ea230c70b0ba280548.png" alt="cursor on A" width="240"> <img src="../media/e2/e2c35516ae74f9504850fa740268bc235fc0e43ea4b987ea230c70b0ba280548.png" alt="cursor on A" width="240"> <img src="../media/d4/d431c4dbaf36730c1d73991c178a505e712c6f42556018fe19b6bc238ff6583f.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/6d/6d3c03bb6eff296a551d80282f9f06cc30f6c7160f1381eca8c924f0ee143187.png" alt="cursor on a space" width="240"> <img src="../media/6d/6d3c03bb6eff296a551d80282f9f06cc30f6c7160f1381eca8c924f0ee143187.png" alt="cursor on a space" width="240"> <img src="../media/f9/f9f9f7a5c664444d92c39f487644008e83a2d2e37fee9e1a0c8d9b7578e7fef4.png" alt="cursor on a space" width="240"> <img src="../media/6d/6d3c03bb6eff296a551d80282f9f06cc30f6c7160f1381eca8c924f0ee143187.png" alt="cursor on a space" width="240"> <img src="../media/6d/6d3c03bb6eff296a551d80282f9f06cc30f6c7160f1381eca8c924f0ee143187.png" alt="cursor on a space" width="240"> <img src="../media/f9/f9f9f7a5c664444d92c39f487644008e83a2d2e37fee9e1a0c8d9b7578e7fef4.png" alt="cursor on a space" width="240"> <img src="../media/1e/1e4c949a0b3630f8665bc6167b5ee07acc2cd2c734ef678b7c24b87a113af9e7.png" alt="cursor on A" width="240"> <img src="../media/1e/1e4c949a0b3630f8665bc6167b5ee07acc2cd2c734ef678b7c24b87a113af9e7.png" alt="cursor on A" width="240"> <img src="../media/f9/f9f9f7a5c664444d92c39f487644008e83a2d2e37fee9e1a0c8d9b7578e7fef4.png" alt="cursor on A" width="240"> <img src="../media/1e/1e4c949a0b3630f8665bc6167b5ee07acc2cd2c734ef678b7c24b87a113af9e7.png" alt="cursor on A" width="240"> <img src="../media/1e/1e4c949a0b3630f8665bc6167b5ee07acc2cd2c734ef678b7c24b87a113af9e7.png" alt="cursor on A" width="240"> <img src="../media/f9/f9f9f7a5c664444d92c39f487644008e83a2d2e37fee9e1a0c8d9b7578e7fef4.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/ee/ee3e82fbf08216758a49c7614ff134071219d31be0d07eb689130b4acf950a6b.png" alt="cursor on a space" width="240"> <img src="../media/ee/ee3e82fbf08216758a49c7614ff134071219d31be0d07eb689130b4acf950a6b.png" alt="cursor on a space" width="240"> <img src="../media/d0/d0df3c668db14df234e883deccda14ac30d26a5bdbc5c05d8412a2bd3a44e37a.png" alt="cursor on a space" width="240"> <img src="../media/ee/ee3e82fbf08216758a49c7614ff134071219d31be0d07eb689130b4acf950a6b.png" alt="cursor on a space" width="240"> <img src="../media/ee/ee3e82fbf08216758a49c7614ff134071219d31be0d07eb689130b4acf950a6b.png" alt="cursor on a space" width="240"> <img src="../media/d0/d0df3c668db14df234e883deccda14ac30d26a5bdbc5c05d8412a2bd3a44e37a.png" alt="cursor on a space" width="240"> <img src="../media/9b/9b51f2c037472bc669f1e1b9a0e4492f67ae6410fb40bc203a060edba45a5fe3.png" alt="cursor on A" width="240"> <img src="../media/9b/9b51f2c037472bc669f1e1b9a0e4492f67ae6410fb40bc203a060edba45a5fe3.png" alt="cursor on A" width="240"> <img src="../media/d0/d0df3c668db14df234e883deccda14ac30d26a5bdbc5c05d8412a2bd3a44e37a.png" alt="cursor on A" width="240"> <img src="../media/9b/9b51f2c037472bc669f1e1b9a0e4492f67ae6410fb40bc203a060edba45a5fe3.png" alt="cursor on A" width="240"> <img src="../media/9b/9b51f2c037472bc669f1e1b9a0e4492f67ae6410fb40bc203a060edba45a5fe3.png" alt="cursor on A" width="240"> <img src="../media/d0/d0df3c668db14df234e883deccda14ac30d26a5bdbc5c05d8412a2bd3a44e37a.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="after reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T012456Z-91c5`, primary cold run of a paired acquisition, recorded 2026-12-23T01:24:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9cc5ce1b2debac289fd09ff343297b9f44e3dbec`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 423d3279073b34ee4492b0fd537441a4cd2c2c154bf88ab6ea63504e5aec6c7e.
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

- Run `2026-12-21T020423Z-66d0`, primary cold run of a paired acquisition, recorded 2026-12-21T02:04:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-edit-ich-leaves-cursor-in-place"></a>

## ✅ Making room for characters leaves the cursor where it is

A program can open a gap of blank spaces at the cursor, pushing the rest of the line to the right, and then type into the gap. That only works if the cursor stays at the start of the gap, which is what DEC terminals do.

**What you should see:** Row 6 held 0123456789. With the cursor on the 3, a gap of three blanks was opened and then abc was typed. Row 6 must read 012abc3456789: the letters fill the gap exactly. After typing, the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 7", just after the c. A terminal that sends the cursor to the start of the line shows abc at the beginning of row 6, followed by the gap and 3456789, and answers column 4.

![Making room for characters leaves the cursor where it is on Genuine VT100 firmware (emulated) (test demo)](../media/f9/f97a86aa138de605b79a63b24a5a99f957e8c2334e67621e9b59a6ca6f2585ab.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/edit/ich-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/edit/ich-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/edit/ich-leaves-cursor-in-place#cursor` ✅, `dec-vt220/edit/ich-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153003Z-cd6b`, single session with resets between cases, recorded 2026-12-19T15:30:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-edit-ich-zero-parameter-inserts-one"></a>

## ⏸️ Making room for "zero" characters makes room for one

When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. Programs that compute the size of the gap rely on this being consistent.

**What you should see:** Row 6 held 0123456789. With the cursor on the 4, a gap of "0" characters was opened. Row 6 must read 0123 456789: one blank before the 4, and the line one character longer. A terminal that takes zero literally leaves 0123456789 unchanged.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Opening a gap in a row”](#ecma-48-edit-ich-inserts-blank-characters), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/edit/ich-zero-parameter-inserts-one/README.md)

<sub>`dec-vt220/edit/ich-zero-parameter-inserts-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/edit/ich-zero-parameter-inserts-one#zero` ⏸️, `dec-vt220/edit/ich-zero-parameter-inserts-one#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153655Z-21b4`, single session with resets between cases, recorded 2026-12-19T15:36:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.

</details>

<a id="dec-vt220-erase-decsed-skips-protected-cells"></a>

## ❌ Selective erase of the screen spares protected text

A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen.

**What you should see:** The title, the explanation and the form labels "Name:" and "City:" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers "Ada Lovelace" and "London" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too.

![Selective erase of the screen spares protected text on Genuine VT100 firmware (emulated) (test demo)](../media/af/af539e6bcc5a9b05f0a61a679a25876b934a2ec1fdc901c538a2cce0bb9ee453.png)

**What went wrong**

- Test *above*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell; expected the cell at row 3, column 6 to hold “f”; the cell at row 3, column 6 held “q”
- Test *all*: expected the cell at row 3, column 5 to hold “E”; the cell at row 3, column 5 held an empty cell; expected the cell at row 3, column 6 to hold “F”; the cell at row 3, column 6 held an empty cell
- Test *below*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *demo*: expected the cell at row 1, column 1 to hold “S”; the cell at row 1, column 1 held an empty cell; expected the cell at row 6, column 1 to hold “N”; the cell at row 6, column 1 held an empty cell; expected the cell at row 6, column 5 to hold “:”; the cell at row 6, column 5 held an empty cell; expected the cell at row 7, column 1 to hold “C”; the cell at row 7, column 1 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/erase/decsed-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsed-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsed-skips-protected-cells#above` ❌, `dec-vt220/erase/decsed-skips-protected-cells#all` ❌, `dec-vt220/erase/decsed-skips-protected-cells#below` ❌, `dec-vt220/erase/decsed-skips-protected-cells#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T131421Z-0d11`, primary cold run of a paired acquisition, recorded 2026-12-22T13:14:21Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `101f4f082ba608fa5c4482f32e5bbf2410f5959a`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b992b43ddef2227e1c6653a36812b11faffb5529ebebca0e9f5087b6e0472c0a.
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#above`: native screen copy cannot show the protected attribute
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#all`: native screen copy cannot show the protected attribute
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#below`: native screen copy cannot show the protected attribute
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#demo`: native screen copy cannot show the protected attribute
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsel-skips-protected-cells"></a>

## ❌ Selective erase of a line spares protected text

Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. A form-filling program uses it to clear one answer field without redrawing its label.

**What you should see:** Rows 6 and 7 each hold a protected label and an unprotected answer. Only row 6 was selectively erased. Row 6 must show just "Name:" and the protected "(required)" after the gap where the answer was; row 7 must still read "City: London", because erasing a line must not touch other lines. If "Ada Lovelace" is still on row 6, the erase did nothing; if "Name:" or "(required)" is gone, it erased protected text; if "London" is gone, it erased more than one line.

![Selective erase of a line spares protected text on Genuine VT100 firmware (emulated) (test demo)](../media/02/0275f8fc46ea88d17c4f1917bd80c60ecb0f3d7a09fb86928695b06ad670b320.png)

**What went wrong**

- Test *to-end*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *from-start*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell; expected the cell at row 3, column 6 to hold “f”; the cell at row 3, column 6 held “q”
- Test *whole-line*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *demo*: expected the cell at row 6, column 1 to hold “N”; the cell at row 6, column 1 held an empty cell; expected the cell at row 6, column 5 to hold “:”; the cell at row 6, column 5 held an empty cell; expected the cell at row 6, column 30 to hold “(”; the cell at row 6, column 30 held an empty cell

One behaviour on this card relies on this one and was not scored: [Saving the cursor also saves whether new text is protected](#dec-vt220-erase-decsc-saves-protection-state).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/erase/decsel-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsel-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsel-skips-protected-cells#to-end` ❌, `dec-vt220/erase/decsel-skips-protected-cells#from-start` ❌, `dec-vt220/erase/decsel-skips-protected-cells#whole-line` ❌, `dec-vt220/erase/decsel-skips-protected-cells#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T220413Z-a6c2`, primary cold run of a paired acquisition, recorded 2026-12-22T22:04:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `aa61c0348851a4a89f23741df0065e7e2fc9f52d`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 0e4f0cebe0fb8f9ada99e013f25285c22797cb0f559ba17c10e7dd56a4c0e57c.
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#to-end`: native screen copy cannot show the protected attribute
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#from-start`: native screen copy cannot show the protected attribute
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#whole-line`: native screen copy cannot show the protected attribute
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#demo`: native screen copy cannot show the protected attribute
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-ed-and-el-ignore-protection"></a>

## ✅ Ordinary erasing removes protected text too

Protecting text only shields it from the special "selective" erase. The ordinary erase-line and erase-screen commands must still remove everything, protected or not, so a program can always wipe the screen clean.

**What you should see:** Rows 6 and 8 held protected text. Row 6 was erased with an ordinary erase-line and everything from row 8 down with an ordinary erase-screen; both must be empty now, and only the title and the explanation remain. If you can read "PROTECTED TEXT" on row 6 or row 8, the terminal let the protection block an ordinary erase.

![Ordinary erasing removes protected text too on Genuine VT100 firmware (emulated) (test demo)](../media/13/13e36ee8ec45e3acef0f4d07b7153d806031f5ab98d02bd4735c1dc916100d81.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/ed-and-el-ignore-protection/README.md)

<sub>`dec-vt220/erase/ed-and-el-ignore-protection` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ed-and-el-ignore-protection#el` ✅, `dec-vt220/erase/ed-and-el-ignore-protection#ed` ✅, `dec-vt220/erase/ed-and-el-ignore-protection#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153655Z-21b4`, single session with resets between cases, recorded 2026-12-19T15:36:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsc-saves-protection-state"></a>

## ⏸️ Saving the cursor also saves whether new text is protected

When a program saves the cursor, the terminal also remembers whether text written next should be protected from selective erasing. Restoring the cursor brings that setting back, so a routine that saves the cursor, writes something elsewhere and restores it does not change how the main program's text is protected.

**What you should see:** Two words were written after restoring a saved cursor: KEPT on row 6, where protection was on when the cursor was saved, and "gone" on row 8, where it was off. After a selective erase of both rows, row 6 must still read KEPT and row 8 must be empty. If KEPT vanished, restoring the cursor did not bring protection back; if "gone" is still there, restoring the cursor left protection switched on.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Selective erase of a line spares protected text”](#dec-vt220-erase-decsel-skips-protected-cells), which came out unobservable on this terminal when this check ran (its newest result is fail), so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/erase/decsc-saves-protection-state/README.md)

<sub>`dec-vt220/erase/decsc-saves-protection-state` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsc-saves-protection-state#protection-restored` ⏸️, `dec-vt220/erase/decsc-saves-protection-state#erasable-restored` ⏸️, `dec-vt220/erase/decsc-saves-protection-state#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153003Z-cd6b`, single session with resets between cases, recorded 2026-12-19T15:30:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.

</details>

<a id="dec-vt220-erase-selective-erase-leaves-cursor-in-place"></a>

## ✅ Selective erasing leaves the cursor where it is

Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards.

**What you should see:** The cursor was put on the dot after "cursor here -&gt;" in row 6, and the rest of the line and then the rest of the screen were selectively erased. A \* was written afterwards and should cover the dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 6, column 40". A terminal whose erase moved the cursor puts the \* somewhere else and answers a different position.

![Selective erasing leaves the cursor where it is on Genuine VT100 firmware (emulated) (test demo)](../media/df/df457283a33b8023af178b7c4baed6cced6794c2e169c823d9c2e17f0ea18ad4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/selective-erase-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/erase/selective-erase-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/selective-erase-leaves-cursor-in-place#decsed` ✅, `dec-vt220/erase/selective-erase-leaves-cursor-in-place#decsel` ✅, `dec-vt220/erase/selective-erase-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153003Z-cd6b`, single session with resets between cases, recorded 2026-12-19T15:30:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-ech-leaves-cursor-in-place"></a>

## ❌ Erasing a few characters leaves the cursor where it is

A program can blank out a few characters starting at the cursor, for example to clear the old contents of a short field before typing new ones. The cursor must stay at the start of the blanked area, so the new text goes where the old one was.

**What you should see:** Row 6 held 0123456789ABCDEF. The cursor was put on the 4, four characters were erased, and then a \* was written. Row 6 must read 0123\*   89ABCDEF: the \* sits where the 4 was, followed by three blanks. After the \* was written the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 6", just after the \*. A terminal that moved the cursor past the erased characters shows 0123    \*9ABCDEF and answers column 10.

![Erasing a few characters leaves the cursor where it is on Genuine VT100 firmware (emulated) (test demo)](../media/6d/6d0d2d11f9d7889c900de39662b8b2f576b1bc6111a15cca760b91a7d842bc3f.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected row 6 to read “0123\*   89ABCDEF”; row 6 read “0123\*56789ABCDEF”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/erase/ech-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/erase/ech-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ech-leaves-cursor-in-place#demo` ❌, `dec-vt220/erase/ech-leaves-cursor-in-place#cursor` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T020423Z-66d0`, primary cold run of a paired acquisition, recorded 2026-12-21T02:04:23Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-ech-zero-parameter-erases-one"></a>

## ⏸️ Erasing "zero" characters erases one

When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. Programs that compute the count and sometimes produce a zero rely on this being consistent.

**What you should see:** Row 6 held 0123456789. The cursor was put on the 4 and an erase of "0" characters was sent. Row 6 must read 0123 56789: exactly one blank where the 4 was. A terminal that takes zero literally leaves 0123456789 unchanged; one that misreads it may erase more.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Blanking out a few characters”](#ecma-48-erase-ech-erases-characters-at-cursor), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/erase/ech-zero-parameter-erases-one/README.md)

<sub>`dec-vt220/erase/ech-zero-parameter-erases-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ech-zero-parameter-erases-one#zero` ⏸️, `dec-vt220/erase/ech-zero-parameter-erases-one#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153655Z-21b4`, single session with resets between cases, recorded 2026-12-19T15:36:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.

</details>

<a id="dec-vt220-keyboard-decudk-invokes-loaded-string"></a>

## ❔ A loaded Shift-function key sends its text

The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. Only one unlocked key definition is tested, not the whole programmable keyboard.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![A loaded Shift-function key sends its text on Genuine VT100 firmware (emulated) (test demo)](../media/cf/cfca6ad1eeb6cc836472222ee16a0e52cecb43a5442bfc45b99cca9065d966bc.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *scored*: this could not be checked
- Test *demo*: this could not be checked

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/keyboard/decudk-invokes-loaded-string/README.md)

<sub>`dec-vt220/keyboard/decudk-invokes-loaded-string` · status verified-provisional · tests `dec-vt220/keyboard/decudk-invokes-loaded-string#scored` ❔, `dec-vt220/keyboard/decudk-invokes-loaded-string#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153003Z-cd6b`, single session with resets between cases, recorded 2026-12-19T15:30:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt220/keyboard/decudk-invokes-loaded-string#scored`: No corresponding key on the admitted VT100 simulator keyboard
- Note from test `dec-vt220/keyboard/decudk-invokes-loaded-string#demo`: No corresponding key on the admitted VT100 simulator keyboard
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ❌ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on Genuine VT100 firmware (emulated) (test demo)](../media/c4/c4c4c4eeb66ed8322df8e018e0795efb4e38bd700949b690834175ea46e05c87.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 6, column 2
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 6, column 1

2 behaviours on this card rely on this one and were not scored: [Asking for a compatibility level that does not exist changes nothing](#dec-vt220-level-decscl-ignores-unsupported-level), [In VT100 mode the soft reset is ignored](#dec-vt220-level-decstr-ignored-at-level-one).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#demo` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T143319Z-c126`, primary cold run of a paired acquisition, recorded 2026-12-22T14:33:19Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `f07597314a34b1b23bc1ad9060d7a0c5667fcf25`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5cb7b143c8463a691e4af7412a5b59cc6d49d298dcae90156d2a80d8a2f72732.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-ignores-unsupported-level"></a>

## ⏸️ Asking for a compatibility level that does not exist changes nothing

If a program asks a terminal for a compatibility level it does not have, the request must be ignored, not half-obeyed: in particular the terminal must not reset its settings. Programs written for newer terminals can then ask for their level without upsetting older ones.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, and the terminal was then asked for compatibility level 69, which no terminal has. Nothing should change: the cursor was then sent to "row 24", which inside the region means its last row, row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2", the position after A counted from the top of the region. A terminal that reset itself puts the A on row 24 instead and answers row 24.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/level/decscl-ignores-unsupported-level/README.md)

<sub>`dec-vt220/level/decscl-ignores-unsupported-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-ignores-unsupported-level#keeps-origin-mode` ⏸️, `dec-vt220/level/decscl-ignores-unsupported-level#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T004920Z-07f3`, single cold capture, recorded 2026-12-20T00:49:20Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.

</details>

<a id="dec-vt220-level-decstr-ignored-at-level-one"></a>

## ⏸️ In VT100 mode the soft reset is ignored

When a VT220 is told to behave like a VT100, it must also ignore the VT220's own commands, because a real VT100 does not know them. The soft reset is one of them, so in VT100 mode it must change nothing.

**What you should see:** The terminal was switched to VT100 mode, rows 5 to 10 were made a scrolling region with positions counted from its top, and then a soft reset was sent, which a VT100 does not know. The cursor was then sent to "row 24", which inside the region means row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2". A terminal that obeyed the soft reset puts the A on row 24 and answers row 24.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/level/decstr-ignored-at-level-one/README.md)

<sub>`dec-vt220/level/decstr-ignored-at-level-one` · status draft · tests `dec-vt220/level/decstr-ignored-at-level-one#keeps-origin-mode` ⏸️, `dec-vt220/level/decstr-ignored-at-level-one#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T004920Z-07f3`, single cold capture, recorded 2026-12-20T00:49:20Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.

</details>

<a id="dec-vt220-level-s7c1t-selects-seven-bit-replies"></a>

## ⏸️ Seven-bit replies use a two-byte command prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its two-byte ESC \[ prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Eight-bit replies use a one-byte command prefix”](#dec-vt220-level-s8c1t-selects-eight-bit-replies), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/level/s7c1t-selects-seven-bit-replies/README.md)

<sub>`dec-vt220/level/s7c1t-selects-seven-bit-replies` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/s7c1t-selects-seven-bit-replies#reply-prefix` ⏸️, `dec-vt220/level/s7c1t-selects-seven-bit-replies#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T004920Z-07f3`, single cold capture, recorded 2026-12-20T00:49:20Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.

</details>

<a id="dec-vt220-level-s8c1t-selects-eight-bit-replies"></a>

## ❌ Eight-bit replies use a one-byte command prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![Eight-bit replies use a one-byte command prefix on Genuine VT100 firmware (emulated) (test demo)](../media/25/25eacf3b51b45f1d3568c3c37730ac5726df6e484b453960e6779472ad083fa1.png)

**What went wrong**

- Test *reply-prefix*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *demo*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`

One behaviour on this card relies on this one and was not scored: [Seven-bit replies use a two-byte command prefix](#dec-vt220-level-s7c1t-selects-seven-bit-replies).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/s8c1t-selects-eight-bit-replies/README.md)

<sub>`dec-vt220/level/s8c1t-selects-eight-bit-replies` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/s8c1t-selects-eight-bit-replies#reply-prefix` ❌, `dec-vt220/level/s8c1t-selects-eight-bit-replies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T004920Z-07f3`, single cold capture, recorded 2026-12-20T00:49:20Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `dec-vt220/level/s8c1t-selects-eight-bit-replies#reply-prefix`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/s8c1t-selects-eight-bit-replies#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-pc-selects-reply-form"></a>

## ❌ The compatibility command chooses the reply prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![The compatibility command chooses the reply prefix on Genuine VT100 firmware (emulated) (test demo)](../media/8f/8f108a5e3a60959f6d58cada58a73c06d49e9cdad4efd71df2db280818cdd2ea.png)

**What went wrong**

- Test *pc-0*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *pc-2*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *pc-omitted*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *demo*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-pc-selects-reply-form/README.md)

<sub>`dec-vt220/level/decscl-pc-selects-reply-form` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-pc-selects-reply-form#pc-1` ✅, `dec-vt220/level/decscl-pc-selects-reply-form#pc-0` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#pc-2` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#pc-omitted` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T004920Z-07f3`, single cold capture, recorded 2026-12-20T00:49:20Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-1`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-0`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-2`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-omitted`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-modes-dectcem-is-a-mode"></a>

## ❔ Hiding and showing the cursor

Programs that draw animations, progress bars or full-screen pictures often hide the blinking cursor so it does not flicker around the screen, and show it again when they are done. The terminal keeps a single on/off switch for this.

**What you should see:** There should be no cursor block at the end of the arrow on row 6. On a terminal that can report the switch, "Terminal answered:" must say ?25 is reset, matching "Correct answer". A real VT220 cannot send that report, so an unavailable report does not mean hiding failed. The picture shows whether the cursor is hidden; the scored check only reads the switch.

![Hiding and showing the cursor on Genuine VT100 firmware (emulated) (test demo)](../media/27/271466fc44b78c4a061616e2d2ced739aabf79cb1dc14a3fb25798359134dc7a.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *round-trip*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/modes/dectcem-is-a-mode/README.md)

<sub>`dec-vt220/modes/dectcem-is-a-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/modes/dectcem-is-a-mode#round-trip` ❔, `dec-vt220/modes/dectcem-is-a-mode#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153003Z-cd6b`, single session with resets between cases, recorded 2026-12-19T15:30:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt220/modes/dectcem-is-a-mode#round-trip`: DECRQM not answered
- Note from test `dec-vt220/modes/dectcem-is-a-mode#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-modes-decnrcm-is-a-mode"></a>

## ❔ Switching between national and international alphabets

VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. A single switch selects between the two ways of working.

**What you should see:** The terminal was asked to switch to national alphabets. On a terminal that can report this switch, "Terminal answered:" should say ?42 is set, matching "Correct answer". A real VT220 cannot send this report. No alphabet sample is drawn here, so this picture does not demonstrate that any letters changed.

![Switching between national and international alphabets on Genuine VT100 firmware (emulated) (test demo)](../media/3d/3df421fa63a0593438609f9838b73f6979148f9c092595ad73da398c8c0bc796.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *round-trip*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/modes/decnrcm-is-a-mode/README.md)

<sub>`dec-vt220/modes/decnrcm-is-a-mode` · status draft · tests `dec-vt220/modes/decnrcm-is-a-mode#round-trip` ❔, `dec-vt220/modes/decnrcm-is-a-mode#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153003Z-cd6b`, single session with resets between cases, recorded 2026-12-19T15:30:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt220/modes/decnrcm-is-a-mode#round-trip`: DECRQM not answered
- Note from test `dec-vt220/modes/decnrcm-is-a-mode#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-rendering-dectcem-hides-cursor"></a>

## ❌ Hiding the text cursor

The cursor is positioned between two square brackets and switched off. The letters remain; only the cursor should disappear.

**What you should see:** Row 8 reads Cursor target: \[ \]. The blank inside the brackets has no visible cursor block or underline. A mode report alone cannot prove it vanished.

![Hiding the text cursor on Genuine VT100 firmware (emulated) (test demo)](../media/20/209baeda19364f7d3c5042338fad130b6f74a398eb9db17d8e03b5857eaefc7b.png)

![Hiding the text cursor on Genuine VT100 firmware (emulated) (test scored)](../media/20/209baeda19364f7d3c5042338fad130b6f74a398eb9db17d8e03b5857eaefc7b.png)

Screen measurements for test demo <img src="../media/c3/c341a2e2a9b150933b0bef2160f283b432005242ef4cfaf55449e2b6bc2d3ee1.png" alt="cursor between the brackets before the hide request" width="240">

Screen measurements for test scored <img src="../media/c3/c341a2e2a9b150933b0bef2160f283b432005242ef4cfaf55449e2b6bc2d3ee1.png" alt="cursor between the brackets before the hide request" width="240">

**What went wrong**

- Test *demo*: The filled cursor was still visible between the brackets after the hide request. The two pictures are identical. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Test *scored*: The filled cursor was still visible between the brackets after the hide request. The two pictures are identical. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt220/rendering/dectcem-hides-cursor/README.md)

<sub>`dec-vt220/rendering/dectcem-hides-cursor` · status draft · tests `dec-vt220/rendering/dectcem-hides-cursor#demo` ❌, `dec-vt220/rendering/dectcem-hides-cursor#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T095346Z-426a`, primary cold run of a paired acquisition, recorded 2026-12-23T09:53:46Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Note from test `dec-vt220/rendering/dectcem-hides-cursor#demo`: The filled cursor was still visible between the brackets after the hide request. The two pictures are identical. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Note from test `dec-vt220/rendering/dectcem-hides-cursor#scored`: The filled cursor was still visible between the brackets after the hide request. The two pictures are identical. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-rendering-decdld-loads-custom-glyph"></a>

## ❌ Drawing a small downloaded hollow box

A program can supply its own tiny letter shapes. This demo supplies a hollow box and draws it three times, then switches back to ordinary letters. It tests one shape, not a complete downloadable font.

**What you should see:** Row 6 says ASCII: !!! with ordinary exclamation marks. Row 8 says Custom: followed by three hollow rectangular boxes, not exclamation marks. The boxes have seven dot columns and ten dot rows before the emulator scales them to its font. Row 10 says Back to ASCII: !!! with ordinary punctuation again.

![Drawing a small downloaded hollow box on Genuine VT100 firmware (emulated) (test demo)](../media/db/db0f75d215bc6bbbfa224b571c51b951626f3255d33cb9d799af7d1b56215c58.png)

![Drawing a small downloaded hollow box on Genuine VT100 firmware (emulated) (test scored)](../media/db/db0f75d215bc6bbbfa224b571c51b951626f3255d33cb9d799af7d1b56215c58.png)

**What went wrong**

- Test *demo*: The three custom characters match the ordinary exclamation marks above and below them pixel for pixel, including the gap before the dot. The requested hollow boxes should have continuous sides. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Test *scored*: The three custom characters match the ordinary exclamation marks above and below them pixel for pixel, including the gap before the dot. The requested hollow boxes should have continuous sides. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt220/rendering/decdld-loads-custom-glyph/README.md)

<sub>`dec-vt220/rendering/decdld-loads-custom-glyph` · status draft · tests `dec-vt220/rendering/decdld-loads-custom-glyph#demo` ❌, `dec-vt220/rendering/decdld-loads-custom-glyph#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T095346Z-426a`, primary cold run of a paired acquisition, recorded 2026-12-23T09:53:46Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Note from test `dec-vt220/rendering/decdld-loads-custom-glyph#demo`: The three custom characters match the ordinary exclamation marks above and below them pixel for pixel, including the gap before the dot. The requested hollow boxes should have continuous sides. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Note from test `dec-vt220/rendering/decdld-loads-custom-glyph#scored`: The three custom characters match the ordinary exclamation marks above and below them pixel for pixel, including the gap before the dot. The requested hollow boxes should have continuous sides. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Picture check for snapshot custom-glyph: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot custom-glyph: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot custom-glyph: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot custom-glyph: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-da2-reply-shape"></a>

## ❌ Asking the terminal for its model number and version

Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. The answer is a short coded reply with a few numbers, which programs use to work around known quirks of particular models.

**What you should see:** The terminal was asked for its model number and version. The line "Terminal answered:" shows its reply character by character: ESC \[ &gt;, at least two numbers separated by ; and a final c, like the example on the line "Correct answer:" (a VT220 sends 1 as its first number and three numbers in all; the version and options vary). "(no answer)", a reply without the &gt;, or one with fewer than two numbers, is a failure.

![Asking the terminal for its model number and version on Genuine VT100 firmware (emulated) (test demo)](../media/f6/f64f0131afffaf7170d22b3b7e6e3b920c3336eda340b08e6fc889cced33e262.png)

**What went wrong**

- Test *no-parameter*: expected an answer like `ESC [ > n ; n ; … c`; it answered `ESC [ ? 1 ; 0 c`
- Test *zero-parameter*: expected an answer like `ESC [ > n ; n ; … c`; it answered `ESC [ ? 1 ; 0 c`
- Test *demo*: expected an answer like `ESC [ > n ; n ; … c`; it answered `ESC [ ? 1 ; 0 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/da2-reply-shape/README.md)

<sub>`dec-vt220/reports/da2-reply-shape` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/reports/da2-reply-shape#no-parameter` ❌, `dec-vt220/reports/da2-reply-shape#zero-parameter` ❌, `dec-vt220/reports/da2-reply-shape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153003Z-cd6b`, single session with resets between cases, recorded 2026-12-19T15:30:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-printer-status-answered"></a>

## 🚫 Asking whether a printer is attached

A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. The terminal answers with one of three coded replies: ready, not ready, or no printer. (Later DEC terminals that can serve two sessions at once have two more: busy, and in use by the other session.)

**What you should see:** The terminal was asked about its printer. The line "Terminal answered:" must show one of the answers listed under it: ESC \[ ? 1 0 n (ready), ESC \[ ? 1 1 n (not ready) or ESC \[ ? 1 3 n (no printer), or the two-session answers ESC \[ ? 1 8 n and ESC \[ ? 1 9 n; a terminal with no printer port at all would normally say ESC \[ ? 1 3 n. "(no answer)" or anything else is a failure.

![Asking whether a printer is attached on Genuine VT100 firmware (emulated) (test demo)](../media/d4/d491ddbb9bed42b28b6bc1b38565ada1a144fe713ab9453785c2b22008008f74.png)

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-printer-status-answered/README.md)

<sub>`dec-vt220/reports/dsr-printer-status-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-printer-status-answered#answered` 🚫, `dec-vt220/reports/dsr-printer-status-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153003Z-cd6b`, single session with resets between cases, recorded 2026-12-19T15:30:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt220/reports/dsr-printer-status-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-printer-status-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-udk-status-answered"></a>

## 🚫 Asking whether the programmable keys are locked

On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. A program asks first whether the keys are locked, and the terminal answers with one of two coded replies: unlocked or locked.

**What you should see:** The terminal was asked whether its programmable keys are locked. The line "Terminal answered:" must show ESC \[ ? 2 0 n (unlocked) or ESC \[ ? 2 1 n (locked), as listed under it. "(no answer)" or anything else is a failure.

![Asking whether the programmable keys are locked on Genuine VT100 firmware (emulated) (test demo)](../media/38/3832033d55117827b56940681708dd9b34801b38d5b4b1e74ec6892a8cfda0ba.png)

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-udk-status-answered/README.md)

<sub>`dec-vt220/reports/dsr-udk-status-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-udk-status-answered#answered` 🚫, `dec-vt220/reports/dsr-udk-status-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153003Z-cd6b`, single session with resets between cases, recorded 2026-12-19T15:30:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt220/reports/dsr-udk-status-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-udk-status-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-keyboard-language-answered"></a>

## 🚫 Asking which keyboard language is set

DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. The terminal answers with a coded reply that carries a number for the language, such as 1 for North American or 7 for German.

**What you should see:** The terminal was asked for its keyboard language. The line "Terminal answered:" must start with ESC \[ ? 2 7 ; followed by a language number and end in n, like the example under it (1 is North American); later terminals add more numbers before the n. "(no answer)" or a reply that does not start ESC \[ ? 2 7 is a failure.

![Asking which keyboard language is set on Genuine VT100 firmware (emulated) (test demo)](../media/af/af807ebe6432051667df18d4561c68175cae3e04078942486a19226f8fc6a9ba.png)

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-keyboard-language-answered/README.md)

<sub>`dec-vt220/reports/dsr-keyboard-language-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-keyboard-language-answered#answered` 🚫, `dec-vt220/reports/dsr-keyboard-language-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153003Z-cd6b`, single session with resets between cases, recorded 2026-12-19T15:30:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt220/reports/dsr-keyboard-language-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-keyboard-language-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-keeps-cursor-position"></a>

## ❌ A soft reset does not move the cursor

A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. Unlike a full reset, it must leave the cursor where it was, so a program can tidy up the terminal's settings in the middle of drawing and carry on writing at the same place.

**What you should see:** The cursor was put on the dot after "Soft reset here -&gt;" in row 8, and then the terminal got a soft reset. A \* was written straight after the reset, so it should cover that dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 8, column 41", the place just after the \*. A terminal that sends the cursor home on a soft reset puts the \* in the top-left corner over the first letter of the title, and answers row 1, column 2.

![A soft reset does not move the cursor on Genuine VT100 firmware (emulated) (test demo)](../media/ae/aefe254de1960f17177d47f2b089154df964c3f88d05d486c999ff746524878f.png)

**What went wrong**

- Test *mid-screen*: expected the terminal to report the cursor at row 7, column 15; it reported row 7, column 16
- Test *bottom-right*: expected the terminal to report the cursor at row 20, column 70; it reported row 20, column 71
- Test *demo*: expected the terminal to report the cursor at row 8, column 41; it reported row 8, column 42

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-keeps-cursor-position/README.md)

<sub>`dec-vt220/reset/decstr-keeps-cursor-position` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-keeps-cursor-position#mid-screen` ❌, `dec-vt220/reset/decstr-keeps-cursor-position#bottom-right` ❌, `dec-vt220/reset/decstr-keeps-cursor-position#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T012456Z-91c5`, primary cold run of a paired acquisition, recorded 2026-12-23T01:24:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9cc5ce1b2debac289fd09ff343297b9f44e3dbec`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 423d3279073b34ee4492b0fd537441a4cd2c2c154bf88ab6ea63504e5aec6c7e.
- Note from test `dec-vt220/reset/decstr-keeps-cursor-position#mid-screen`: The soft reset request moved the cursor from 7,15 to 7,16. The VT100 reported both positions before any more text was sent.
- Note from test `dec-vt220/reset/decstr-keeps-cursor-position#bottom-right`: The soft reset request moved the cursor from 20,70 to 20,71. The VT100 reported both positions before any more text was sent.
- Note from test `dec-vt220/reset/decstr-keeps-cursor-position#demo`: The soft reset request moved the cursor from 8,40 to 8,41. The VT100 reported both positions before any more text was sent.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-origin-mode-and-margins"></a>

## ❌ A soft reset undoes a scrolling region and relative addressing

Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. A soft reset must undo both, so the next program finds the whole screen scrolling and row numbers counted from the top of the screen.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal got a soft reset. The A covers the dot at the start of row 12 (counted from the top of the screen), and the B covers the dot at the start of row 11, because a line feed from row 10 simply moved down. The sentence on row 6 has not moved. If origin mode survived, the A lands on row 10 instead; if the scrolling region survived, the line feed scrolls rows 5 to 10 up, the sentence moves to row 5 and the B ends up on row 10.

![A soft reset undoes a scrolling region and relative addressing on Genuine VT100 firmware (emulated) (test demo)](../media/87/87b15e5fb78235d63496290e37783f88d7cd4d620d7d7c6210e4c6f75abdeedd.png)

**What went wrong**

- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 6, column 1
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 6, column 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-origin-mode-and-margins/README.md)

<sub>`dec-vt220/reset/decstr-resets-origin-mode-and-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-resets-origin-mode-and-margins#origin-mode` ❌, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#margins` ❌, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T012456Z-91c5`, primary cold run of a paired acquisition, recorded 2026-12-23T01:24:56Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9cc5ce1b2debac289fd09ff343297b9f44e3dbec`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 423d3279073b34ee4492b0fd537441a4cd2c2c154bf88ab6ea63504e5aec6c7e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-turns-autowrap-off"></a>

## ❌ A soft reset turns automatic wrapping off

With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. DEC's terminals switch wrapping off on a soft reset, so a program that wants wrapping after a soft reset has to turn it back on.

**What you should see:** After the soft reset, the letters ABCDE were written starting in column 77 of row 5. With wrapping off, the row ends in ABCE: D and then E both land in the last column, E on top of D, and the dot at the start of row 6 stays visible. A terminal that leaves wrapping on shows ABCD at the end of row 5 and puts the E over the dot on row 6.

![A soft reset turns automatic wrapping off on Genuine VT100 firmware (emulated) (test demo)](../media/18/183e945fd98d721e6935489ba8dd50da174fbdd9dfb88489fef7f490d1a597f1.png)

**What went wrong**

- Test *last-column-overwrites*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 2
- Test *demo*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-turns-autowrap-off/README.md)

<sub>`dec-vt220/reset/decstr-turns-autowrap-off` · status draft · tests `dec-vt220/reset/decstr-turns-autowrap-off#last-column-overwrites` ❌, `dec-vt220/reset/decstr-turns-autowrap-off#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153655Z-21b4`, single session with resets between cases, recorded 2026-12-19T15:36:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-insert-mode"></a>

## ⏸️ A soft reset switches typing over back on

In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. A soft reset must put the terminal back into replace mode, or every later program would scramble its lines by pushing old text along.

**What you should see:** Row 7 first held 0123456789. Insert mode was turned on, the terminal got a soft reset, and ABC was written at the start of row 7. Row 7 must read ABC3456789: the letters replaced 0, 1 and 2. If insert mode survived the reset, the row reads ABC0123456789 instead.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Typing in insert mode”](#ecma-48-edit-irm-inserts-written-characters), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-insert-mode/README.md)

<sub>`dec-vt220/reset/decstr-resets-insert-mode` · status draft · tests `dec-vt220/reset/decstr-resets-insert-mode#overwrites` ⏸️, `dec-vt220/reset/decstr-resets-insert-mode#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153655Z-21b4`, single session with resets between cases, recorded 2026-12-19T15:36:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.

</details>

<a id="dec-vt220-reset-decstr-resets-character-attributes"></a>

## ❌ A soft reset makes new text plain and erasable again

Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. A soft reset must switch both off, so text written after it looks plain and can be erased.

**What you should see:** The word BLINKING on row 14 was written before the soft reset and flashes on and off. Row 6, written after the reset, reads "This line must be plain, not in reverse video." in ordinary, steady characters. Row 8 has been selectively erased and is empty. The reset must clear styles for new text, not change the blinking text already drawn.

Screen measurements for test rendition <img src="../media/27/27f37c367a4a141d73bf0ea073c02fbafc891a1af9d7e586cdca5f251ef6c493.png" alt="VT100 character reference" width="240"> <img src="../media/27/27f37c367a4a141d73bf0ea073c02fbafc891a1af9d7e586cdca5f251ef6c493.png" alt="VT100 character reference" width="240"> <img src="../media/7a/7abc4f25091af478486f5c52d51c50c2a8eef9acf588e7517f4e6cf6f2ba249b.png" alt="VT100 character reference" width="240"> <img src="../media/27/27f37c367a4a141d73bf0ea073c02fbafc891a1af9d7e586cdca5f251ef6c493.png" alt="VT100 character reference" width="240"> <img src="../media/27/27f37c367a4a141d73bf0ea073c02fbafc891a1af9d7e586cdca5f251ef6c493.png" alt="VT100 character reference" width="240"> <img src="../media/7a/7abc4f25091af478486f5c52d51c50c2a8eef9acf588e7517f4e6cf6f2ba249b.png" alt="VT100 character reference" width="240"> <img src="../media/67/678a6656ad8152d364677aabdc98834bfaf568262301c987a3c1cd7b39f82f67.png" alt="VT100 cursor blink" width="240"> <img src="../media/67/678a6656ad8152d364677aabdc98834bfaf568262301c987a3c1cd7b39f82f67.png" alt="VT100 cursor blink" width="240"> <img src="../media/a5/a5621384dfcf47eb8e0d04ed962c95647321fa27de471dd062a59977e99568d2.png" alt="VT100 cursor blink" width="240"> <img src="../media/67/678a6656ad8152d364677aabdc98834bfaf568262301c987a3c1cd7b39f82f67.png" alt="VT100 cursor blink" width="240"> <img src="../media/67/678a6656ad8152d364677aabdc98834bfaf568262301c987a3c1cd7b39f82f67.png" alt="VT100 cursor blink" width="240"> <img src="../media/a5/a5621384dfcf47eb8e0d04ed962c95647321fa27de471dd062a59977e99568d2.png" alt="VT100 cursor blink" width="240"> <img src="../media/4f/4fcd070848d66492b41e47e0be55a45eb8b6509176c869c281ccadd608be382d.png" alt="VT100 cursor blink" width="240"> <img src="../media/4f/4fcd070848d66492b41e47e0be55a45eb8b6509176c869c281ccadd608be382d.png" alt="VT100 cursor blink" width="240"> <img src="../media/a5/a5621384dfcf47eb8e0d04ed962c95647321fa27de471dd062a59977e99568d2.png" alt="VT100 cursor blink" width="240"> <img src="../media/4f/4fcd070848d66492b41e47e0be55a45eb8b6509176c869c281ccadd608be382d.png" alt="VT100 cursor blink" width="240"> <img src="../media/4f/4fcd070848d66492b41e47e0be55a45eb8b6509176c869c281ccadd608be382d.png" alt="VT100 cursor blink" width="240"> <img src="../media/a5/a5621384dfcf47eb8e0d04ed962c95647321fa27de471dd062a59977e99568d2.png" alt="VT100 cursor blink" width="240">

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *rendition*: expected the cell at row 3, column 1 to hold “R”; the cell at row 3, column 1 held “p”

**Why this could not be scored**

It depends on [“Selective erase of a line spares protected text”](#dec-vt220-erase-decsel-skips-protected-cells), which came out unobservable on this terminal when this check ran (its newest result is fail), so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-attributes/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-attributes` · status draft · tests `dec-vt220/reset/decstr-resets-character-attributes#rendition` ❌, `dec-vt220/reset/decstr-resets-character-attributes#protection` ⏸️, `dec-vt220/reset/decstr-resets-character-attributes#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T220413Z-a6c2`, primary cold run of a paired acquisition, recorded 2026-12-22T22:04:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `aa61c0348851a4a89f23741df0065e7e2fc9f52d`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 0e4f0cebe0fb8f9ada99e013f25285c22797cb0f559ba17c10e7dd56a4c0e57c.
- Note from test `dec-vt220/reset/decstr-resets-character-attributes#rendition`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes; This case checks the letter R and its styles after a soft reset. The separate selective erase check failed.

</details>

<a id="dec-vt220-reset-decstr-resets-saved-cursor"></a>

## ❌ A soft reset forgets a saved cursor position

A program can save the cursor position and later jump back to it. A soft reset must forget the saved position, so a later "jump back" goes to the top-left corner instead of to a place some earlier program chose.

**What you should see:** The cursor position was saved on the dot after "saved here -&gt;" in row 5, the terminal got a soft reset, and then the cursor was told to go back to the saved position. It should go to the top-left corner. The line "Terminal answered:" must match the line above it, "Correct answer: row 1, column 1". A terminal that kept the saved position answers row 5, column 30.

![A soft reset forgets a saved cursor position on Genuine VT100 firmware (emulated) (test demo)](../media/f4/f419afbf8aee25fde1fa579c15f50f12653fcd9b9cabe2a3a0ac971dd8a46a71.png)

**What went wrong**

- Test *restore-goes-home*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 10
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-saved-cursor/README.md)

<sub>`dec-vt220/reset/decstr-resets-saved-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-resets-saved-cursor#restore-goes-home` ❌, `dec-vt220/reset/decstr-resets-saved-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153003Z-cd6b`, single session with resets between cases, recorded 2026-12-19T15:30:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-character-sets"></a>

## ❌ A soft reset brings back ordinary letters

Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. A soft reset must switch back to the ordinary alphabet, or a program that crashed while drawing boxes would leave every later letter turned into lines.

**What you should see:** Row 2 contains a small box top: the letters lqqk as they look while the line-drawing alphabet is on, before any reset. Rows 4 and 5 must both show the plain letters lqqk. Row 4 was typed after a soft reset that followed redefining the normal alphabet; row 5 after another soft reset that followed switching to a second alphabet. A terminal that keeps the line-drawing alphabet draws box pieces on row 4 or row 5 instead.

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test g0-designation)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test g0-designation)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test g0-designation)](../media/d7/d71a304254c8405d49c7da0b31e2a8a99bc9b19ab802881ae6ec1e53d87da98e.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test g0-designation)](../media/7f/7fe3ac496558551d1e50505f076659f6c24baa3c7e260e573a58766a60164f73.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test g0-designation)](../media/e1/e16ae5f484221d6dd7f5dce228bac20b5488bb20f3f7b6b3ad5ee52f7e5953fd.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test g0-designation)](../media/af/af2a67f3736821f0f3de563879460a4dd5e1cc6aaf0bba1d0b8ca4d94380dfe6.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated), enlarged (test g0-designation)](../media/6a/6a2555984329cf97500b3f7e84960176e75d4a2f222b012f57141d40d92ea8d9.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test locking-shift)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test locking-shift)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test locking-shift)](../media/d7/d71a304254c8405d49c7da0b31e2a8a99bc9b19ab802881ae6ec1e53d87da98e.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test locking-shift)](../media/7f/7fe3ac496558551d1e50505f076659f6c24baa3c7e260e573a58766a60164f73.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test locking-shift)](../media/e1/e16ae5f484221d6dd7f5dce228bac20b5488bb20f3f7b6b3ad5ee52f7e5953fd.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test locking-shift)](../media/af/af2a67f3736821f0f3de563879460a4dd5e1cc6aaf0bba1d0b8ca4d94380dfe6.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated), enlarged (test locking-shift)](../media/6a/6a2555984329cf97500b3f7e84960176e75d4a2f222b012f57141d40d92ea8d9.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test designation-and-shift)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test designation-and-shift)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test designation-and-shift)](../media/cb/cb4fd76b52c3b2bd01f69c15639917873872f059d8f157928efcae4b700b47a7.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test designation-and-shift)](../media/48/489bbc9bd53d97c1a19df2059229221559f053ebf86142ca35643476d2f3f099.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test designation-and-shift)](../media/44/44f9a2db79f7d4d97e5ebe3c62ad4dbab9d2ab2eb39a804895587f9b710377cb.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test designation-and-shift)](../media/65/6555f4f8b7a2d3d88971abd838bc21460b246dc84b592bbea817b4e5673da411.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated), enlarged (test designation-and-shift)](../media/4d/4dda545ea5f62a5b715c776539046d663648c1f638886ec471da410b5d83e7df.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test demo)](../media/50/507b6763a531e1df85e806795c9ee0fee41d1011defcd00d0a8923dde00310a0.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test demo)](../media/c6/c662f0b7627a46f97b7bfa273c086d149dff30ae1f60964293a1937dfa689067.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test demo)](../media/50/507b6763a531e1df85e806795c9ee0fee41d1011defcd00d0a8923dde00310a0.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test demo)](../media/85/8570bd1578c7237573572e46c4c1ac7c789ccd0dffed945b96cedf1a8c8e9b79.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test demo)](../media/59/59fccf53da4f33fd5af1ef54be4c1fbb9547b2d9c2831eb7d6c46b443d4b9946.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated) (test demo)](../media/86/86c8035b51ec87b38dba4372aee227c9d5cda85560427770f04bc1ca64cfdfcd.png)

![A soft reset brings back ordinary letters on Genuine VT100 firmware (emulated), enlarged (test demo)](../media/4d/4dda545ea5f62a5b715c776539046d663648c1f638886ec471da410b5d83e7df.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test g0-designation: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/d7/d71a304254c8405d49c7da0b31e2a8a99bc9b19ab802881ae6ec1e53d87da98e.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/e1/e16ae5f484221d6dd7f5dce228bac20b5488bb20f3f7b6b3ad5ee52f7e5953fd.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test locking-shift: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/d7/d71a304254c8405d49c7da0b31e2a8a99bc9b19ab802881ae6ec1e53d87da98e.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/e1/e16ae5f484221d6dd7f5dce228bac20b5488bb20f3f7b6b3ad5ee52f7e5953fd.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test designation-and-shift: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/cb/cb4fd76b52c3b2bd01f69c15639917873872f059d8f157928efcae4b700b47a7.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/44/44f9a2db79f7d4d97e5ebe3c62ad4dbab9d2ab2eb39a804895587f9b710377cb.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="Whole screen before the test" width="240">; as the test left it <img src="../media/50/507b6763a531e1df85e806795c9ee0fee41d1011defcd00d0a8923dde00310a0.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="../media/59/59fccf53da4f33fd5af1ef54be4c1fbb9547b2d9c2831eb7d6c46b443d4b9946.png" alt="Whole screen with the reference characters added" width="240">.

**What went wrong**

- Test *g0-designation*: The cells show the same picture this terminal draws for ─│, where qx was expected. The pinned font agrees.
- Test *locking-shift*: The cells show the same picture this terminal draws for ─│, where qx was expected. The pinned font agrees.
- Test *designation-and-shift*: After the reset, both rows began with an extra horizontal stroke followed by the line-drawing characters ┌──┐. The test expected the letters lqqk. Both launches agreed.
- Test *demo*: After the reset, both rows began with an extra horizontal stroke followed by the line-drawing characters ┌──┐. The test expected the letters lqqk. Both launches agreed.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-sets` · status draft · tests `dec-vt220/reset/decstr-resets-character-sets#g0-designation` ❌, `dec-vt220/reset/decstr-resets-character-sets#locking-shift` ❌, `dec-vt220/reset/decstr-resets-character-sets#designation-and-shift` ❌, `dec-vt220/reset/decstr-resets-character-sets#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T064255Z-6898`, primary cold run of a paired acquisition, recorded 2026-12-20T06:42:55Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 9b47f505302577176a8754e4d24aa090a9e83d93cfe54f66767c62ac67b445d3.
- Note from test `dec-vt220/reset/decstr-resets-character-sets#g0-designation`: Readback: glyph comparison
- Note from test `dec-vt220/reset/decstr-resets-character-sets#locking-shift`: Readback: glyph comparison
- Note from test `dec-vt220/reset/decstr-resets-character-sets#designation-and-shift`: After the reset, both rows began with an extra horizontal stroke followed by the line-drawing characters ┌──┐. The test expected the letters lqqk. Both launches agreed.
- Note from test `dec-vt220/reset/decstr-resets-character-sets#demo`: After the reset, both rows began with an extra horizontal stroke followed by the line-drawing characters ┌──┐. The test expected the letters lqqk. Both launches agreed.

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 1; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt220 | 36.4% (12/33) | 76.7% (33/43) | 43 | 12 | 18 | 0 | 3 | 10 | 0 | 0 |
| dec-vt220 (own) | 14.3% (3/21) | 67.7% (21/31) | 31 | 3 | 15 | 0 | 3 | 10 | 0 | 0 |
| dec-vt100 (own) | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (2/5, n<10) | 100% (5/5) | 5 | 2 | 3 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 90% (9/10) | 100% (10/10) | 10 | 9 | 1 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | 13.0% (3/23) | 69.7% (23/33) | 33 | 3 | 17 | 0 | 3 | 10 | 0 | 0 |
| cumulative L1–L2 | 36.4% (12/33) | 76.7% (33/43) | 43 | 12 | 18 | 0 | 3 | 10 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt220 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt220 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L2 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T095346Z-426a`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-12-23T012456Z-91c5`: primary cold run of a paired acquisition · no level limit · 6 behaviours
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
- Run `2026-12-22T220413Z-a6c2`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-12-22T143319Z-c126`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-12-22T142500Z-48f6`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-12-22T131421Z-0d11`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-12-21T020423Z-66d0`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- Run `2026-12-20T110348Z-cb49`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- line-drawing characters: `"┘┐┌└┼─├┤┴┬│£"`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For line-drawing demos on the flat VT100 simulator, ttest matches exact cell bitmaps against a live ASCII reference and the reviewed DEC dot chart. It checks both cursor blink phases and decodes the screen with the cursor off. An unknown or ambiguous bitmap leaves the screen check unmeasured.
- For plain text checks, the VT100 simulator copies the character rows sent to its video renderer. Before each test ttest checks a fresh marker, the right edge and the cleared screen. Each read requires two identical refreshes of 24 rows of printable ASCII. This reader cannot verify cell attributes or double-size lines.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
- Run `2026-12-20T064255Z-6898`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- Run `2026-12-20T004920Z-07f3`: single cold capture · no level limit · 5 behaviours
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
- Run `2026-12-19T153655Z-21b4`: single session with resets between cases · no level limit · 10 behaviours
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
- Run `2026-12-19T153003Z-cd6b`: single session with resets between cases · no level limit · 14 behaviours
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

</details>
