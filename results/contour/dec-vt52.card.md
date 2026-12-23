# How Contour in an isolated X11 window did against DEC VT52 DECscope

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 10 behaviours: 1 pass, 9 fail.

<sub>Verification of the rules themselves: 8 awaiting re-verification; 2 draft.</sub>

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `dec-vt52`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers all 10 behaviours in [DEC VT52 DECscope](../../library/README.md#dec-vt52).

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ❌ fail | [VT52 arrow commands move one step and stop at the edge](#dec-vt52-cursor-cursor-moves-stop-at-edges) | The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. |
| ❌ fail | [The VT52 home command](#dec-vt52-cursor-esc-h-homes-cursor) | The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. |
| ❌ fail | [The VT52 jump to a row and column](#dec-vt52-cursor-esc-y-addresses-line-and-column) | The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. |
| ❌ fail | [A VT52 jump past the edge keeps that coordinate](#dec-vt52-cursor-esc-y-ignores-out-of-range-values) | If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. |
| ❌ fail | [The VT52 reverse line feed moves up a row](#dec-vt52-cursor-esc-i-moves-cursor-up) | The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping. |
| ❌ fail | [The VT52 erase to the end of the screen](#dec-vt52-erase-esc-j-erases-to-end-of-screen) | The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. |
| ❌ fail | [The VT52 erase to the end of the line](#dec-vt52-erase-esc-k-erases-to-end-of-line) | The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. |
| ❌ fail | [Leaving VT52 mode](#dec-vt52-modes-esc-less-than-returns-to-ansi-mode) | A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. |
| ✅ pass | [Identifying VT52 compatibility mode](#dec-vt52-reports-esc-z-identifies-as-vt52) | A program can ask whether a terminal is using the older VT52 commands. |
| ❌ fail | [The VT52 reverse line feed scrolls back at the top](#dec-vt52-scroll-esc-i-at-top-scrolls-down) | On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. |

<a id="dec-vt52-cursor-cursor-moves-stop-at-edges"></a>

## ❌ VT52 arrow commands move one step and stop at the edge

The VT52 moves the cursor one step at a time with four short commands, one per direction, the same codes its arrow keys send. At the edge of the screen the cursor simply stays put, so a program can push it against an edge without wrapping or scrolling.

**What you should see:** A plus sign marks the middle of a small cross; the letters U, D, R and L cover the dots directly above, below, right and left of it, each written after one VT52 move from the plus sign. The letter E covers the dot in the top-right corner of the screen: it was moved up and right three times each from row 2, column 78, more than there was room for. When the moves do nothing, the letters pile up on the plus sign; when they do not stop at the edge, E is missing from its corner.

![VT52 arrow commands move one step and stop at the edge on Contour in an isolated X11 window (test demo)](../media/31/31e276617c7c06f25397c89f2b36508edb8b46377cb7bcdc8b8260c2a9fe2a84.png)

**What went wrong**

- Test *demo*: expected the cell at row 9, column 40 to hold “U”; the cell at row 9, column 40 held an empty cell; expected the cell at row 11, column 40 to hold “D”; the cell at row 11, column 40 held an empty cell; expected the cell at row 10, column 41 to hold “R”; the cell at row 10, column 41 held an empty cell; expected the cell at row 10, column 39 to hold “L”; the cell at row 10, column 39 held an empty cell; expected the cell at row 1, column 80 to hold “E”; the cell at row 1, column 80 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/cursor-moves-stop-at-edges/README.md)

<sub>`dec-vt52/cursor/cursor-moves-stop-at-edges` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/cursor-moves-stop-at-edges#up` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#down` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#right` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#left` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#top-left-edge` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#bottom-right-edge` ✅, `dec-vt52/cursor/cursor-moves-stop-at-edges#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T194353Z-9cdb`, single cold capture, recorded 2026-12-19T19:43:53Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment f064f5ec66057c9cff6cfbb7d8eee164c4e96a67868cc8f5a19686db49150811.
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#up`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#down`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#right`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#left`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#top-left-edge`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#bottom-right-edge`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/cursor-moves-stop-at-edges#demo`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-h-homes-cursor"></a>

## ❌ The VT52 home command

The VT52 has a one-step command that sends the cursor to the top-left corner of the screen. Programs written for it use it before redrawing the screen.

**What you should see:** The letter H covers the dot in the top-left corner: it was written after the VT52 home command, sent with the cursor near the bottom of the screen. When the command is ignored, H appears near the bottom instead and the dot stays visible.

![The VT52 home command on Contour in an isolated X11 window (test demo)](../media/c4/c492de74ce53eb35b08df53be98ee03aab24dcd7c54a41d4e1ead60cedfb3f00.png)

**What went wrong**

- Test *demo*: expected the cell at row 1, column 1 to hold “H”; the cell at row 1, column 1 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-h-homes-cursor/README.md)

<sub>`dec-vt52/cursor/esc-h-homes-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-h-homes-cursor#from-middle` ✅, `dec-vt52/cursor/esc-h-homes-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T194353Z-9cdb`, single cold capture, recorded 2026-12-19T19:43:53Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment f064f5ec66057c9cff6cfbb7d8eee164c4e96a67868cc8f5a19686db49150811.
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#from-middle`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-h-homes-cursor#demo`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-addresses-line-and-column"></a>

## ❌ The VT52 jump to a row and column

The VT52 moves the cursor to a given row and column with ESC Y followed by two characters standing for the numbers: the character's code minus 31, so a space means 1, an exclamation mark 2, and so on. Every full-screen VT52 program relies on it.

**What you should see:** The letters A, B and C cover the dots at row 5, column 20; row 12, column 40; and row 18, column 70. Each was written after a VT52 jump to that position. When the jump is ignored, the letters appear one after another wherever the cursor was, and stray punctuation characters may appear too.

![The VT52 jump to a row and column on Contour in an isolated X11 window (test demo)](../media/2b/2b87f355294fc51e29b36d9f4897871be659d99f9a32ac1440f21e36fdfb6c56.png)

**What went wrong**

- Test *demo*: expected the cell at row 5, column 20 to hold “A”; the cell at row 5, column 20 held an empty cell; expected the cell at row 12, column 40 to hold “B”; the cell at row 12, column 40 held an empty cell; expected the cell at row 18, column 70 to hold “C”; the cell at row 18, column 70 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-y-addresses-line-and-column/README.md)

<sub>`dec-vt52/cursor/esc-y-addresses-line-and-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-y-addresses-line-and-column#middle` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right` ✅, `dec-vt52/cursor/esc-y-addresses-line-and-column#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T205846Z-378a`, primary cold run of a paired acquisition, recorded 2026-12-22T20:58:46Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e2ce06b9c2c6d88c963434bd0493147ae2e82ec4`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#middle`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#home-with-spaces`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#bottom-right`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-y-addresses-line-and-column#demo`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-y-ignores-out-of-range-values"></a>

## ❌ A VT52 jump past the edge keeps that coordinate

If a VT52 program asks for a row or column that does not exist, the terminal ignores just that number: a row past the bottom leaves the cursor on its current row but still changes its column, and the other way round. This differs from the ANSI cursor jump, which stops at the edge.

**What you should see:** The letter A covers the dot on row 6, column 30: the cursor was on row 6 when a VT52 jump asked for row 25 (one past the bottom) and column 30, so only the column changed. The letter B covers the dot on row 9, column 31: a jump asked for row 9 and column 81 (one past the right edge), so only the row changed. When the terminal stops at the edge instead, A lands on the bottom row and B in the last column.

![A VT52 jump past the edge keeps that coordinate on Contour in an isolated X11 window (test demo)](../media/31/31e276617c7c06f25397c89f2b36508edb8b46377cb7bcdc8b8260c2a9fe2a84.png)

**What went wrong**

- Test *column-out-of-range*: expected the terminal to report the cursor at row 9, column 10; it reported row 9, column 80
- Test *demo*: expected the terminal to report the cursor at row 6, column 30; it reported row 24, column 30
- Test *line-out-of-range*: expected the terminal to report the cursor at row 6, column 30; it reported row 24, column 30

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-y-ignores-out-of-range-values/README.md)

<sub>`dec-vt52/cursor/esc-y-ignores-out-of-range-values` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-y-ignores-out-of-range-values#column-out-of-range` ❌, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo` ❌, `dec-vt52/cursor/esc-y-ignores-out-of-range-values#line-out-of-range` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T205846Z-378a`, primary cold run of a paired acquisition, recorded 2026-12-22T20:58:46Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e2ce06b9c2c6d88c963434bd0493147ae2e82ec4`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#column-out-of-range`: reprobed after DECSCL: level 5; Three in-range VT52 jumps reached the requested coordinates in this window. The separate VT52 positioning group failed.
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#demo`: reprobed after DECSCL: level 5; Three in-range VT52 jumps reached the requested coordinates in this window. The separate VT52 positioning group failed.
- Note from test `dec-vt52/cursor/esc-y-ignores-out-of-range-values#line-out-of-range`: reprobed after DECSCL: level 5; Three in-range VT52 jumps reached the requested coordinates in this window. The separate VT52 positioning group failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-cursor-esc-i-moves-cursor-up"></a>

## ❌ The VT52 reverse line feed moves up a row

The VT52's reverse line feed moves the cursor up one row, keeping its column; it differs from the plain "cursor up" command only at the top of the screen, where it scrolls instead of stopping.

**What you should see:** The letter A covers the dot on row 9, column 20: it was written after one VT52 reverse line feed from row 10. When the command is ignored, A sits on row 10 under the dot.

![The VT52 reverse line feed moves up a row on Contour in an isolated X11 window (test demo)](../media/31/31e276617c7c06f25397c89f2b36508edb8b46377cb7bcdc8b8260c2a9fe2a84.png)

**What went wrong**

- Test *demo*: expected the cell at row 9, column 20 to hold “A”; the cell at row 9, column 20 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/cursor/esc-i-moves-cursor-up/README.md)

<sub>`dec-vt52/cursor/esc-i-moves-cursor-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/cursor/esc-i-moves-cursor-up#one-line` ✅, `dec-vt52/cursor/esc-i-moves-cursor-up#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T194353Z-9cdb`, single cold capture, recorded 2026-12-19T19:43:53Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment f064f5ec66057c9cff6cfbb7d8eee164c4e96a67868cc8f5a19686db49150811.
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#one-line`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/cursor/esc-i-moves-cursor-up#demo`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-j-erases-to-end-of-screen"></a>

## ❌ The VT52 erase to the end of the screen

The VT52 clears the rest of the screen from the cursor onwards with one command, leaving everything before the cursor in place, and leaves the cursor where it was. Programs use it to clear the area below a menu before redrawing it.

**What you should see:** Rows 1 to 8 still hold their text, row 9 holds x's up to column 39 followed by an A at column 40, and everything below row 9 is empty: the screen was full of x's and was erased from row 9, column 40 with the VT52 command, then A was written. When the command erases nothing, x's remain below row 9; when it moves the cursor, A is elsewhere.

![The VT52 erase to the end of the screen on Contour in an isolated X11 window (test demo)](../media/16/16eca35e40c0d433a60da6cabe185cd69afb029629ca38ddd087d66e7b7ef7a9.png)

**What went wrong**

- Test *erases*: expected row 4 to read “keep”; row 4 was blank; expected row 5 to read “abcdefghi”; row 5 was blank
- Test *demo*: expected the cell at row 9, column 39 to hold “x”; the cell at row 9, column 39 held an empty cell; expected the cell at row 9, column 40 to hold “A”; the cell at row 9, column 40 held an empty cell; expected the cell at row 8, column 1 to hold “x”; the cell at row 8, column 1 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/erase/esc-j-erases-to-end-of-screen/README.md)

<sub>`dec-vt52/erase/esc-j-erases-to-end-of-screen` · status draft · tests `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays` ✅, `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases` ❌, `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T194353Z-9cdb`, single cold capture, recorded 2026-12-19T19:43:53Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment f064f5ec66057c9cff6cfbb7d8eee164c4e96a67868cc8f5a19686db49150811.
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#cursor-stays`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#erases`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Note from test `dec-vt52/erase/esc-j-erases-to-end-of-screen#demo`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-erase-esc-k-erases-to-end-of-line"></a>

## ❌ The VT52 erase to the end of the line

The VT52 clears the rest of the current line with one command and leaves the cursor in place, ready to write a new ending. Programs use it to replace a message that may be longer than the new one.

**What you should see:** Row 6 holds x's up to column 39 followed by A at column 40 and then nothing; rows 5 and 7 are still full of x's. Row 6 was erased from column 40 with the VT52 command and A was written straight after. When nothing is erased, x's follow the A; when other rows are erased too, rows 5 or 7 are empty.

![The VT52 erase to the end of the line on Contour in an isolated X11 window (test demo)](../media/0c/0c080d286dbd047a5e5d170723cc4a65ac5afc9cbe8d86ac4cdd75ef739059e0.png)

**What went wrong**

- Test *erases*: expected row 5 to read “abcdefghi”; row 5 was blank; expected row 6 to read “keep”; row 6 was blank
- Test *demo*: expected the cell at row 6, column 39 to hold “x”; the cell at row 6, column 39 held an empty cell; expected the cell at row 6, column 40 to hold “A”; the cell at row 6, column 40 held an empty cell; expected the cell at row 5, column 79 to hold “x”; the cell at row 5, column 79 held an empty cell; expected the cell at row 7, column 79 to hold “x”; the cell at row 7, column 79 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/erase/esc-k-erases-to-end-of-line/README.md)

<sub>`dec-vt52/erase/esc-k-erases-to-end-of-line` · status draft · tests `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays` ✅, `dec-vt52/erase/esc-k-erases-to-end-of-line#erases` ❌, `dec-vt52/erase/esc-k-erases-to-end-of-line#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T194353Z-9cdb`, single cold capture, recorded 2026-12-19T19:43:53Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment f064f5ec66057c9cff6cfbb7d8eee164c4e96a67868cc8f5a19686db49150811.
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#cursor-stays`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#erases`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Note from test `dec-vt52/erase/esc-k-erases-to-end-of-line#demo`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-modes-esc-less-than-returns-to-ansi-mode"></a>

## ❌ Leaving VT52 mode

A terminal in VT52 mode returns to its normal command set when it receives a short "enter ANSI mode" command. Without it, a program that switched to VT52 commands could never get the normal commands back.

**What you should see:** The letter A covers the dot on row 6, column 11. The terminal was switched to VT52 commands, the cursor placed on row 6, column 10 with a VT52 jump, the terminal switched back with the VT52 "enter ANSI mode" command, and the cursor moved right one column with the normal command before A was written. When the switch back fails, the normal command shows up as stray characters and A is elsewhere.

![Leaving VT52 mode on Contour in an isolated X11 window (test demo)](../media/0c/0c080d286dbd047a5e5d170723cc4a65ac5afc9cbe8d86ac4cdd75ef739059e0.png)

**What went wrong**

- Test *demo*: expected the cell at row 6, column 11 to hold “A”; the cell at row 6, column 11 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/modes/esc-less-than-returns-to-ansi-mode/README.md)

<sub>`dec-vt52/modes/esc-less-than-returns-to-ansi-mode` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#ansi-cuf-works` ✅, `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T205846Z-378a`, primary cold run of a paired acquisition, recorded 2026-12-22T20:58:46Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `e2ce06b9c2c6d88c963434bd0493147ae2e82ec4`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#ansi-cuf-works`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5; Three in-range VT52 jumps reached the requested coordinates in this window. The separate VT52 positioning group failed.
- Note from test `dec-vt52/modes/esc-less-than-returns-to-ansi-mode#demo`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5; Three in-range VT52 jumps reached the requested coordinates in this window. The separate VT52 positioning group failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-reports-esc-z-identifies-as-vt52"></a>

## ✅ Identifying VT52 compatibility mode

A program can ask whether a terminal is using the older VT52 commands. A VT100 in that compatibility mode answers with a fixed three-character code. A physical VT52 has a different identifier.

**What you should see:** The terminal was switched to VT52 commands and asked to identify itself. The line "Terminal answered:" shows ESC / Z, matching the correct compatibility-mode answer printed above it. "(no answer)" or a different code does not match the VT100's VT52-mode reply.

![Identifying VT52 compatibility mode on Contour in an isolated X11 window (test demo)](../media/53/5394ce606ab0cb2cbfe61eda77f593865a6e0308e127edc04ab875c84e7b9332.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt52/reports/esc-z-identifies-as-vt52/README.md)

<sub>`dec-vt52/reports/esc-z-identifies-as-vt52` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/reports/esc-z-identifies-as-vt52#answered` ✅, `dec-vt52/reports/esc-z-identifies-as-vt52#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T194353Z-9cdb`, single cold capture, recorded 2026-12-19T19:43:53Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment f064f5ec66057c9cff6cfbb7d8eee164c4e96a67868cc8f5a19686db49150811.
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#answered`: reprobed after DECSCL: level 5
- Note from test `dec-vt52/reports/esc-z-identifies-as-vt52#demo`: reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt52-scroll-esc-i-at-top-scrolls-down"></a>

## ❌ The VT52 reverse line feed scrolls back at the top

On the top row, the VT52's reverse line feed pushes the whole screen down one row and opens an empty row at the top, keeping the cursor there. Programs use it to scroll back through text.

**What you should see:** The top row is empty except for an S written there after the scroll, and the line "was on row 1" now sits on row 2, "was on row 2" on row 3. When the command does not scroll, the title and those lines stay where they were and S overwrites the title's first letter.

![The VT52 reverse line feed scrolls back at the top on Contour in an isolated X11 window (test demo)](../media/0c/0c080d286dbd047a5e5d170723cc4a65ac5afc9cbe8d86ac4cdd75ef739059e0.png)

**What went wrong**

- Test *scrolls*: expected row 2 to read “top”; row 2 was blank; expected row 3 to read “next”; row 3 was blank
- Test *demo*: expected row 1 to read “S”; row 1 was blank; expected the cell at row 2, column 12 to hold “1”; the cell at row 2, column 12 held an empty cell; expected the cell at row 3, column 12 to hold “2”; the cell at row 3, column 12 held an empty cell

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt52/scroll/esc-i-at-top-scrolls-down/README.md)

<sub>`dec-vt52/scroll/esc-i-at-top-scrolls-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls` ❌, `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T194353Z-9cdb`, single cold capture, recorded 2026-12-19T19:43:53Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment f064f5ec66057c9cff6cfbb7d8eee164c4e96a67868cc8f5a19686db49150811.
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#scrolls`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Note from test `dec-vt52/scroll/esc-i-at-top-scrolls-down#demo`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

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
| dec-vt52 | 10% (1/10) | 100% (10/10) | 10 | 1 | 9 | 0 | 0 | 0 | 0 | 0 |
| dec-vt52 (own) | 10% (1/10) | 100% (10/10) | 10 | 1 | 9 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt52 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt52 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T205846Z-378a`: primary cold run of a paired acquisition · no level limit · 3 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-19T194353Z-9cdb`: single cold capture · no level limit · 7 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
