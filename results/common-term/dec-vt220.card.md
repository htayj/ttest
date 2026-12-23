# How common-term in an isolated X11 window did against DEC VT220 (DEC Level 2)

common-term, a Common Lisp terminal, running on a private display with its built-in Terminus bitmap font, its own colour palette and its CPU renderer. Screenshots are its own output. common-term declares no standard, so every result here is a cross-check. Asked for its primary device attributes (DA1) it answers CSI ? 1 ; 2 c, which reads as a VT100 with the Advanced Video Option; asked for its secondary device attributes (DA2) it answers CSI &gt; 1 ; 10 ; 0 c, whose first parameter xterm's table reads as a VT220-class terminal. The two replies disagree; both are shown and neither is treated as a claim. Colours are scored as common-term draws them. When asked for its colours it reports different values (it draws dark red as aa0000 but reports 800000, and draws its default text colour as aaaaaa but reports ffffff); the reported values are recorded separately as a finding. The protocol roster does not cover the full DEC or ECMA suites. The separate ECMA-48 cross-check covers cursor-position reports only. The same person owns and maintains ttest and common-term.

The newest results recorded outcomes for 44 behaviours: 26 pass, 10 fail, 3 unsupported, 5 unobservable. Of the unobservable ones: 5 blocked by another check.

<sub>Verification of the rules themselves: 2 verified; 1 verified-provisional; 33 awaiting re-verification; 8 draft.</sub>

