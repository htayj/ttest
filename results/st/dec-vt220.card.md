# How st in an isolated X11 window did against DEC VT220 (DEC Level 2)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 44 behaviours: 17 pass, 13 fail, 4 unsupported, 10 unobservable. Of the unobservable ones: 8 blocked by another check, 2 not checked yet.

<sub>Verification of the rules themselves: 2 verified; 1 verified-provisional; 33 awaiting re-verification; 8 draft.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `dec-vt220`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 44 of the 164 behaviours in [DEC VT220 (DEC Level 2)](../../library/README.md#dec-vt220). The other 120 have not been run on st in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Opening a gap in a row](#ecma-48-edit-ich-inserts-blank-characters) | A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. |
| ✅ pass | [Typing in insert mode](#ecma-48-edit-irm-inserts-written-characters) | A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. |
| ✅ pass | [Blanking out a few characters](#ecma-48-erase-ech-erases-characters-at-cursor) | A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Saving and restoring the cursor position](#dec-vt100-cursor-decsc-saves-cursor-position) | A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. |
| ❌ fail | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ⏸️ blocked by another check | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode), [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset), [Asking for a compatibility level that does not exist changes nothing](#dec-vt220-level-decscl-ignores-unsupported-level), [In VT100 mode the soft reset is ignored](#dec-vt220-level-decstr-ignored-at-level-one), [A soft reset does not move the cursor](#dec-vt220-reset-decstr-keeps-cursor-position), [A soft reset undoes a scrolling region and relative addressing](#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | Not scored: they rely on [“Cursor reports inside a scrolling region (origin mode)”](#dec-vt100-reports-cpr-honours-origin-mode), which came out fail on this terminal. |
| ❌ fail | [Identifying as a VT220](#dec-vt100-reports-da1-vt100-parameters) | A VT220 answers a device-identification question with 62, followed by numbers for its optional features. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Making room for characters leaves the cursor where it is](#dec-vt220-edit-ich-leaves-cursor-in-place) | A program can open a gap of blank spaces at the cursor, pushing the rest of the line to the right, and then type into the gap. |
| ✅ pass | [Making room for "zero" characters makes room for one](#dec-vt220-edit-ich-zero-parameter-inserts-one) | When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. |
| ❌ fail | [Selective erase of the screen spares protected text](#dec-vt220-erase-decsed-skips-protected-cells) | A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. |
| ❌ fail | [Selective erase of a line spares protected text](#dec-vt220-erase-decsel-skips-protected-cells) | Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. |
| ⏸️ blocked by another check | [Saving the cursor also saves whether new text is protected](#dec-vt220-erase-decsc-saves-protection-state) | Not scored: it relies on [“Selective erase of a line spares protected text”](#dec-vt220-erase-decsel-skips-protected-cells), which came out fail on this terminal. |
| ✅ pass | [Ordinary erasing removes protected text too](#dec-vt220-erase-ed-and-el-ignore-protection) | Protecting text only shields it from the special "selective" erase. |
| ✅ pass | [Selective erasing leaves the cursor where it is](#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards. |
| ✅ pass | [Erasing a few characters leaves the cursor where it is](#dec-vt220-erase-ech-leaves-cursor-in-place) | A program can blank out a few characters starting at the cursor, for example to clear the old contents of a short field before typing new ones. |
| ✅ pass | [Erasing "zero" characters erases one](#dec-vt220-erase-ech-zero-parameter-erases-one) | When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. |
| ❌ fail | [A loaded Shift-function key sends its text](#dec-vt220-keyboard-decudk-invokes-loaded-string) | The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. |
| ❌ fail | [Eight-bit replies use a one-byte command prefix](#dec-vt220-level-s8c1t-selects-eight-bit-replies) | A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. |
| ⏸️ blocked by another check | [Seven-bit replies use a two-byte command prefix](#dec-vt220-level-s7c1t-selects-seven-bit-replies) | Not scored: it relies on [“Eight-bit replies use a one-byte command prefix”](#dec-vt220-level-s8c1t-selects-eight-bit-replies), which came out fail on this terminal. |
| ❌ fail | [The compatibility command chooses the reply prefix](#dec-vt220-level-decscl-pc-selects-reply-form) | A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. |
| ❔ not checked yet | [Hiding and showing the cursor](#dec-vt220-modes-dectcem-is-a-mode) | Programs that draw animations, progress bars or full-screen pictures often hide the blinking cursor so it does not flicker around the screen, and show it again when they are done.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ❔ not checked yet | [Switching between national and international alphabets](#dec-vt220-modes-decnrcm-is-a-mode) | VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once.<br>*The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.* |
| ✅ pass | [Hiding the text cursor](#dec-vt220-rendering-dectcem-hides-cursor) | The cursor is positioned between two square brackets and switched off. |
| ❌ fail | [Drawing a small downloaded hollow box](#dec-vt220-rendering-decdld-loads-custom-glyph) | A program can supply its own tiny letter shapes. |
| 🚫 unsupported | [Asking the terminal for its model number and version](#dec-vt220-reports-da2-reply-shape) | Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. |
| 🚫 unsupported | [Asking whether a printer is attached](#dec-vt220-reports-dsr-printer-status-answered) | A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. |
| 🚫 unsupported | [Asking whether the programmable keys are locked](#dec-vt220-reports-dsr-udk-status-answered) | On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. |
| 🚫 unsupported | [Asking which keyboard language is set](#dec-vt220-reports-dsr-keyboard-language-answered) | DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. |
| ❌ fail | [A soft reset turns automatic wrapping off](#dec-vt220-reset-decstr-turns-autowrap-off) | With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. |
| ❌ fail | [A soft reset switches typing over back on](#dec-vt220-reset-decstr-resets-insert-mode) | In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. |
| ❌ fail | [A soft reset makes new text plain and erasable again](#dec-vt220-reset-decstr-resets-character-attributes) | Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. |
| ❌ fail | [A soft reset forgets a saved cursor position](#dec-vt220-reset-decstr-resets-saved-cursor) | A program can save the cursor position and later jump back to it. |
| ❌ fail | [A soft reset brings back ordinary letters](#dec-vt220-reset-decstr-resets-character-sets) | Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on st in an isolated X11 window (test demo)](../media/f9/f97a7f5e1a1359ad2f75849d820348c402e35ed8f3c5dbc896cb10a11cda784e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ✅ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on st in an isolated X11 window (test demo)](../media/16/162e5624c779d2d705a597a6acd9dfea102326ffda84bcd008bc081e0c74352e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/ich-inserts-blank-characters#by-count` ✅, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ✅, `ecma-48/edit/ich-inserts-blank-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ✅ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Typing in insert mode on st in an isolated X11 window (test demo)](../media/50/50d68cb339bb6141d5da94f4adc056c2148797ff5d2fc88757ce25c632b946af.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/irm-inserts-written-characters#insert` ✅, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ✅, `ecma-48/edit/irm-inserts-written-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `ecma-48/edit/irm-inserts-written-characters#insert`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/irm-inserts-written-characters#reset-replaces`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/irm-inserts-written-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ech-erases-characters-at-cursor"></a>

## ✅ Blanking out a few characters

A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it.

**What you should see:** Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left.

![Blanking out a few characters on st in an isolated X11 window (test demo)](../media/d1/d188f3b73605dcf94340b3b3571d868490c6f061571467822f9b2c10b3873742.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ech-erases-characters-at-cursor/README.md)

<sub>`ecma-48/erase/ech-erases-characters-at-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ech-erases-characters-at-cursor#by-count` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#by-count`: Readback: printed screen contents
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on st in an isolated X11 window (test demo)](../media/f9/f9ee1da2b401f0a7d4ebaee0988b09b21888cd793e70b5281fef072a3a9395ed.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205624Z-49ec`, single cold capture, recorded 2026-12-19T20:56:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on st in an isolated X11 window (test demo)](../media/e6/e639728485a5884638366aeeefca347b0a79a6adb65e9836d81c80236c20c95d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T063920Z-0cc9`, primary cold run of a paired acquisition, recorded 2026-12-20T06:39:20Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment f2f2f6ecb7a7322386234b5322870da45a4c68b1b28b125b3431551b19c89b21.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on st in an isolated X11 window (test demo)](../media/b7/b7d072ea71786721409ad4330c0c95cbfda078c0c01533e1916908c44806d5ed.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T063920Z-0cc9`, primary cold run of a paired acquisition, recorded 2026-12-20T06:39:20Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment f2f2f6ecb7a7322386234b5322870da45a4c68b1b28b125b3431551b19c89b21.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: screen grid
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on st in an isolated X11 window (test demo)](../media/bc/bc5a3264f3ee9fd6f6245dccb72b98b32d813719dde48085bfce4f04fbed89ac.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: Readback: printed screen contents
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

- Run `2026-12-19T205624Z-49ec`, single cold capture, recorded 2026-12-19T20:56:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.

</details>

<a id="dec-vt100-cursor-decsc-saves-cursor-position"></a>

## ✅ Saving and restoring the cursor position

A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly.

**What you should see:** The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write "far away". When restoring fails, A appears right after "far away" in the bottom-right corner, or at the top-left corner, and the dot stays visible.

![Saving and restoring the cursor position on st in an isolated X11 window (test demo)](../media/f3/f338627d36988d2ff9bcaceac0b38b2a0a508288e6b7caf028d5723f669dcef7.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-cursor-position/README.md)

<sub>`dec-vt100/cursor/decsc-saves-cursor-position` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-cursor-position#restores-position` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#after-writing` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt100/cursor/decsc-saves-cursor-position#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ❌ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on st in an isolated X11 window (test demo)](../media/74/749bfe66fc74302f8160e5028318ab44ac726a838e5320a5f5b258f94d80c160.png)

**What went wrong**

- Test *home-of-region*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 1
- Test *after-relative-motion*: expected the terminal to report the cursor at row 3, column 4; it reported row 7, column 4
- Test *after-margin-clamp*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 1
- Test *demo*: expected an answer like `ESC [ 3 ; 4 R`; it answered `ESC [ 7 ; 4 R`

6 behaviours on this card rely on this one and were not scored: [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode), [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset), [Asking for a compatibility level that does not exist changes nothing](#dec-vt220-level-decscl-ignores-unsupported-level), [In VT100 mode the soft reset is ignored](#dec-vt220-level-decstr-ignored-at-level-one), [A soft reset does not move the cursor](#dec-vt220-reset-decstr-keeps-cursor-position), [A soft reset undoes a scrolling region and relative addressing](#dec-vt220-reset-decstr-resets-origin-mode-and-margins).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ❌, `dec-vt100/reports/cpr-honours-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205624Z-49ec`, single cold capture, recorded 2026-12-19T20:56:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT220

A VT220 answers a device-identification question with 62, followed by numbers for its optional features. This tells programs which generation of terminal they are using.

**What you should see:** The terminal's answer starts with ESC \[ ? 6 2, like the correct answer above it. Numbers after 62 describe optional features and may differ.

![Identifying as a VT220 on st in an isolated X11 window (test demo)](../media/da/dadea7aaacf8c91c8414ab875c8faac0ad244f1fac8c5de424a02a28e762dbec.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 2 ; … c`; it answered `ESC [ ? 6 c`
- Test *demo*: expected an answer like `ESC [ ? 6 2 ; … c`; it answered `ESC [ ? 6 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt220)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt220 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on st in an isolated X11 window (test demo)](../media/1c/1c5e874688e2d4deeea6f8a8da7a04f2c1c1bc3a140422c8fc2eba0a156908b7.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt100/wrap/decawm-pending-wrap#advance`: Readback: printed screen contents
- Note from test `dec-vt100/wrap/decawm-pending-wrap#mid-screen`: Readback: printed screen contents
- Note from test `dec-vt100/wrap/decawm-pending-wrap#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-edit-ich-leaves-cursor-in-place"></a>

## ✅ Making room for characters leaves the cursor where it is

A program can open a gap of blank spaces at the cursor, pushing the rest of the line to the right, and then type into the gap. That only works if the cursor stays at the start of the gap, which is what DEC terminals do.

**What you should see:** Row 6 held 0123456789. With the cursor on the 3, a gap of three blanks was opened and then abc was typed. Row 6 must read 012abc3456789: the letters fill the gap exactly. After typing, the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 7", just after the c. A terminal that sends the cursor to the start of the line shows abc at the beginning of row 6, followed by the gap and 3456789, and answers column 4.

![Making room for characters leaves the cursor where it is on st in an isolated X11 window (test demo)](../media/75/754fff3d30448e6cae91cd194a758995712ecfe0761229840118bf74220dbd24.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/edit/ich-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/edit/ich-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/edit/ich-leaves-cursor-in-place#cursor` ✅, `dec-vt220/edit/ich-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-edit-ich-zero-parameter-inserts-one"></a>

## ✅ Making room for "zero" characters makes room for one

When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. Programs that compute the size of the gap rely on this being consistent.

**What you should see:** Row 6 held 0123456789. With the cursor on the 4, a gap of "0" characters was opened. Row 6 must read 0123 456789: one blank before the 4, and the line one character longer. A terminal that takes zero literally leaves 0123456789 unchanged.

![Making room for "zero" characters makes room for one on st in an isolated X11 window (test demo)](../media/24/2477aed0cb71009967ca27d7766781f2248847ea61037be68e2a33c82857550b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/edit/ich-zero-parameter-inserts-one/README.md)

<sub>`dec-vt220/edit/ich-zero-parameter-inserts-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/edit/ich-zero-parameter-inserts-one#zero` ✅, `dec-vt220/edit/ich-zero-parameter-inserts-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt220/edit/ich-zero-parameter-inserts-one#zero`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `dec-vt220/edit/ich-zero-parameter-inserts-one#demo`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsed-skips-protected-cells"></a>

## ❌ Selective erase of the screen spares protected text

A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen.

**What you should see:** The title, the explanation and the form labels "Name:" and "City:" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers "Ada Lovelace" and "London" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too.

![Selective erase of the screen spares protected text on st in an isolated X11 window (test demo)](../media/2c/2c321b52e1d5ffdd5571c846fa3a2fa8c160687f23420d5d4a543cf443ee16f6.png)

**What went wrong**

- Test *above*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *all*: expected the cell at row 3, column 5 to hold “E”; the cell at row 3, column 5 held an empty cell; expected the cell at row 3, column 6 to hold “F”; the cell at row 3, column 6 held an empty cell
- Test *below*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *demo*: expected the cell at row 1, column 1 to hold “S”; the cell at row 1, column 1 held an empty cell; expected the cell at row 6, column 1 to hold “N”; the cell at row 6, column 1 held an empty cell; expected the cell at row 6, column 5 to hold “:”; the cell at row 6, column 5 held an empty cell; expected the cell at row 7, column 1 to hold “C”; the cell at row 7, column 1 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/erase/decsed-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsed-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsed-skips-protected-cells#above` ❌, `dec-vt220/erase/decsed-skips-protected-cells#all` ❌, `dec-vt220/erase/decsed-skips-protected-cells#below` ❌, `dec-vt220/erase/decsed-skips-protected-cells#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T130803Z-b6ff`, primary cold run of a paired acquisition, recorded 2026-12-22T13:08:03Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `101f4f082ba608fa5c4482f32e5bbf2410f5959a`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment dfd1c46d6f74b538a5dd4cfca4a8102cde829c0dcbeb8745df61ff09c7490190.
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#above`: screen print cannot show attributes on this terminal; Readback: printed screen contents
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#all`: screen print cannot show attributes on this terminal; Readback: printed screen contents
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#below`: screen print cannot show attributes on this terminal; Readback: printed screen contents
- Note from test `dec-vt220/erase/decsed-skips-protected-cells#demo`: screen print cannot show attributes on this terminal; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsel-skips-protected-cells"></a>

## ❌ Selective erase of a line spares protected text

Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. A form-filling program uses it to clear one answer field without redrawing its label.

**What you should see:** Rows 6 and 7 each hold a protected label and an unprotected answer. Only row 6 was selectively erased. Row 6 must show just "Name:" and the protected "(required)" after the gap where the answer was; row 7 must still read "City: London", because erasing a line must not touch other lines. If "Ada Lovelace" is still on row 6, the erase did nothing; if "Name:" or "(required)" is gone, it erased protected text; if "London" is gone, it erased more than one line.

![Selective erase of a line spares protected text on st in an isolated X11 window (test demo)](../media/b1/b1254fb97a3c4501d3f64a594b5907765f7c518f73896aaaaca7145357af3eb9.png)

**What went wrong**

- Test *to-end*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *from-start*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *whole-line*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *demo*: expected the cell at row 6, column 1 to hold “N”; the cell at row 6, column 1 held an empty cell; expected the cell at row 6, column 5 to hold “:”; the cell at row 6, column 5 held an empty cell; expected the cell at row 6, column 30 to hold “(”; the cell at row 6, column 30 held an empty cell

One behaviour on this card relies on this one and was not scored: [Saving the cursor also saves whether new text is protected](#dec-vt220-erase-decsc-saves-protection-state).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/erase/decsel-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsel-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsel-skips-protected-cells#to-end` ❌, `dec-vt220/erase/decsel-skips-protected-cells#from-start` ❌, `dec-vt220/erase/decsel-skips-protected-cells#whole-line` ❌, `dec-vt220/erase/decsel-skips-protected-cells#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T220131Z-8be2`, primary cold run of a paired acquisition, recorded 2026-12-22T22:01:31Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `aa61c0348851a4a89f23741df0065e7e2fc9f52d`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6ace4c4fedd30ba106a4883d420c317b3dc983c8dcc823372ab07d40430685c3.
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#to-end`: screen print cannot show attributes on this terminal; Readback: printed screen contents
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#from-start`: screen print cannot show attributes on this terminal; Readback: printed screen contents
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#whole-line`: screen print cannot show attributes on this terminal; Readback: printed screen contents
- Note from test `dec-vt220/erase/decsel-skips-protected-cells#demo`: screen print cannot show attributes on this terminal; Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-ed-and-el-ignore-protection"></a>

## ✅ Ordinary erasing removes protected text too

Protecting text only shields it from the special "selective" erase. The ordinary erase-line and erase-screen commands must still remove everything, protected or not, so a program can always wipe the screen clean.

**What you should see:** Rows 6 and 8 held protected text. Row 6 was erased with an ordinary erase-line and everything from row 8 down with an ordinary erase-screen; both must be empty now, and only the title and the explanation remain. If you can read "PROTECTED TEXT" on row 6 or row 8, the terminal let the protection block an ordinary erase.

![Ordinary erasing removes protected text too on st in an isolated X11 window (test demo)](../media/ce/ced08055652208a4d4435fb62cdf7a0b9fbd4aeff9a84e1556143a7f614902c9.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/ed-and-el-ignore-protection/README.md)

<sub>`dec-vt220/erase/ed-and-el-ignore-protection` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ed-and-el-ignore-protection#el` ✅, `dec-vt220/erase/ed-and-el-ignore-protection#ed` ✅, `dec-vt220/erase/ed-and-el-ignore-protection#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt220/erase/ed-and-el-ignore-protection#el`: Readback: printed screen contents
- Note from test `dec-vt220/erase/ed-and-el-ignore-protection#ed`: Readback: printed screen contents
- Note from test `dec-vt220/erase/ed-and-el-ignore-protection#demo`: Readback: printed screen contents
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

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.

</details>

<a id="dec-vt220-erase-selective-erase-leaves-cursor-in-place"></a>

## ✅ Selective erasing leaves the cursor where it is

Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards.

**What you should see:** The cursor was put on the dot after "cursor here -&gt;" in row 6, and the rest of the line and then the rest of the screen were selectively erased. A \* was written afterwards and should cover the dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 6, column 40". A terminal whose erase moved the cursor puts the \* somewhere else and answers a different position.

![Selective erasing leaves the cursor where it is on st in an isolated X11 window (test demo)](../media/a3/a32ffc068a134f41adf0fada00716d90db9ada954413a6315b74f5e00e872c23.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/selective-erase-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/erase/selective-erase-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/selective-erase-leaves-cursor-in-place#decsed` ✅, `dec-vt220/erase/selective-erase-leaves-cursor-in-place#decsel` ✅, `dec-vt220/erase/selective-erase-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-ech-leaves-cursor-in-place"></a>

## ✅ Erasing a few characters leaves the cursor where it is

A program can blank out a few characters starting at the cursor, for example to clear the old contents of a short field before typing new ones. The cursor must stay at the start of the blanked area, so the new text goes where the old one was.

**What you should see:** Row 6 held 0123456789ABCDEF. The cursor was put on the 4, four characters were erased, and then a \* was written. Row 6 must read 0123\*   89ABCDEF: the \* sits where the 4 was, followed by three blanks. After the \* was written the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 6", just after the \*. A terminal that moved the cursor past the erased characters shows 0123    \*9ABCDEF and answers column 10.

![Erasing a few characters leaves the cursor where it is on st in an isolated X11 window (test demo)](../media/ad/ad215fdc4bf6a7c50be9528ebfa5c6cb8b603bfbe1fc74bb633470d0bb6d9c33.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/ech-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/erase/ech-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ech-leaves-cursor-in-place#cursor` ✅, `dec-vt220/erase/ech-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt220/erase/ech-leaves-cursor-in-place#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-ech-zero-parameter-erases-one"></a>

## ✅ Erasing "zero" characters erases one

When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. Programs that compute the count and sometimes produce a zero rely on this being consistent.

**What you should see:** Row 6 held 0123456789. The cursor was put on the 4 and an erase of "0" characters was sent. Row 6 must read 0123 56789: exactly one blank where the 4 was. A terminal that takes zero literally leaves 0123456789 unchanged; one that misreads it may erase more.

![Erasing "zero" characters erases one on st in an isolated X11 window (test demo)](../media/09/09383b05a9e22ac09a897a6f056134dd444166598b089d28c377a14100e3534b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/ech-zero-parameter-erases-one/README.md)

<sub>`dec-vt220/erase/ech-zero-parameter-erases-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ech-zero-parameter-erases-one#zero` ✅, `dec-vt220/erase/ech-zero-parameter-erases-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt220/erase/ech-zero-parameter-erases-one#zero`: Readback: printed screen contents
- Note from test `dec-vt220/erase/ech-zero-parameter-erases-one#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-keyboard-decudk-invokes-loaded-string"></a>

## ❌ A loaded Shift-function key sends its text

The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. Only one unlocked key definition is tested, not the whole programmable keyboard.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![A loaded Shift-function key sends its text on st in an isolated X11 window (test demo)](../media/98/98be96f53f3759e1bc59468f70c89134027b369d9e4f01717c83554ee9b56749.png)

**What went wrong**

- Test *scored*: expected the terminal to send `U D K`; it sent `ESC [ 1 7 ; 2 ~`
- Test *demo*: expected the terminal to send `U D K`; it sent `ESC [ 1 7 ; 2 ~`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/keyboard/decudk-invokes-loaded-string/README.md)

<sub>`dec-vt220/keyboard/decudk-invokes-loaded-string` · status verified-provisional · tests `dec-vt220/keyboard/decudk-invokes-loaded-string#scored` ❌, `dec-vt220/keyboard/decudk-invokes-loaded-string#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Exact check for test `dec-vt220/keyboard/decudk-invokes-loaded-string#scored`: expected `(:INPUT (:BYTES 85 68 75))`; input bytes `ESC [ 1 7 ; 2 ~ (fail) [hex: 1B 5B 31 37 3B 32 7E] (gui)`
- Exact check for test `dec-vt220/keyboard/decudk-invokes-loaded-string#demo`: expected `(:INPUT (:BYTES 85 68 75))`; input bytes `ESC [ 1 7 ; 2 ~ (fail) [hex: 1B 5B 31 37 3B 32 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ⏸️ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Cursor jumps inside a scrolling region (origin mode)”](#dec-vt100-cursor-cup-honours-origin-mode), which came out unobservable on this terminal, so its own checks could not be trusted and were not scored.

That in turn relies on [“Cursor reports inside a scrolling region (origin mode)”](#dec-vt100-reports-cpr-honours-origin-mode), which came out fail on this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ⏸️, `dec-vt220/level/decscl-performs-soft-reset#margins` ⏸️, `dec-vt220/level/decscl-performs-soft-reset#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205624Z-49ec`, single cold capture, recorded 2026-12-19T20:56:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.

</details>

<a id="dec-vt220-level-decscl-ignores-unsupported-level"></a>

## ⏸️ Asking for a compatibility level that does not exist changes nothing

If a program asks a terminal for a compatibility level it does not have, the request must be ignored, not half-obeyed: in particular the terminal must not reset its settings. Programs written for newer terminals can then ask for their level without upsetting older ones.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, and the terminal was then asked for compatibility level 69, which no terminal has. Nothing should change: the cursor was then sent to "row 24", which inside the region means its last row, row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2", the position after A counted from the top of the region. A terminal that reset itself puts the A on row 24 instead and answers row 24.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out unobservable on this terminal, so its own checks could not be trusted and were not scored.

That in turn relies on [“Cursor reports inside a scrolling region (origin mode)”](#dec-vt100-reports-cpr-honours-origin-mode), which came out fail on this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-ignores-unsupported-level/README.md)

<sub>`dec-vt220/level/decscl-ignores-unsupported-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-ignores-unsupported-level#keeps-origin-mode` ⏸️, `dec-vt220/level/decscl-ignores-unsupported-level#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205624Z-49ec`, single cold capture, recorded 2026-12-19T20:56:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.

</details>

<a id="dec-vt220-level-decstr-ignored-at-level-one"></a>

## ⏸️ In VT100 mode the soft reset is ignored

When a VT220 is told to behave like a VT100, it must also ignore the VT220's own commands, because a real VT100 does not know them. The soft reset is one of them, so in VT100 mode it must change nothing.

**What you should see:** The terminal was switched to VT100 mode, rows 5 to 10 were made a scrolling region with positions counted from its top, and then a soft reset was sent, which a VT100 does not know. The cursor was then sent to "row 24", which inside the region means row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2". A terminal that obeyed the soft reset puts the A on row 24 and answers row 24.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out unobservable on this terminal, so its own checks could not be trusted and were not scored.

That in turn relies on [“Cursor reports inside a scrolling region (origin mode)”](#dec-vt100-reports-cpr-honours-origin-mode), which came out fail on this terminal.

[Compare with the original](../../library/dec-vt220/level/decstr-ignored-at-level-one/README.md)

<sub>`dec-vt220/level/decstr-ignored-at-level-one` · status draft · tests `dec-vt220/level/decstr-ignored-at-level-one#keeps-origin-mode` ⏸️, `dec-vt220/level/decstr-ignored-at-level-one#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205624Z-49ec`, single cold capture, recorded 2026-12-19T20:56:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.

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

- Run `2026-12-19T205624Z-49ec`, single cold capture, recorded 2026-12-19T20:56:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.

</details>

<a id="dec-vt220-level-s8c1t-selects-eight-bit-replies"></a>

## ❌ Eight-bit replies use a one-byte command prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![Eight-bit replies use a one-byte command prefix on st in an isolated X11 window (test demo)](../media/09/09a3e36986124f421548fa04b6401af9ebe2d2b1279bfb9419fe91941956bbd1.png)

**What went wrong**

- Test *reply-prefix*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *demo*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`

One behaviour on this card relies on this one and was not scored: [Seven-bit replies use a two-byte command prefix](#dec-vt220-level-s7c1t-selects-seven-bit-replies).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/s8c1t-selects-eight-bit-replies/README.md)

<sub>`dec-vt220/level/s8c1t-selects-eight-bit-replies` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/s8c1t-selects-eight-bit-replies#reply-prefix` ❌, `dec-vt220/level/s8c1t-selects-eight-bit-replies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205624Z-49ec`, single cold capture, recorded 2026-12-19T20:56:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.
- Note from test `dec-vt220/level/s8c1t-selects-eight-bit-replies#reply-prefix`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/s8c1t-selects-eight-bit-replies#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-pc-selects-reply-form"></a>

## ❌ The compatibility command chooses the reply prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![The compatibility command chooses the reply prefix on st in an isolated X11 window (test demo)](../media/91/91c7acd23138b4e74e405519c268d95f1e1219f8f5f5e6cbb9bbc7a390d5825b.png)

**What went wrong**

- Test *pc-0*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *pc-2*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *pc-omitted*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *demo*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-pc-selects-reply-form/README.md)

<sub>`dec-vt220/level/decscl-pc-selects-reply-form` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-pc-selects-reply-form#pc-1` ✅, `dec-vt220/level/decscl-pc-selects-reply-form#pc-0` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#pc-2` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#pc-omitted` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205624Z-49ec`, single cold capture, recorded 2026-12-19T20:56:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.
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

![Hiding and showing the cursor on st in an isolated X11 window (test demo)](../media/04/0427d22a814239b4da86168ac825942ff7aaf0e8165c53f600031f30ca86b701.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *round-trip*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/modes/dectcem-is-a-mode/README.md)

<sub>`dec-vt220/modes/dectcem-is-a-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/modes/dectcem-is-a-mode#round-trip` ❔, `dec-vt220/modes/dectcem-is-a-mode#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141419Z-5157`, single session with resets between cases, recorded 2026-12-19T14:14:19Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `dec-vt220/modes/dectcem-is-a-mode#round-trip`: DECRQM not answered
- Note from test `dec-vt220/modes/dectcem-is-a-mode#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-modes-decnrcm-is-a-mode"></a>

## ❔ Switching between national and international alphabets

VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. A single switch selects between the two ways of working.

**What you should see:** The terminal was asked to switch to national alphabets. On a terminal that can report this switch, "Terminal answered:" should say ?42 is set, matching "Correct answer". A real VT220 cannot send this report. No alphabet sample is drawn here, so this picture does not demonstrate that any letters changed.

![Switching between national and international alphabets on st in an isolated X11 window (test demo)](../media/f6/f6aae72df0343726538f1656398d2d1ebad973340597988ca7c89bdb22d76139.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *round-trip*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No mode report (DECRQM) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/modes/decnrcm-is-a-mode/README.md)

<sub>`dec-vt220/modes/decnrcm-is-a-mode` · status draft · tests `dec-vt220/modes/decnrcm-is-a-mode#round-trip` ❔, `dec-vt220/modes/decnrcm-is-a-mode#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141419Z-5157`, single session with resets between cases, recorded 2026-12-19T14:14:19Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `dec-vt220/modes/decnrcm-is-a-mode#round-trip`: DECRQM not answered
- Note from test `dec-vt220/modes/decnrcm-is-a-mode#demo`: DECRQM not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-rendering-dectcem-hides-cursor"></a>

## ✅ Hiding the text cursor

The cursor is positioned between two square brackets and switched off. The letters remain; only the cursor should disappear.

**What you should see:** Row 8 reads Cursor target: \[ \]. The blank inside the brackets has no visible cursor block or underline. A mode report alone cannot prove it vanished.

![Hiding the text cursor on st in an isolated X11 window (test demo)](../media/2a/2aecc959b6751fa4164f4c9f3f61ae631fbe8ce96c38de266a9b645ebebe3da4.png)

![Hiding the text cursor on st in an isolated X11 window (test scored)](../media/2a/2aecc959b6751fa4164f4c9f3f61ae631fbe8ce96c38de266a9b645ebebe3da4.png)

Screen measurements for test demo <img src="../media/18/18fd55a4aa11cbd45a559628ce2a64be064d31a541e0d5e9bb67aa7fca1187a5.png" alt="cursor between the brackets before the hide request" width="240">

Screen measurements for test scored <img src="../media/18/18fd55a4aa11cbd45a559628ce2a64be064d31a541e0d5e9bb67aa7fca1187a5.png" alt="cursor between the brackets before the hide request" width="240">

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. The filled cursor was visible between the brackets before the hide request. Only that cell changed and it became blank.

[Compare with the original](../../library/dec-vt220/rendering/dectcem-hides-cursor/README.md)

<sub>`dec-vt220/rendering/dectcem-hides-cursor` · status draft · tests `dec-vt220/rendering/dectcem-hides-cursor#demo` ✅, `dec-vt220/rendering/dectcem-hides-cursor#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T093954Z-b2ec`, primary cold run of a paired acquisition, recorded 2026-12-23T09:39:54Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 00a01ad96d077994645c6dd3957609ded3ee9c58d065b7559447073f67660e91.
- Note from test `dec-vt220/rendering/dectcem-hides-cursor#demo`: The filled cursor was visible between the brackets before the hide request. Only that cell changed and it became blank.
- Note from test `dec-vt220/rendering/dectcem-hides-cursor#scored`: The filled cursor was visible between the brackets before the hide request. Only that cell changed and it became blank.
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot appearance: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot appearance: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-rendering-decdld-loads-custom-glyph"></a>

## ❌ Drawing a small downloaded hollow box

A program can supply its own tiny letter shapes. This demo supplies a hollow box and draws it three times, then switches back to ordinary letters. It tests one shape, not a complete downloadable font.

**What you should see:** Row 6 says ASCII: !!! with ordinary exclamation marks. Row 8 says Custom: followed by three hollow rectangular boxes, not exclamation marks. The boxes have seven dot columns and ten dot rows before the emulator scales them to its font. Row 10 says Back to ASCII: !!! with ordinary punctuation again.

![Drawing a small downloaded hollow box on st in an isolated X11 window (test demo)](../media/a9/a9da42247de56056809c67903dc61e5a250216c4751d0e31240b409f4603a072.png)

![Drawing a small downloaded hollow box on st in an isolated X11 window (test scored)](../media/a9/a9da42247de56056809c67903dc61e5a250216c4751d0e31240b409f4603a072.png)

**What went wrong**

- Test *demo*: Four characters appeared after the Custom label. The last three match the ordinary exclamation marks above and below them pixel for pixel. The test requested three hollow boxes.
- Test *scored*: Four characters appeared after the Custom label. The last three match the ordinary exclamation marks above and below them pixel for pixel. The test requested three hollow boxes.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt220/rendering/decdld-loads-custom-glyph/README.md)

<sub>`dec-vt220/rendering/decdld-loads-custom-glyph` · status draft · tests `dec-vt220/rendering/decdld-loads-custom-glyph#demo` ❌, `dec-vt220/rendering/decdld-loads-custom-glyph#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T093954Z-b2ec`, primary cold run of a paired acquisition, recorded 2026-12-23T09:39:54Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 00a01ad96d077994645c6dd3957609ded3ee9c58d065b7559447073f67660e91.
- Note from test `dec-vt220/rendering/decdld-loads-custom-glyph#demo`: Four characters appeared after the Custom label. The last three match the ordinary exclamation marks above and below them pixel for pixel. The test requested three hollow boxes.
- Note from test `dec-vt220/rendering/decdld-loads-custom-glyph#scored`: Four characters appeared after the Custom label. The last three match the ordinary exclamation marks above and below them pixel for pixel. The test requested three hollow boxes.
- Picture check for snapshot custom-glyph: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot custom-glyph: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot custom-glyph: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot custom-glyph: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-da2-reply-shape"></a>

## 🚫 Asking the terminal for its model number and version

Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. The answer is a short coded reply with a few numbers, which programs use to work around known quirks of particular models.

**What you should see:** The terminal was asked for its model number and version. The line "Terminal answered:" shows its reply character by character: ESC \[ &gt;, at least two numbers separated by ; and a final c, like the example on the line "Correct answer:" (a VT220 sends 1 as its first number and three numbers in all; the version and options vary). "(no answer)", a reply without the &gt;, or one with fewer than two numbers, is a failure.

![Asking the terminal for its model number and version on st in an isolated X11 window (test demo)](../media/9b/9b87ba6145d0bde803025744b88c80e938da3a7eb69e98929325800dfa7c1c9b.png)

**What went wrong**

- Test *no-parameter*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *zero-parameter*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/da2-reply-shape/README.md)

<sub>`dec-vt220/reports/da2-reply-shape` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/reports/da2-reply-shape#no-parameter` 🚫, `dec-vt220/reports/da2-reply-shape#zero-parameter` 🚫, `dec-vt220/reports/da2-reply-shape#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt220/reports/da2-reply-shape#no-parameter`: no reply before the sentinel
- Note from test `dec-vt220/reports/da2-reply-shape#zero-parameter`: no reply before the sentinel
- Note from test `dec-vt220/reports/da2-reply-shape#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-printer-status-answered"></a>

## 🚫 Asking whether a printer is attached

A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. The terminal answers with one of three coded replies: ready, not ready, or no printer. (Later DEC terminals that can serve two sessions at once have two more: busy, and in use by the other session.)

**What you should see:** The terminal was asked about its printer. The line "Terminal answered:" must show one of the answers listed under it: ESC \[ ? 1 0 n (ready), ESC \[ ? 1 1 n (not ready) or ESC \[ ? 1 3 n (no printer), or the two-session answers ESC \[ ? 1 8 n and ESC \[ ? 1 9 n; a terminal with no printer port at all would normally say ESC \[ ? 1 3 n. "(no answer)" or anything else is a failure.

![Asking whether a printer is attached on st in an isolated X11 window (test demo)](../media/95/9571aeab92e819c49d0dc304e79be4865fd0fa954a262da9b890c6768cae19d9.png)

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-printer-status-answered/README.md)

<sub>`dec-vt220/reports/dsr-printer-status-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-printer-status-answered#answered` 🚫, `dec-vt220/reports/dsr-printer-status-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt220/reports/dsr-printer-status-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-printer-status-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-udk-status-answered"></a>

## 🚫 Asking whether the programmable keys are locked

On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. A program asks first whether the keys are locked, and the terminal answers with one of two coded replies: unlocked or locked.

**What you should see:** The terminal was asked whether its programmable keys are locked. The line "Terminal answered:" must show ESC \[ ? 2 0 n (unlocked) or ESC \[ ? 2 1 n (locked), as listed under it. "(no answer)" or anything else is a failure.

![Asking whether the programmable keys are locked on st in an isolated X11 window (test demo)](../media/8d/8d68c0f28c0b04950b14ee98f3a3e13b1f1ebd3dca14b6eeb5fd2821d63c2bf7.png)

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-udk-status-answered/README.md)

<sub>`dec-vt220/reports/dsr-udk-status-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-udk-status-answered#answered` 🚫, `dec-vt220/reports/dsr-udk-status-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt220/reports/dsr-udk-status-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-udk-status-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-keyboard-language-answered"></a>

## 🚫 Asking which keyboard language is set

DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. The terminal answers with a coded reply that carries a number for the language, such as 1 for North American or 7 for German.

**What you should see:** The terminal was asked for its keyboard language. The line "Terminal answered:" must start with ESC \[ ? 2 7 ; followed by a language number and end in n, like the example under it (1 is North American); later terminals add more numbers before the n. "(no answer)" or a reply that does not start ESC \[ ? 2 7 is a failure.

![Asking which keyboard language is set on st in an isolated X11 window (test demo)](../media/cf/cf150c0d1869df5d8335b403c70c1dba55f4b12f4e72998d359aef6e585f5b28.png)

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-keyboard-language-answered/README.md)

<sub>`dec-vt220/reports/dsr-keyboard-language-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-keyboard-language-answered#answered` 🚫, `dec-vt220/reports/dsr-keyboard-language-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt220/reports/dsr-keyboard-language-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-keyboard-language-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-keeps-cursor-position"></a>

## ⏸️ A soft reset does not move the cursor

A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. Unlike a full reset, it must leave the cursor where it was, so a program can tidy up the terminal's settings in the middle of drawing and carry on writing at the same place.

**What you should see:** The cursor was put on the dot after "Soft reset here -&gt;" in row 8, and then the terminal got a soft reset. A \* was written straight after the reset, so it should cover that dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 8, column 41", the place just after the \*. A terminal that sends the cursor home on a soft reset puts the \* in the top-left corner over the first letter of the title, and answers row 1, column 2.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“A soft reset undoes a scrolling region and relative addressing”](#dec-vt220-reset-decstr-resets-origin-mode-and-margins), which came out unobservable on this terminal, so its own checks could not be trusted and were not scored.

That in turn relies on [“Cursor reports inside a scrolling region (origin mode)”](#dec-vt100-reports-cpr-honours-origin-mode), which came out fail on this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-keeps-cursor-position/README.md)

<sub>`dec-vt220/reset/decstr-keeps-cursor-position` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-keeps-cursor-position#mid-screen` ⏸️, `dec-vt220/reset/decstr-keeps-cursor-position#bottom-right` ⏸️, `dec-vt220/reset/decstr-keeps-cursor-position#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.

</details>

<a id="dec-vt220-reset-decstr-resets-origin-mode-and-margins"></a>

## ⏸️ A soft reset undoes a scrolling region and relative addressing

Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. A soft reset must undo both, so the next program finds the whole screen scrolling and row numbers counted from the top of the screen.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal got a soft reset. The A covers the dot at the start of row 12 (counted from the top of the screen), and the B covers the dot at the start of row 11, because a line feed from row 10 simply moved down. The sentence on row 6 has not moved. If origin mode survived, the A lands on row 10 instead; if the scrolling region survived, the line feed scrolls rows 5 to 10 up, the sentence moves to row 5 and the B ends up on row 10.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Cursor jumps inside a scrolling region (origin mode)”](#dec-vt100-cursor-cup-honours-origin-mode), which came out unobservable on this terminal, so its own checks could not be trusted and were not scored.

That in turn relies on [“Cursor reports inside a scrolling region (origin mode)”](#dec-vt100-reports-cpr-honours-origin-mode), which came out fail on this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-origin-mode-and-margins/README.md)

<sub>`dec-vt220/reset/decstr-resets-origin-mode-and-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-resets-origin-mode-and-margins#origin-mode` ⏸️, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#margins` ⏸️, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205624Z-49ec`, single cold capture, recorded 2026-12-19T20:56:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.

</details>

<a id="dec-vt220-reset-decstr-turns-autowrap-off"></a>

## ❌ A soft reset turns automatic wrapping off

With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. DEC's terminals switch wrapping off on a soft reset, so a program that wants wrapping after a soft reset has to turn it back on.

**What you should see:** After the soft reset, the letters ABCDE were written starting in column 77 of row 5. With wrapping off, the row ends in ABCE: D and then E both land in the last column, E on top of D, and the dot at the start of row 6 stays visible. A terminal that leaves wrapping on shows ABCD at the end of row 5 and puts the E over the dot on row 6.

![A soft reset turns automatic wrapping off on st in an isolated X11 window (test demo)](../media/99/99dee21598d2510792474b4570abe736e8160db05adc780607c063ed90ce7453.png)

**What went wrong**

- Test *last-column-overwrites*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 2
- Test *demo*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-turns-autowrap-off/README.md)

<sub>`dec-vt220/reset/decstr-turns-autowrap-off` · status draft · tests `dec-vt220/reset/decstr-turns-autowrap-off#last-column-overwrites` ❌, `dec-vt220/reset/decstr-turns-autowrap-off#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-insert-mode"></a>

## ❌ A soft reset switches typing over back on

In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. A soft reset must put the terminal back into replace mode, or every later program would scramble its lines by pushing old text along.

**What you should see:** Row 7 first held 0123456789. Insert mode was turned on, the terminal got a soft reset, and ABC was written at the start of row 7. Row 7 must read ABC3456789: the letters replaced 0, 1 and 2. If insert mode survived the reset, the row reads ABC0123456789 instead.

![A soft reset switches typing over back on on st in an isolated X11 window (test demo)](../media/47/47589b437687860a4eea91ac48efc1e46a29081308952fdd43bb3053e2ade58b.png)

**What went wrong**

- Test *overwrites*: expected row 3 to read “Xbcd”; row 3 read “Xabcd”
- Test *demo*: expected row 7 to read “ABC3456789”; row 7 read “ABC0123456789”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-insert-mode/README.md)

<sub>`dec-vt220/reset/decstr-resets-insert-mode` · status draft · tests `dec-vt220/reset/decstr-resets-insert-mode#overwrites` ❌, `dec-vt220/reset/decstr-resets-insert-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt220/reset/decstr-resets-insert-mode#overwrites`: Readback: printed screen contents
- Note from test `dec-vt220/reset/decstr-resets-insert-mode#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-character-attributes"></a>

## ❌ A soft reset makes new text plain and erasable again

Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. A soft reset must switch both off, so text written after it looks plain and can be erased.

**What you should see:** The word BLINKING on row 14 was written before the soft reset and flashes on and off. Row 6, written after the reset, reads "This line must be plain, not in reverse video." in ordinary, steady characters. Row 8 has been selectively erased and is empty. The reset must clear styles for new text, not change the blinking text already drawn.

![A soft reset makes new text plain and erasable again on st in an isolated X11 window (test rendition)](../media/1a/1ac3a585d7c9f066277e2f733c790db764e6f10f96047333272a0d3c1df486d9.png)

![A soft reset makes new text plain and erasable again on st in an isolated X11 window (test rendition)](../media/0d/0d29d110022df11ec48e2483683d8def3ee94f93df64811023d465522d1b2a08.png)

![A soft reset makes new text plain and erasable again on st in an isolated X11 window (test rendition)](../media/0d/0d29d110022df11ec48e2483683d8def3ee94f93df64811023d465522d1b2a08.png)

![A soft reset makes new text plain and erasable again on st in an isolated X11 window (test rendition)](../media/a8/a83dbf24423673becac54ce21fb1d47fefeb20e253ef7a76123593c91500ce28.png)

![A soft reset makes new text plain and erasable again on st in an isolated X11 window (test rendition)](../media/1a/1ac3a585d7c9f066277e2f733c790db764e6f10f96047333272a0d3c1df486d9.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *rendition*: expected the cell at row 3, column 1 to hold “R”; the cell at row 3, column 1 held “R”

**Why this could not be scored**

It depends on [“Selective erase of a line spares protected text”](#dec-vt220-erase-decsel-skips-protected-cells), which came out unobservable on this terminal when this check ran (its newest result is fail), so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-attributes/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-attributes` · status draft · tests `dec-vt220/reset/decstr-resets-character-attributes#rendition` ❌, `dec-vt220/reset/decstr-resets-character-attributes#protection` ⏸️, `dec-vt220/reset/decstr-resets-character-attributes#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T220131Z-8be2`, primary cold run of a paired acquisition, recorded 2026-12-22T22:01:31Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `aa61c0348851a4a89f23741df0065e7e2fc9f52d`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6ace4c4fedd30ba106a4883d420c317b3dc983c8dcc823372ab07d40430685c3.
- Note from test `dec-vt220/reset/decstr-resets-character-attributes#rendition`: Readback: screen checksum (DECRQCRA) read through the screen copy and both phases of the style chart; Readback: screen checksum (DECRQCRA) read through the screen copy and both phases of the style chart; Readback: screen grid attributes; This case checks the letter R and its styles after a soft reset. The separate selective erase check failed.

</details>

<a id="dec-vt220-reset-decstr-resets-saved-cursor"></a>

## ❌ A soft reset forgets a saved cursor position

A program can save the cursor position and later jump back to it. A soft reset must forget the saved position, so a later "jump back" goes to the top-left corner instead of to a place some earlier program chose.

**What you should see:** The cursor position was saved on the dot after "saved here -&gt;" in row 5, the terminal got a soft reset, and then the cursor was told to go back to the saved position. It should go to the top-left corner. The line "Terminal answered:" must match the line above it, "Correct answer: row 1, column 1". A terminal that kept the saved position answers row 5, column 30.

![A soft reset forgets a saved cursor position on st in an isolated X11 window (test demo)](../media/5a/5a49245a4aeb94df41c740371c2d750b412bd2550c5579fab6d3e44017132377.png)

**What went wrong**

- Test *restore-goes-home*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 10
- Test *demo*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-saved-cursor/README.md)

<sub>`dec-vt220/reset/decstr-resets-saved-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-resets-saved-cursor#restore-goes-home` ❌, `dec-vt220/reset/decstr-resets-saved-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111914Z-a113`, single session with resets between cases, recorded 2026-12-19T11:19:14Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-character-sets"></a>

## ❌ A soft reset brings back ordinary letters

Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. A soft reset must switch back to the ordinary alphabet, or a program that crashed while drawing boxes would leave every later letter turned into lines.

**What you should see:** Row 2 contains a small box top: the letters lqqk as they look while the line-drawing alphabet is on, before any reset. Rows 4 and 5 must both show the plain letters lqqk. Row 4 was typed after a soft reset that followed redefining the normal alphabet; row 5 after another soft reset that followed switching to a second alphabet. A terminal that keeps the line-drawing alphabet draws box pieces on row 4 or row 5 instead.

![A soft reset brings back ordinary letters on st in an isolated X11 window (test demo)](../media/3a/3a7f08bd732148c8981392d06cfaa9aaa6c3aed056659c03f11c33a1920cc9f6.png)

**What went wrong**

- Test *g0-designation*: expected row 3 to read “qx”; row 3 read “─│”
- Test *locking-shift*: expected row 3 to read “qx”; row 3 read “─│”
- Test *designation-and-shift*: expected row 8 to read “lqqk”; row 8 read “┌──┐”; expected row 9 to read “lqqk”; row 9 read “┌──┐”
- Test *demo*: expected row 4 to read “lqqk”; row 4 read “┌──┐”; expected row 5 to read “lqqk”; row 5 read “┌──┐”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-sets` · status draft · tests `dec-vt220/reset/decstr-resets-character-sets#g0-designation` ❌, `dec-vt220/reset/decstr-resets-character-sets#locking-shift` ❌, `dec-vt220/reset/decstr-resets-character-sets#designation-and-shift` ❌, `dec-vt220/reset/decstr-resets-character-sets#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T063920Z-0cc9`, primary cold run of a paired acquisition, recorded 2026-12-20T06:39:20Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment f2f2f6ecb7a7322386234b5322870da45a4c68b1b28b125b3431551b19c89b21.
- Note from test `dec-vt220/reset/decstr-resets-character-sets#g0-designation`: Readback: screen grid
- Note from test `dec-vt220/reset/decstr-resets-character-sets#locking-shift`: Readback: screen grid
- Note from test `dec-vt220/reset/decstr-resets-character-sets#designation-and-shift`: Readback: screen grid
- Note from test `dec-vt220/reset/decstr-resets-character-sets#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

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
| dec-vt220 | 50% (17/34) | 77.3% (34/44) | 44 | 17 | 13 | 0 | 4 | 10 | 0 | 0 |
| dec-vt220 (own) | 30.4% (7/23) | 71.9% (23/32) | 32 | 7 | 12 | 0 | 4 | 9 | 0 | 0 |
| dec-vt100 (own) | — (3/4, n<10) | 80% (4/5) | 5 | 3 | 1 | 0 | 0 | 1 | 0 | 0 |
| ecma-48 (own) | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 80% (8/10) | 90.9% (10/11) | 11 | 8 | 2 | 0 | 0 | 1 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | 37.5% (9/24) | 72.7% (24/33) | 33 | 9 | 11 | 0 | 4 | 9 | 0 | 0 |
| cumulative L1–L2 | 50% (17/34) | 77.3% (34/44) | 44 | 17 | 13 | 0 | 4 | 10 | 0 | 0 |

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

- Run `2026-12-23T093954Z-b2ec`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-22T220131Z-8be2`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-22T130803Z-b6ff`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-20T063920Z-0cc9`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- terminal's own plain text copy: `:st`
- line-drawing characters: `"┘┐┌└┼─├┤┴┬│£↑↓→"`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). After checking a known screen and a one-cell change, ttest checks a fresh marker, the right edge and the cleared screen. For character set tests it also verifies eleven line-drawing characters, the pound sign and three arrows against literal UTF-8 and plain ASCII. This reader requires 24 rows of single-column characters and cannot verify attributes.
- Run `2026-12-19T205624Z-49ec`: single cold capture · no level limit · 10 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T141419Z-5157`: single session with resets between cases · no level limit · 2 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T111914Z-a113`: single session with resets between cases · no level limit · 25 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): —
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:unanswered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