<sub>ttest scorecard · terminal `common-term` 0-unstable-2026-11-24-8bfc651 · standard `dec-vt220`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 44 of the 164 behaviours in [DEC VT220 (DEC Level 2)](../../library/README.md#dec-vt220). The other 120 have not been run on common-term in an isolated X11 window for this card.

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
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ✅ pass | [Saving and restoring the cursor position](#dec-vt100-cursor-decsc-saves-cursor-position) | A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ❌ fail | [Identifying as a VT220](#dec-vt100-reports-da1-vt100-parameters) | A VT220 answers a device-identification question with 62, followed by numbers for its optional features. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Making room for characters leaves the cursor where it is](#dec-vt220-edit-ich-leaves-cursor-in-place) | A program can open a gap of blank spaces at the cursor, pushing the rest of the line to the right, and then type into the gap. |
| ✅ pass | [Making room for "zero" characters makes room for one](#dec-vt220-edit-ich-zero-parameter-inserts-one) | When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. |
| ❌ fail | [Selective erase of the screen spares protected text](#dec-vt220-erase-decsed-skips-protected-cells) | A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. |
| ❌ fail | [Selective erase of a line spares protected text](#dec-vt220-erase-decsel-skips-protected-cells) | Like selective erase of the screen, but limited to the line the cursor is on: unprotected text on that line disappears, protected text on it stays, and other lines are not touched. |
| ⏸️ blocked by another check | [Saving the cursor also saves whether new text is protected](#dec-vt220-erase-decsc-saves-protection-state), [A soft reset makes new text plain and erasable again](#dec-vt220-reset-decstr-resets-character-attributes) | Not scored: they rely on [“Selective erase of a line spares protected text”](#dec-vt220-erase-decsel-skips-protected-cells), which came out fail on this terminal. |
| ✅ pass | [Ordinary erasing removes protected text too](#dec-vt220-erase-ed-and-el-ignore-protection) | Protecting text only shields it from the special "selective" erase. |
| ✅ pass | [Selective erasing leaves the cursor where it is](#dec-vt220-erase-selective-erase-leaves-cursor-in-place) | Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards. |
| ✅ pass | [Erasing a few characters leaves the cursor where it is](#dec-vt220-erase-ech-leaves-cursor-in-place) | A program can blank out a few characters starting at the cursor, for example to clear the old contents of a short field before typing new ones. |
| ✅ pass | [Erasing "zero" characters erases one](#dec-vt220-erase-ech-zero-parameter-erases-one) | When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. |
| ❌ fail | [A loaded Shift-function key sends its text](#dec-vt220-keyboard-decudk-invokes-loaded-string) | The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. |
| ❌ fail | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ⏸️ blocked by another check | [Asking for a compatibility level that does not exist changes nothing](#dec-vt220-level-decscl-ignores-unsupported-level), [In VT100 mode the soft reset is ignored](#dec-vt220-level-decstr-ignored-at-level-one) | Not scored: they rely on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal. |
| ❌ fail | [Eight-bit replies use a one-byte command prefix](#dec-vt220-level-s8c1t-selects-eight-bit-replies) | A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. |
| ⏸️ blocked by another check | [Seven-bit replies use a two-byte command prefix](#dec-vt220-level-s7c1t-selects-seven-bit-replies) | Not scored: it relies on [“Eight-bit replies use a one-byte command prefix”](#dec-vt220-level-s8c1t-selects-eight-bit-replies), which came out fail on this terminal. |
| ❌ fail | [The compatibility command chooses the reply prefix](#dec-vt220-level-decscl-pc-selects-reply-form) | A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. |
| ✅ pass | [Hiding and showing the cursor](#dec-vt220-modes-dectcem-is-a-mode) | Programs that draw animations, progress bars or full-screen pictures often hide the blinking cursor so it does not flicker around the screen, and show it again when they are done. |
| ❌ fail | [Switching between national and international alphabets](#dec-vt220-modes-decnrcm-is-a-mode) | VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. |
| ✅ pass | [Hiding the text cursor](#dec-vt220-rendering-dectcem-hides-cursor) | The cursor is positioned between two square brackets and switched off. |
| ❌ fail | [Drawing a small downloaded hollow box](#dec-vt220-rendering-decdld-loads-custom-glyph) | A program can supply its own tiny letter shapes. |
| ✅ pass | [Asking the terminal for its model number and version](#dec-vt220-reports-da2-reply-shape) | Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. |
| 🚫 unsupported | [Asking whether a printer is attached](#dec-vt220-reports-dsr-printer-status-answered) | A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. |
| 🚫 unsupported | [Asking whether the programmable keys are locked](#dec-vt220-reports-dsr-udk-status-answered) | On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. |
| 🚫 unsupported | [Asking which keyboard language is set](#dec-vt220-reports-dsr-keyboard-language-answered) | DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. |
| ✅ pass | [A soft reset does not move the cursor](#dec-vt220-reset-decstr-keeps-cursor-position) | A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. |
| ✅ pass | [A soft reset undoes a scrolling region and relative addressing](#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. |
| ❌ fail | [A soft reset turns automatic wrapping off](#dec-vt220-reset-decstr-turns-autowrap-off) | With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. |
| ✅ pass | [A soft reset switches typing over back on](#dec-vt220-reset-decstr-resets-insert-mode) | In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. |
| ✅ pass | [A soft reset forgets a saved cursor position](#dec-vt220-reset-decstr-resets-saved-cursor) | A program can save the cursor position and later jump back to it. |
| ✅ pass | [A soft reset brings back ordinary letters](#dec-vt220-reset-decstr-resets-character-sets) | Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on common-term in an isolated X11 window (test demo)](../media/4e/4ec6b6ca03392ae7f3340e49949fd5dfc1ccb083e506ff921d14a96ac6f9d6aa.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T000327Z-cfc4`, primary cold run of a paired acquisition, recorded 2026-12-21T00:03:27Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5358c0eed44d3f0d41787e0cd6bf69cb1dd3f9f303b5631493a0405cd9f8989e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ✅ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on common-term in an isolated X11 window (test demo)](../media/3d/3d007b02b7eeafe74a1496f52d30f76b9490eae98030b52804a3496125ca158a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/ich-inserts-blank-characters#by-count` ✅, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ✅, `ecma-48/edit/ich-inserts-blank-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ✅ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Typing in insert mode on common-term in an isolated X11 window (test demo)](../media/2d/2d1a6936c6254f7dd6f653099bc954edf59721761e97d6c8a5b1ebfd7e76025f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/irm-inserts-written-characters#insert` ✅, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ✅, `ecma-48/edit/irm-inserts-written-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Note from test `ecma-48/edit/irm-inserts-written-characters#insert`: Readback: screen grid
- Note from test `ecma-48/edit/irm-inserts-written-characters#reset-replaces`: Readback: screen grid
- Note from test `ecma-48/edit/irm-inserts-written-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ech-erases-characters-at-cursor"></a>

## ✅ Blanking out a few characters

A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it.

**What you should see:** Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left.

![Blanking out a few characters on common-term in an isolated X11 window (test demo)](../media/3b/3b9c51456b26c2a94b4ef91a444f55e12f6887bb78bf590a6872e0fcf02e1c4b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ech-erases-characters-at-cursor/README.md)

<sub>`ecma-48/erase/ech-erases-characters-at-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ech-erases-characters-at-cursor#by-count` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on common-term in an isolated X11 window (test demo)](../media/62/62af7740e5c4891a82e48b8b4acaa941b790e881b2b3d48e72e1f7668ccbf793.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T144456Z-ac8d`, primary cold run of a paired acquisition, recorded 2026-12-22T14:44:56Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `1b1a8fa734f7e60cca8b989f926d5c4ddd80285e`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment c3efef2907cc7ca9b2046e64faf78bb69982a78275589390966921ba5bd17f39.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on common-term in an isolated X11 window (test demo)](../media/d5/d51087abfe1b71cf1c8c8985ab72b1fb002d0dd5503227ddf37c38cf5ae197c6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T184048Z-df1c`, primary cold run of a paired acquisition, recorded 2026-12-19T18:40:48Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment fa062a074d36698223318170c053327622108ace06cc4fde21be7b0f59874f72.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: Readback: screen grid
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on common-term in an isolated X11 window (test demo)](../media/ed/ed559569a5a24e07523b793a945d8a8286c46a0737ba8be0f21565037be3fca6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T184048Z-df1c`, primary cold run of a paired acquisition, recorded 2026-12-19T18:40:48Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment fa062a074d36698223318170c053327622108ace06cc4fde21be7b0f59874f72.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: Readback: screen grid
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on common-term in an isolated X11 window (test demo)](../media/33/334618f7b05ce3495f84a99aa2ff2639fd6e8bb0547eb67c0d9bb30712edda04.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T000327Z-cfc4`, primary cold run of a paired acquisition, recorded 2026-12-21T00:03:27Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5358c0eed44d3f0d41787e0cd6bf69cb1dd3f9f303b5631493a0405cd9f8989e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on common-term in an isolated X11 window (test demo)](../media/37/372bd5d8d4482b086ed88317587274562d3ed428afcc908934bf380faa8b07dd.png)

Screen measurements for test relative-line <img src="../media/03/03a7a3856c4b4d0d58ad5219654e1aadb45508a2b8c05d6e8181f83a79c6ff2c.png" alt="cursor on a space" width="240"> <img src="../media/3d/3db3e9772cbc5a2b2e8467097f15448f7c9c5f563d4f98ce591b5875d19a46bc.png" alt="cursor on A" width="240"> <img src="../media/51/517bde7153691f810ad523ed03fbdb749e0227efd5a09806c8b1fc5b260032fb.png" alt="cleared screen" width="240"> <img src="../media/e3/e3618f72aef736cd2090d5213d83d4b672b234bb2c3c9ced47019d8c244b47e8.png" alt="before reading the screen" width="240"> <img src="../media/e3/e3618f72aef736cd2090d5213d83d4b672b234bb2c3c9ced47019d8c244b47e8.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/4d/4df9c4f4dab031bed5332edd92bc914149dcc85756b47a77263b0346ba0f705b.png" alt="cursor on a space" width="240"> <img src="../media/49/49f7d9612df067104afa037c044aebaaa898eed742513717e19c1fb5647e1a3c.png" alt="cursor on A" width="240"> <img src="../media/51/517bde7153691f810ad523ed03fbdb749e0227efd5a09806c8b1fc5b260032fb.png" alt="cleared screen" width="240"> <img src="../media/7d/7d069e16cae9fdbdf94fa94c5d3552d7606d1b0f8aab6efbafbdfbbc6129a19b.png" alt="before reading the screen" width="240"> <img src="../media/7d/7d069e16cae9fdbdf94fa94c5d3552d7606d1b0f8aab6efbafbdfbbc6129a19b.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/bc/bcc9a7a20cbda38c40df3b7dfe49ba5f3044106a2e9c758b23512d059059ddfe.png" alt="cursor on a space" width="240"> <img src="../media/03/036e54525cbc850284dc785400bda94a3aef6304df1bb61d0d03ec353b008b03.png" alt="cursor on A" width="240"> <img src="../media/51/517bde7153691f810ad523ed03fbdb749e0227efd5a09806c8b1fc5b260032fb.png" alt="cleared screen" width="240"> <img src="../media/78/782bbcde49019a373cc4ecf824ce651d98585b3c266ea108279fad6d0f7f4b08.png" alt="before reading the screen" width="240"> <img src="../media/78/782bbcde49019a373cc4ecf824ce651d98585b3c266ea108279fad6d0f7f4b08.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T144456Z-ac8d`, primary cold run of a paired acquisition, recorded 2026-12-22T14:44:56Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `1b1a8fa734f7e60cca8b989f926d5c4ddd80285e`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment c3efef2907cc7ca9b2046e64faf78bb69982a78275589390966921ba5bd17f39.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-cursor-position"></a>

## ✅ Saving and restoring the cursor position

A program can ask the terminal to remember where the cursor is, move away to draw something else, such as a clock in a corner, and then ask for the cursor back exactly where it was. Status bars and full-screen programs do this constantly.

**What you should see:** The letter A covers the dot on row 8, column 30, where the cursor was saved before it moved to the bottom-right corner to write "far away". When restoring fails, A appears right after "far away" in the bottom-right corner, or at the top-left corner, and the dot stays visible.

![Saving and restoring the cursor position on common-term in an isolated X11 window (test demo)](../media/9b/9bc8724fbfd84921a3068cac8a901433a4818177b96fe4d2f3595083f014c61e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-cursor-position/README.md)

<sub>`dec-vt100/cursor/decsc-saves-cursor-position` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-cursor-position#restores-position` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#after-writing` ✅, `dec-vt100/cursor/decsc-saves-cursor-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on common-term in an isolated X11 window (test demo)](../media/fa/fa8a31bda65d1c752b6e0fd42108f8a130df57cb558db11101618fe00531b244.png)

Screen measurements for test home-of-region <img src="../media/07/07c3d5e36b8685e3b2c3fbeb1ef13342e9039f654c6840c73874ba770e7b656a.png" alt="cursor on a space" width="240"> <img src="../media/de/de6617970e63b5c3ca8a91b98f248274d97c4ee0fc1322e7754623217cc3c722.png" alt="cursor on A" width="240"> <img src="../media/51/517bde7153691f810ad523ed03fbdb749e0227efd5a09806c8b1fc5b260032fb.png" alt="cleared screen" width="240"> <img src="../media/bc/bcfecf331a43a5194f6583ce553a1d1875aa8941f1d0c50f2d4b34a7b805625b.png" alt="before reading the screen" width="240"> <img src="../media/bc/bcfecf331a43a5194f6583ce553a1d1875aa8941f1d0c50f2d4b34a7b805625b.png" alt="after reading the screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/c6/c6f540027f37066e03ce9e3335ea7c97c9474bb2845f2a6d7e4ba5615bee7907.png" alt="cursor on a space" width="240"> <img src="../media/1e/1e56b50ca24667cc31cc27d626bdedff99ef053c728e70a97c6e99c075b71977.png" alt="cursor on A" width="240"> <img src="../media/51/517bde7153691f810ad523ed03fbdb749e0227efd5a09806c8b1fc5b260032fb.png" alt="cleared screen" width="240"> <img src="../media/e3/e3618f72aef736cd2090d5213d83d4b672b234bb2c3c9ced47019d8c244b47e8.png" alt="before reading the screen" width="240"> <img src="../media/e3/e3618f72aef736cd2090d5213d83d4b672b234bb2c3c9ced47019d8c244b47e8.png" alt="after reading the screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/99/996a200396a51d57ef78b359713e574ce0514b08383dd4a83232828bb8b21525.png" alt="cursor on a space" width="240"> <img src="../media/8e/8ec48156f7e5dc2a6a4a32ac7b523ce7ea594fb708996ade50aca3d6a827d070.png" alt="cursor on A" width="240"> <img src="../media/51/517bde7153691f810ad523ed03fbdb749e0227efd5a09806c8b1fc5b260032fb.png" alt="cleared screen" width="240"> <img src="../media/bc/bcfecf331a43a5194f6583ce553a1d1875aa8941f1d0c50f2d4b34a7b805625b.png" alt="before reading the screen" width="240"> <img src="../media/bc/bcfecf331a43a5194f6583ce553a1d1875aa8941f1d0c50f2d4b34a7b805625b.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/0a/0a78a4245f6a1d25135322333f56aa17619c91bca1826cb2ee8b45c79b3a5960.png" alt="cursor on a space" width="240"> <img src="../media/e9/e9e05693b95c06d5c9066a9d4fa45d1c17b42b3858fc8b07ca457b68a3babe50.png" alt="cursor on A" width="240"> <img src="../media/51/517bde7153691f810ad523ed03fbdb749e0227efd5a09806c8b1fc5b260032fb.png" alt="cleared screen" width="240"> <img src="../media/a2/a2bb41ca88a5e95a3b60df4023987ecc3261c300b0f5fcb9cc61b0725771b3ff.png" alt="before reading the screen" width="240"> <img src="../media/a2/a2bb41ca88a5e95a3b60df4023987ecc3261c300b0f5fcb9cc61b0725771b3ff.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T144456Z-ac8d`, primary cold run of a paired acquisition, recorded 2026-12-22T14:44:56Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `1b1a8fa734f7e60cca8b989f926d5c4ddd80285e`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment c3efef2907cc7ca9b2046e64faf78bb69982a78275589390966921ba5bd17f39.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT220

A VT220 answers a device-identification question with 62, followed by numbers for its optional features. This tells programs which generation of terminal they are using.

**What you should see:** The terminal's answer starts with ESC \[ ? 6 2, like the correct answer above it. Numbers after 62 describe optional features and may differ.

![Identifying as a VT220 on common-term in an isolated X11 window (test demo)](../media/85/8595f6c5d934797ebca6626283d72c0f1f1067ca79fcd304fff36d70b3eaf3fd.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 2 ; … c`; it answered `ESC [ ? 1 ; 2 c`
- Test *demo*: expected an answer like `ESC [ ? 6 2 ; … c`; it answered `ESC [ ? 1 ; 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt220)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt220 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T165413Z-394c`, primary cold run of a paired acquisition, recorded 2026-12-19T16:54:13Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on common-term in an isolated X11 window (test demo)](../media/aa/aace3886dc3abd120e3c9fdb8bcec2e33b8f9cc4e0886d3e9d6d1f5fb1e84db3.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#demo` ✅, `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T000327Z-cfc4`, primary cold run of a paired acquisition, recorded 2026-12-21T00:03:27Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5358c0eed44d3f0d41787e0cd6bf69cb1dd3f9f303b5631493a0405cd9f8989e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-edit-ich-leaves-cursor-in-place"></a>

## ✅ Making room for characters leaves the cursor where it is

A program can open a gap of blank spaces at the cursor, pushing the rest of the line to the right, and then type into the gap. That only works if the cursor stays at the start of the gap, which is what DEC terminals do.

**What you should see:** Row 6 held 0123456789. With the cursor on the 3, a gap of three blanks was opened and then abc was typed. Row 6 must read 012abc3456789: the letters fill the gap exactly. After typing, the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 7", just after the c. A terminal that sends the cursor to the start of the line shows abc at the beginning of row 6, followed by the gap and 3456789, and answers column 4.

![Making room for characters leaves the cursor where it is on common-term in an isolated X11 window (test demo)](../media/66/667cc3588c59b1fc52353745f91546e6c8547ef0231f195b188e1f2f17fbc5e3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/edit/ich-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/edit/ich-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/edit/ich-leaves-cursor-in-place#cursor` ✅, `dec-vt220/edit/ich-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-edit-ich-zero-parameter-inserts-one"></a>

## ✅ Making room for "zero" characters makes room for one

When a program asks the terminal to open a gap of zero characters, DEC terminals treat the zero as one and open a one-character gap. Programs that compute the size of the gap rely on this being consistent.

**What you should see:** Row 6 held 0123456789. With the cursor on the 4, a gap of "0" characters was opened. Row 6 must read 0123 456789: one blank before the 4, and the line one character longer. A terminal that takes zero literally leaves 0123456789 unchanged.

![Making room for "zero" characters makes room for one on common-term in an isolated X11 window (test demo)](../media/5c/5cb6ff8a144f6be19d11ebd2d587245cfa4fc34bd9267b7a896c326e1f0cb95c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/edit/ich-zero-parameter-inserts-one/README.md)

<sub>`dec-vt220/edit/ich-zero-parameter-inserts-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/edit/ich-zero-parameter-inserts-one#zero` ✅, `dec-vt220/edit/ich-zero-parameter-inserts-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Note from test `dec-vt220/edit/ich-zero-parameter-inserts-one#zero`: Readback: screen grid
- Note from test `dec-vt220/edit/ich-zero-parameter-inserts-one#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-decsed-skips-protected-cells"></a>

## ❌ Selective erase of the screen spares protected text

A program can mark text as protected as it writes it, for example the labels of a form, and later ask the terminal to erase everything else on the screen. This lets a form-filling program clear the user's answers in one step while the labels stay on screen.

**What you should see:** The title, the explanation and the form labels "Name:" and "City:" were written as protected text; the answers after them were written unprotected. Then the whole screen was selectively erased. Everything protected is still there and the answers are gone, so the two labels stand alone with nothing after the colons. If the answers "Ada Lovelace" and "London" are still visible, the terminal ignored the selective erase; if the screen is blank, it erased the protected text too.

![Selective erase of the screen spares protected text on common-term in an isolated X11 window (test demo)](../media/14/142742d6d494887e0723da40bbd8e8c21f04614f9d0781e9f5358e38cabc45a0.png)

**What went wrong**

- Test *above*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *all*: expected the cell at row 3, column 5 to hold “E”; the cell at row 3, column 5 held an empty cell; expected the cell at row 3, column 6 to hold “F”; the cell at row 3, column 6 held an empty cell
- Test *below*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *demo*: expected the cell at row 1, column 1 to hold “S”; the cell at row 1, column 1 held an empty cell; expected the cell at row 6, column 1 to hold “N”; the cell at row 6, column 1 held an empty cell; expected the cell at row 6, column 5 to hold “:”; the cell at row 6, column 5 held an empty cell; expected the cell at row 7, column 1 to hold “C”; the cell at row 7, column 1 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/erase/decsed-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsed-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsed-skips-protected-cells#above` ❌, `dec-vt220/erase/decsed-skips-protected-cells#all` ❌, `dec-vt220/erase/decsed-skips-protected-cells#below` ❌, `dec-vt220/erase/decsed-skips-protected-cells#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T133636Z-0d52`, primary cold run of a paired acquisition, recorded 2026-12-22T13:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment ce4e85579036d3c22054d7efe50323573ab7835d083d9e730f15ee9a89df8a5c.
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

![Selective erase of a line spares protected text on common-term in an isolated X11 window (test demo)](../media/8c/8cd12e8cbde34b2b550f16b8b7c041be48223415ec8b7e94b763f489074b04e7.png)

**What went wrong**

- Test *to-end*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *from-start*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *whole-line*: expected the cell at row 3, column 3 to hold “C”; the cell at row 3, column 3 held an empty cell; expected the cell at row 3, column 4 to hold “D”; the cell at row 3, column 4 held an empty cell
- Test *demo*: expected the cell at row 6, column 1 to hold “N”; the cell at row 6, column 1 held an empty cell; expected the cell at row 6, column 5 to hold “:”; the cell at row 6, column 5 held an empty cell; expected the cell at row 6, column 30 to hold “(”; the cell at row 6, column 30 held an empty cell

2 behaviours on this card rely on this one and were not scored: [Saving the cursor also saves whether new text is protected](#dec-vt220-erase-decsc-saves-protection-state), [A soft reset makes new text plain and erasable again](#dec-vt220-reset-decstr-resets-character-attributes).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/erase/decsel-skips-protected-cells/README.md)

<sub>`dec-vt220/erase/decsel-skips-protected-cells` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/decsel-skips-protected-cells#to-end` ❌, `dec-vt220/erase/decsel-skips-protected-cells#from-start` ❌, `dec-vt220/erase/decsel-skips-protected-cells#whole-line` ❌, `dec-vt220/erase/decsel-skips-protected-cells#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T100035Z-19f4`, primary cold run of a paired acquisition, recorded 2026-12-23T10:00:35Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 373cf8514fbd5a0f291a5487d62bd4ecb51f063306d6786ddca85ae23a074fbc.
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

![Ordinary erasing removes protected text too on common-term in an isolated X11 window (test demo)](../media/20/208e20fe6949ed2b3f106aedfa8b86fa59e3a0deea5e2e6d24967ed9b596e237.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/ed-and-el-ignore-protection/README.md)

<sub>`dec-vt220/erase/ed-and-el-ignore-protection` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ed-and-el-ignore-protection#el` ✅, `dec-vt220/erase/ed-and-el-ignore-protection#ed` ✅, `dec-vt220/erase/ed-and-el-ignore-protection#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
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

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.

</details>

<a id="dec-vt220-erase-selective-erase-leaves-cursor-in-place"></a>

## ✅ Selective erasing leaves the cursor where it is

Erasing parts of the screen must not move the cursor: a program that clears the rest of a form field expects to keep typing at the same place afterwards.

**What you should see:** The cursor was put on the dot after "cursor here -&gt;" in row 6, and the rest of the line and then the rest of the screen were selectively erased. A \* was written afterwards and should cover the dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 6, column 40". A terminal whose erase moved the cursor puts the \* somewhere else and answers a different position.

![Selective erasing leaves the cursor where it is on common-term in an isolated X11 window (test demo)](../media/5c/5cb4d7967eb09da77e44a77deaa3a0d6634f93a8e060d892f9bd64ec1dd175ae.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/selective-erase-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/erase/selective-erase-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/selective-erase-leaves-cursor-in-place#decsed` ✅, `dec-vt220/erase/selective-erase-leaves-cursor-in-place#decsel` ✅, `dec-vt220/erase/selective-erase-leaves-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-ech-leaves-cursor-in-place"></a>

## ✅ Erasing a few characters leaves the cursor where it is

A program can blank out a few characters starting at the cursor, for example to clear the old contents of a short field before typing new ones. The cursor must stay at the start of the blanked area, so the new text goes where the old one was.

**What you should see:** Row 6 held 0123456789ABCDEF. The cursor was put on the 4, four characters were erased, and then a \* was written. Row 6 must read 0123\*   89ABCDEF: the \* sits where the 4 was, followed by three blanks. After the \* was written the terminal was asked where the cursor is; the line "Terminal answered:" must match "Correct answer: row 6, column 6", just after the \*. A terminal that moved the cursor past the erased characters shows 0123    \*9ABCDEF and answers column 10.

![Erasing a few characters leaves the cursor where it is on common-term in an isolated X11 window (test demo)](../media/05/05ab809e741899ae5203fef98d803bc07c734de9bf34ca42ce3e1d4dc1e64339.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/ech-leaves-cursor-in-place/README.md)

<sub>`dec-vt220/erase/ech-leaves-cursor-in-place` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ech-leaves-cursor-in-place#demo` ✅, `dec-vt220/erase/ech-leaves-cursor-in-place#cursor` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T000327Z-cfc4`, primary cold run of a paired acquisition, recorded 2026-12-21T00:03:27Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5358c0eed44d3f0d41787e0cd6bf69cb1dd3f9f303b5631493a0405cd9f8989e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-erase-ech-zero-parameter-erases-one"></a>

## ✅ Erasing "zero" characters erases one

When a program asks to erase zero characters, DEC terminals treat the zero as one and erase the character at the cursor. Programs that compute the count and sometimes produce a zero rely on this being consistent.

**What you should see:** Row 6 held 0123456789. The cursor was put on the 4 and an erase of "0" characters was sent. Row 6 must read 0123 56789: exactly one blank where the 4 was. A terminal that takes zero literally leaves 0123456789 unchanged; one that misreads it may erase more.

![Erasing "zero" characters erases one on common-term in an isolated X11 window (test demo)](../media/fb/fb2abacf65cb75fba2919f98309f310f4870789f4fed5d3bfe36a32cfbd7fce5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/erase/ech-zero-parameter-erases-one/README.md)

<sub>`dec-vt220/erase/ech-zero-parameter-erases-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/erase/ech-zero-parameter-erases-one#zero` ✅, `dec-vt220/erase/ech-zero-parameter-erases-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-keyboard-decudk-invokes-loaded-string"></a>

## ❌ A loaded Shift-function key sends its text

The program loads UDK into Shift-F6, presses Shift-F6 and then clears the user-defined keys. Only one unlocked key definition is tested, not the whole programmable keyboard.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![A loaded Shift-function key sends its text on common-term in an isolated X11 window (test demo)](../media/88/886ff65d3b1f78cec51b7cbac13153aa02cfadd4d1e71c2f45f71a7edcdd6b40.png)

**What went wrong**

- Test *scored*: expected the terminal to send `U D K`; it sent `ESC [ 1 7 ; 2 ~`
- Test *demo*: expected the terminal to send `U D K`; it sent `ESC [ 1 7 ; 2 ~`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/keyboard/decudk-invokes-loaded-string/README.md)

<sub>`dec-vt220/keyboard/decudk-invokes-loaded-string` · status verified-provisional · tests `dec-vt220/keyboard/decudk-invokes-loaded-string#scored` ❌, `dec-vt220/keyboard/decudk-invokes-loaded-string#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Exact check for test `dec-vt220/keyboard/decudk-invokes-loaded-string#scored`: expected `(:INPUT (:BYTES 85 68 75))`; input bytes `ESC [ 1 7 ; 2 ~ (fail) [hex: 1B 5B 31 37 3B 32 7E] (gui)`
- Exact check for test `dec-vt220/keyboard/decudk-invokes-loaded-string#demo`: expected `(:INPUT (:BYTES 85 68 75))`; input bytes `ESC [ 1 7 ; 2 ~ (fail) [hex: 1B 5B 31 37 3B 32 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ❌ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on common-term in an isolated X11 window (test demo)](../media/79/792a64c5e01a36d9b1fb6ec026feadc19f3af4046dbc81ac67645c25fd8de479.png)

**What went wrong**

- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 6, column 2
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 6, column 1

2 behaviours on this card rely on this one and were not scored: [Asking for a compatibility level that does not exist changes nothing](#dec-vt220-level-decscl-ignores-unsupported-level), [In VT100 mode the soft reset is ignored](#dec-vt220-level-decstr-ignored-at-level-one).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#demo` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T144456Z-ac8d`, primary cold run of a paired acquisition, recorded 2026-12-22T14:44:56Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `1b1a8fa734f7e60cca8b989f926d5c4ddd80285e`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment c3efef2907cc7ca9b2046e64faf78bb69982a78275589390966921ba5bd17f39.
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

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.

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

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.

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

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.

</details>

<a id="dec-vt220-level-s8c1t-selects-eight-bit-replies"></a>

## ❌ Eight-bit replies use a one-byte command prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![Eight-bit replies use a one-byte command prefix on common-term in an isolated X11 window (test demo)](../media/44/44eb682a965afac94a4b02d4672f24bfca0dd6f928e16dc964f004e6cedb1709.png)

**What went wrong**

- Test *reply-prefix*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *demo*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`

One behaviour on this card relies on this one and was not scored: [Seven-bit replies use a two-byte command prefix](#dec-vt220-level-s7c1t-selects-seven-bit-replies).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/s8c1t-selects-eight-bit-replies/README.md)

<sub>`dec-vt220/level/s8c1t-selects-eight-bit-replies` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/s8c1t-selects-eight-bit-replies#reply-prefix` ❌, `dec-vt220/level/s8c1t-selects-eight-bit-replies#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T163701Z-255f`, primary cold run of a paired acquisition, recorded 2026-12-19T16:37:01Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Note from test `dec-vt220/level/s8c1t-selects-eight-bit-replies#reply-prefix`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/s8c1t-selects-eight-bit-replies#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-pc-selects-reply-form"></a>

## ❌ The compatibility command chooses the reply prefix

A terminal can send the same answer with a two-byte command prefix or a one-byte prefix. Programs that expect one form may not understand the other, so the terminal must honor the selected reply format.

**What you should see:** The heading and explanation remain on screen. The terminal was asked for the cursor position at row 5, column 17; the answer is displayed below. The scored check also verifies its one-byte CSI prefix, which is not itself a visible mark on the screen. The displayed answer normalizes both prefix forms to ESC \[; only the scored raw-byte check distinguishes them.

![The compatibility command chooses the reply prefix on common-term in an isolated X11 window (test demo)](../media/7f/7f44c237115ea03b7390d15448cb77e9ac6e9971106ca3ae8b30abccffc5f6d7.png)

**What went wrong**

- Test *pc-0*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *pc-2*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *pc-omitted*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`
- Test *demo*: expected an answer like `ESC [ 5 ; 1 7 R (8-bit introducer)`; it answered `ESC [ 5 ; 1 7 R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-pc-selects-reply-form/README.md)

<sub>`dec-vt220/level/decscl-pc-selects-reply-form` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-pc-selects-reply-form#pc-1` ✅, `dec-vt220/level/decscl-pc-selects-reply-form#pc-0` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#pc-2` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#pc-omitted` ❌, `dec-vt220/level/decscl-pc-selects-reply-form#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-1`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-0`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-2`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#pc-omitted`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-pc-selects-reply-form#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-modes-dectcem-is-a-mode"></a>

## ✅ Hiding and showing the cursor

Programs that draw animations, progress bars or full-screen pictures often hide the blinking cursor so it does not flicker around the screen, and show it again when they are done. The terminal keeps a single on/off switch for this.

**What you should see:** There should be no cursor block at the end of the arrow on row 6. On a terminal that can report the switch, "Terminal answered:" must say ?25 is reset, matching "Correct answer". A real VT220 cannot send that report, so an unavailable report does not mean hiding failed. The picture shows whether the cursor is hidden; the scored check only reads the switch.

![Hiding and showing the cursor on common-term in an isolated X11 window (test demo)](../media/ed/ed34d5b90893dc5b7649f153dc28c0e54acdb359062bc83b9ba060be39ace017.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/modes/dectcem-is-a-mode/README.md)

<sub>`dec-vt220/modes/dectcem-is-a-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/modes/dectcem-is-a-mode#round-trip` ✅, `dec-vt220/modes/dectcem-is-a-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-modes-decnrcm-is-a-mode"></a>

## ❌ Switching between national and international alphabets

VT220s can work with one of several national 7-bit alphabets, in which a few symbols are replaced by letters such as £, Ä or Ø, or with DEC's 8-bit multinational alphabet that has all of them at once. A single switch selects between the two ways of working.

**What you should see:** The terminal was asked to switch to national alphabets. On a terminal that can report this switch, "Terminal answered:" should say ?42 is set, matching "Correct answer". A real VT220 cannot send this report. No alphabet sample is drawn here, so this picture does not demonstrate that any letters changed.

![Switching between national and international alphabets on common-term in an isolated X11 window (test demo)](../media/15/150ec846d94a846b074e33cdf8715c0300ae6639a2057d1a74c6fce08b7bb3a6.png)

**What went wrong**

- Test *round-trip*: expected the terminal to report mode `?42` as set; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `?42` as set; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/modes/decnrcm-is-a-mode/README.md)

<sub>`dec-vt220/modes/decnrcm-is-a-mode` · status draft · tests `dec-vt220/modes/decnrcm-is-a-mode#round-trip` ❌, `dec-vt220/modes/decnrcm-is-a-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Exact check for test `dec-vt220/modes/decnrcm-is-a-mode#round-trip`: expected `(:MODE (:DEC 42) :SET)`; observed `(:MODE (:DEC 42) :NOT-RECOGNISED 0)`
- Exact check for test `dec-vt220/modes/decnrcm-is-a-mode#demo`: expected `(:MODE (:DEC 42) :SET)`; observed `(:MODE (:DEC 42) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-rendering-dectcem-hides-cursor"></a>

## ✅ Hiding the text cursor

The cursor is positioned between two square brackets and switched off. The letters remain; only the cursor should disappear.

**What you should see:** Row 8 reads Cursor target: \[ \]. The blank inside the brackets has no visible cursor block or underline. A mode report alone cannot prove it vanished.

![Hiding the text cursor on common-term in an isolated X11 window (test demo)](../media/2d/2d1347e883c8b90140fe19aeeb524aeadfea79890a8685442618faa53080fd8d.png)

![Hiding the text cursor on common-term in an isolated X11 window (test scored)](../media/2d/2d1347e883c8b90140fe19aeeb524aeadfea79890a8685442618faa53080fd8d.png)

Screen measurements for test demo <img src="../media/6b/6b3e46c827dd2c92fc6cc8a9fd39cb3b18e0f325ce072fa9a2cdab2384cd1b7b.png" alt="cursor between the brackets before the hide request" width="240">

Screen measurements for test scored <img src="../media/6b/6b3e46c827dd2c92fc6cc8a9fd39cb3b18e0f325ce072fa9a2cdab2384cd1b7b.png" alt="cursor between the brackets before the hide request" width="240">

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. The filled cursor was visible between the brackets before the hide request. Only that cell changed and it became blank.

[Compare with the original](../../library/dec-vt220/rendering/dectcem-hides-cursor/README.md)

<sub>`dec-vt220/rendering/dectcem-hides-cursor` · status draft · tests `dec-vt220/rendering/dectcem-hides-cursor#demo` ✅, `dec-vt220/rendering/dectcem-hides-cursor#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T133636Z-0d52`, primary cold run of a paired acquisition, recorded 2026-12-22T13:36:36Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `4a9bedc04c41a79fded996564542dabf12f1290d`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment ce4e85579036d3c22054d7efe50323573ab7835d083d9e730f15ee9a89df8a5c.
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

![Drawing a small downloaded hollow box on common-term in an isolated X11 window (test scored)](../media/53/5392c404d6498a237a3815ed15834abde04118e304aa237f6e5798e5cc7a4b8e.png)

![Drawing a small downloaded hollow box on common-term in an isolated X11 window (test demo)](../media/53/5392c404d6498a237a3815ed15834abde04118e304aa237f6e5798e5cc7a4b8e.png)

**What went wrong**

- Test *scored*: Four characters appeared after the Custom label. The last three match the ordinary exclamation marks above and below them pixel for pixel. The test requested three hollow boxes.
- Test *demo*: Four characters appeared after the Custom label. The last three match the ordinary exclamation marks above and below them pixel for pixel. The test requested three hollow boxes.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt220/rendering/decdld-loads-custom-glyph/README.md)

<sub>`dec-vt220/rendering/decdld-loads-custom-glyph` · status draft · tests `dec-vt220/rendering/decdld-loads-custom-glyph#scored` ❌, `dec-vt220/rendering/decdld-loads-custom-glyph#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Note from test `dec-vt220/rendering/decdld-loads-custom-glyph#scored`: Four characters appeared after the Custom label. The last three match the ordinary exclamation marks above and below them pixel for pixel. The test requested three hollow boxes.
- Note from test `dec-vt220/rendering/decdld-loads-custom-glyph#demo`: Four characters appeared after the Custom label. The last three match the ordinary exclamation marks above and below them pixel for pixel. The test requested three hollow boxes.
- Picture check for snapshot custom-glyph: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot custom-glyph: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot custom-glyph: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot custom-glyph: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-da2-reply-shape"></a>

## ✅ Asking the terminal for its model number and version

Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. The answer is a short coded reply with a few numbers, which programs use to work around known quirks of particular models.

**What you should see:** The terminal was asked for its model number and version. The line "Terminal answered:" shows its reply character by character: ESC \[ &gt;, at least two numbers separated by ; and a final c, like the example on the line "Correct answer:" (a VT220 sends 1 as its first number and three numbers in all; the version and options vary). "(no answer)", a reply without the &gt;, or one with fewer than two numbers, is a failure.

![Asking the terminal for its model number and version on common-term in an isolated X11 window (test demo)](../media/aa/aa407ee015950df208270baaa38bb1c020c64d21dc7ff688f93acc481a4da9f4.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reports/da2-reply-shape/README.md)

<sub>`dec-vt220/reports/da2-reply-shape` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/reports/da2-reply-shape#no-parameter` ✅, `dec-vt220/reports/da2-reply-shape#zero-parameter` ✅, `dec-vt220/reports/da2-reply-shape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-printer-status-answered"></a>

## 🚫 Asking whether a printer is attached

A VT220 has a socket for a local printer, and a program can ask the terminal whether a printer is attached and ready before sending it anything to print. The terminal answers with one of three coded replies: ready, not ready, or no printer. (Later DEC terminals that can serve two sessions at once have two more: busy, and in use by the other session.)

**What you should see:** The terminal was asked about its printer. The line "Terminal answered:" must show one of the answers listed under it: ESC \[ ? 1 0 n (ready), ESC \[ ? 1 1 n (not ready) or ESC \[ ? 1 3 n (no printer), or the two-session answers ESC \[ ? 1 8 n and ESC \[ ? 1 9 n; a terminal with no printer port at all would normally say ESC \[ ? 1 3 n. "(no answer)" or anything else is a failure.

![Asking whether a printer is attached on common-term in an isolated X11 window (test demo)](../media/b9/b932b92614561596f834d6340b749a646198b928aa9e51d450dfedc5c136ec5f.png)

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-printer-status-answered/README.md)

<sub>`dec-vt220/reports/dsr-printer-status-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-printer-status-answered#answered` 🚫, `dec-vt220/reports/dsr-printer-status-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Note from test `dec-vt220/reports/dsr-printer-status-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-printer-status-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-udk-status-answered"></a>

## 🚫 Asking whether the programmable keys are locked

On a VT220 a program can load its own text into the function keys, unless the user has locked them in the terminal's set-up. A program asks first whether the keys are locked, and the terminal answers with one of two coded replies: unlocked or locked.

**What you should see:** The terminal was asked whether its programmable keys are locked. The line "Terminal answered:" must show ESC \[ ? 2 0 n (unlocked) or ESC \[ ? 2 1 n (locked), as listed under it. "(no answer)" or anything else is a failure.

![Asking whether the programmable keys are locked on common-term in an isolated X11 window (test demo)](../media/b6/b6bc99f3e6bb1a8cf2ebfc7eab3d79f5ec5a5fff89bcacb594cd555200184b8e.png)

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-udk-status-answered/README.md)

<sub>`dec-vt220/reports/dsr-udk-status-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-udk-status-answered#answered` 🚫, `dec-vt220/reports/dsr-udk-status-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Note from test `dec-vt220/reports/dsr-udk-status-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-udk-status-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-dsr-keyboard-language-answered"></a>

## 🚫 Asking which keyboard language is set

DEC keyboards came in many national layouts, and a program can ask the terminal which one it has, for example to know which characters the user can type. The terminal answers with a coded reply that carries a number for the language, such as 1 for North American or 7 for German.

**What you should see:** The terminal was asked for its keyboard language. The line "Terminal answered:" must start with ESC \[ ? 2 7 ; followed by a language number and end in n, like the example under it (1 is North American); later terminals add more numbers before the n. "(no answer)" or a reply that does not start ESC \[ ? 2 7 is a failure.

![Asking which keyboard language is set on common-term in an isolated X11 window (test demo)](../media/d0/d00357370b710158c0b4ca53dd224a2cc7d94e8dc7507cd15f2367c4f0f7349a.png)

**What went wrong**

- Test *answered*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/dsr-keyboard-language-answered/README.md)

<sub>`dec-vt220/reports/dsr-keyboard-language-answered` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reports/dsr-keyboard-language-answered#answered` 🚫, `dec-vt220/reports/dsr-keyboard-language-answered#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Note from test `dec-vt220/reports/dsr-keyboard-language-answered#answered`: no reply before the sentinel
- Note from test `dec-vt220/reports/dsr-keyboard-language-answered#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-keeps-cursor-position"></a>

## ✅ A soft reset does not move the cursor

A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. Unlike a full reset, it must leave the cursor where it was, so a program can tidy up the terminal's settings in the middle of drawing and carry on writing at the same place.

**What you should see:** The cursor was put on the dot after "Soft reset here -&gt;" in row 8, and then the terminal got a soft reset. A \* was written straight after the reset, so it should cover that dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 8, column 41", the place just after the \*. A terminal that sends the cursor home on a soft reset puts the \* in the top-left corner over the first letter of the title, and answers row 1, column 2.

![A soft reset does not move the cursor on common-term in an isolated X11 window (test demo)](../media/73/732580c0868470f9ff1c1d10b11e785349130e37b892665c9818841eeb2142cf.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reset/decstr-keeps-cursor-position/README.md)

<sub>`dec-vt220/reset/decstr-keeps-cursor-position` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-keeps-cursor-position#demo` ✅, `dec-vt220/reset/decstr-keeps-cursor-position#mid-screen` ✅, `dec-vt220/reset/decstr-keeps-cursor-position#bottom-right` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T000327Z-cfc4`, primary cold run of a paired acquisition, recorded 2026-12-21T00:03:27Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5358c0eed44d3f0d41787e0cd6bf69cb1dd3f9f303b5631493a0405cd9f8989e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-origin-mode-and-margins"></a>

## ✅ A soft reset undoes a scrolling region and relative addressing

Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. A soft reset must undo both, so the next program finds the whole screen scrolling and row numbers counted from the top of the screen.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal got a soft reset. The A covers the dot at the start of row 12 (counted from the top of the screen), and the B covers the dot at the start of row 11, because a line feed from row 10 simply moved down. The sentence on row 6 has not moved. If origin mode survived, the A lands on row 10 instead; if the scrolling region survived, the line feed scrolls rows 5 to 10 up, the sentence moves to row 5 and the B ends up on row 10.

![A soft reset undoes a scrolling region and relative addressing on common-term in an isolated X11 window (test demo)](../media/ef/efed3421e51594577208fbbbd7c9d7005071362199d1b8ceb369208393956834.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-origin-mode-and-margins/README.md)

<sub>`dec-vt220/reset/decstr-resets-origin-mode-and-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-resets-origin-mode-and-margins#origin-mode` ✅, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#margins` ✅, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T000327Z-cfc4`, primary cold run of a paired acquisition, recorded 2026-12-21T00:03:27Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5358c0eed44d3f0d41787e0cd6bf69cb1dd3f9f303b5631493a0405cd9f8989e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-turns-autowrap-off"></a>

## ❌ A soft reset turns automatic wrapping off

With automatic wrapping off, text that reaches the right edge of the screen does not continue on the next line: each further character overwrites the last column. DEC's terminals switch wrapping off on a soft reset, so a program that wants wrapping after a soft reset has to turn it back on.

**What you should see:** After the soft reset, the letters ABCDE were written starting in column 77 of row 5. With wrapping off, the row ends in ABCE: D and then E both land in the last column, E on top of D, and the dot at the start of row 6 stays visible. A terminal that leaves wrapping on shows ABCD at the end of row 5 and puts the E over the dot on row 6.

![A soft reset turns automatic wrapping off on common-term in an isolated X11 window (test demo)](../media/f1/f17ff0110660ef6bc4a60cec53070de442ce584d0d1a31cceef9048df8d5c225.png)

**What went wrong**

- Test *last-column-overwrites*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 2
- Test *demo*: expected the terminal to report the cursor at row 5, column 80; it reported row 6, column 2

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-turns-autowrap-off/README.md)

<sub>`dec-vt220/reset/decstr-turns-autowrap-off` · status draft · tests `dec-vt220/reset/decstr-turns-autowrap-off#last-column-overwrites` ❌, `dec-vt220/reset/decstr-turns-autowrap-off#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-insert-mode"></a>

## ✅ A soft reset switches typing over back on

In insert mode, each new character pushes the rest of the line to the right; in the normal replace mode it simply overwrites what is there. A soft reset must put the terminal back into replace mode, or every later program would scramble its lines by pushing old text along.

**What you should see:** Row 7 first held 0123456789. Insert mode was turned on, the terminal got a soft reset, and ABC was written at the start of row 7. Row 7 must read ABC3456789: the letters replaced 0, 1 and 2. If insert mode survived the reset, the row reads ABC0123456789 instead.

![A soft reset switches typing over back on on common-term in an isolated X11 window (test demo)](../media/86/8604a0d5fe6fcdedadfc2d974c03a209c1c16bc1b8607e798c1e0ee3a754b8c8.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-insert-mode/README.md)

<sub>`dec-vt220/reset/decstr-resets-insert-mode` · status draft · tests `dec-vt220/reset/decstr-resets-insert-mode#overwrites` ✅, `dec-vt220/reset/decstr-resets-insert-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-character-attributes"></a>

## ⏸️ A soft reset makes new text plain and erasable again

Text styles such as reverse video, and the "protected" mark that keeps text safe from selective erasing, apply to everything written after they are switched on. A soft reset must switch both off, so text written after it looks plain and can be erased.

**What you should see:** The word BLINKING on row 14 was written before the soft reset and flashes on and off. Row 6, written after the reset, reads "This line must be plain, not in reverse video." in ordinary, steady characters. Row 8 has been selectively erased and is empty. The reset must clear styles for new text, not change the blinking text already drawn.

*No screenshot was captured for this behaviour in this run.*

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Selective erase of a line spares protected text”](#dec-vt220-erase-decsel-skips-protected-cells), which came out unobservable on this terminal when this check ran (its newest result is fail), so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-attributes/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-attributes` · status draft · tests `dec-vt220/reset/decstr-resets-character-attributes#rendition` ✅, `dec-vt220/reset/decstr-resets-character-attributes#protection` ⏸️, `dec-vt220/reset/decstr-resets-character-attributes#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T100035Z-19f4`, primary cold run of a paired acquisition, recorded 2026-12-23T10:00:35Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 373cf8514fbd5a0f291a5487d62bd4ecb51f063306d6786ddca85ae23a074fbc.
- Note from test `dec-vt220/reset/decstr-resets-character-attributes#rendition`: Readback: screen checksum (DECRQCRA) read through Common-Term’s private cell reader; Readback: screen grid attributes; This case checks the letter R and its styles after a soft reset. The separate selective erase check failed.

</details>

<a id="dec-vt220-reset-decstr-resets-saved-cursor"></a>

## ✅ A soft reset forgets a saved cursor position

A program can save the cursor position and later jump back to it. A soft reset must forget the saved position, so a later "jump back" goes to the top-left corner instead of to a place some earlier program chose.

**What you should see:** The cursor position was saved on the dot after "saved here -&gt;" in row 5, the terminal got a soft reset, and then the cursor was told to go back to the saved position. It should go to the top-left corner. The line "Terminal answered:" must match the line above it, "Correct answer: row 1, column 1". A terminal that kept the saved position answers row 5, column 30.

![A soft reset forgets a saved cursor position on common-term in an isolated X11 window (test demo)](../media/ee/ee605d93f890fc70f3cecd5b03f03bb31a3acf7027158dbb7358ebab59e0b1f0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-saved-cursor/README.md)

<sub>`dec-vt220/reset/decstr-resets-saved-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-resets-saved-cursor#restore-goes-home` ✅, `dec-vt220/reset/decstr-resets-saved-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T164514Z-2d73`, primary cold run of a paired acquisition, recorded 2026-12-19T16:45:14Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment 5ae8d9688b4a16f69490e955a172a6922e9a0a27be6caa84cc06a04b3d89b56d.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-character-sets"></a>

## ✅ A soft reset brings back ordinary letters

Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. A soft reset must switch back to the ordinary alphabet, or a program that crashed while drawing boxes would leave every later letter turned into lines.

**What you should see:** Row 2 contains a small box top: the letters lqqk as they look while the line-drawing alphabet is on, before any reset. Rows 4 and 5 must both show the plain letters lqqk. Row 4 was typed after a soft reset that followed redefining the normal alphabet; row 5 after another soft reset that followed switching to a second alphabet. A terminal that keeps the line-drawing alphabet draws box pieces on row 4 or row 5 instead.

![A soft reset brings back ordinary letters on common-term in an isolated X11 window (test demo)](../media/1a/1af94888c69d171ab50c26684d5a83a13a6594cb6774973b9861784cf95e2206.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-sets` · status draft · tests `dec-vt220/reset/decstr-resets-character-sets#g0-designation` ✅, `dec-vt220/reset/decstr-resets-character-sets#locking-shift` ✅, `dec-vt220/reset/decstr-resets-character-sets#designation-and-shift` ✅, `dec-vt220/reset/decstr-resets-character-sets#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T184048Z-df1c`, primary cold run of a paired acquisition, recorded 2026-12-19T18:40:48Z.
- Terminal `common-term 0-unstable-2026-11-24-8bfc651` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: COMMON-TERM; 8 × 16 pixel bitmap cells; renderer X11 CPU PutImage; grid 24 × 80; crop 0 0 640 384; environment fa062a074d36698223318170c053327622108ace06cc4fde21be7b0f59874f72.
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

The first row scores the behaviours measured in this cross-check. The (own) rows retain the counts but show no score or coverage percentage because the terminal declares no claim here.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 1; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt220 | 66.7% (26/39) | 88.6% (39/44) | 44 | 26 | 10 | 0 | 3 | 5 | 0 | 0 |
| dec-vt220 (own) | — | — | 32 | 14 | 10 | 0 | 3 | 5 | 0 | 0 |
| dec-vt100 (own) | — | — | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — | — | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-35 (own) | — | — | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 90.9% (10/11) | 100% (11/11) | 11 | 10 | 1 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | 57.1% (16/28) | 84.8% (28/33) | 33 | 16 | 9 | 0 | 3 | 5 | 0 | 0 |
| cumulative L1–L2 | 66.7% (26/39) | 88.6% (39/44) | 44 | 26 | 10 | 0 | 3 | 5 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt220 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt220 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — | — | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L2 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T100035Z-19f4`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:common-term`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, an observer in the packaged common-term copies 24 rows from its running window after a cursor query. Each copy answers a fresh request in a private directory. Before each test ttest checks a marker, the right edge and the cleared screen. This reader cannot verify cell attributes.
- Run `2026-12-22T144456Z-ac8d`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-22T133636Z-0d52`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:common-term`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, an observer in the packaged common-term copies 24 rows from its running window after a cursor query. Each copy answers a fresh request in a private directory. Before each test ttest checks a marker, the right edge and the cleared screen. This reader cannot verify cell attributes.
- Run `2026-12-21T000327Z-cfc4`: primary cold run of a paired acquisition · no level limit · 6 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-19T184048Z-df1c`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- terminal's own plain text copy: `:common-term`
- line-drawing characters: `"┘┐┌└┼─├┤┴┬│£"`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, an observer in the packaged common-term copies 24 rows from its running window after a cursor query. Each copy answers a fresh request in a private directory. Before each test ttest checks a marker, the right edge and the cleared screen. This reader cannot verify cell attributes.
- The reader accepts printable ASCII. For character set tests that allow a grid check, it can also read eleven line-drawing characters and the pound sign after verifying their values and widths with literal UTF-8.
- Run `2026-12-19T165413Z-394c`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-19T164514Z-2d73`: primary cold run of a paired acquisition · no level limit · 16 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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
- Run `2026-12-19T163701Z-255f`: primary cold run of a paired acquisition · no level limit · 14 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `nerimux lispterm/nerimux-0.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level inferred from DA1 (not a declared claim): Level 1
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

</details>
