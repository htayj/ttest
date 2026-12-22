# How Genuine VT100 firmware (emulated) did against ECMA-48 Control Functions for Coded Character Sets (5th edition)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 51 behaviours: 28 pass, 22 fail, 1 unobservable. Of the unobservable ones: 1 blocked by another check.

<sub>Verification of the rules themselves: 21 verified; 30 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `ecma-48`</sub>

Scope: declared claim.

This card covers all 51 behaviours in [ECMA-48 Control Functions for Coded Character Sets (5th edition)](../../library/README.md#ecma-48).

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
| ❌ fail | [Jumping the cursor to a column on the same row](#ecma-48-cursor-cha-moves-cursor-to-column) | A program can move the cursor to a given column while it stays on the same row. |
| ❌ fail | [Jumping the cursor to a column on the same row (second form)](#ecma-48-cursor-hpa-moves-cursor-to-column) | The standard has a second code that also moves the cursor to a given column on the same row. |
| ❌ fail | [Jumping the cursor to a row in the same column](#ecma-48-cursor-vpa-moves-cursor-to-line) | A program can move the cursor to a given row while it stays in the same column. |
| ❌ fail | [Moving the cursor to the start of a later row](#ecma-48-cursor-cnl-moves-to-start-of-later-line) | A program can move the cursor down a given number of rows and back to the left edge in one step. |
| ❌ fail | [Moving the cursor to the start of an earlier row](#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | A program can move the cursor up a given number of rows and back to the left edge in one step. |
| ❌ fail | [Moving the cursor right (second form)](#ecma-48-cursor-hpr-moves-cursor-right) | The standard has a second code for moving the cursor a given number of columns to the right on the same row. |
| ❌ fail | [Moving the cursor down (second form)](#ecma-48-cursor-vpr-moves-cursor-down) | The standard has a second code for moving the cursor down a given number of rows in the same column. |
| ❌ fail | [Jumping forward several tab stops at once](#ecma-48-cursor-cht-moves-to-later-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter. |
| ❌ fail | [Jumping back to an earlier tab stop](#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter. |
| ❌ fail | [Opening a gap in a row](#ecma-48-edit-ich-inserts-blank-characters) | A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. |
| ❌ fail | [Deleting characters from a row](#ecma-48-edit-dch-deletes-characters) | A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. |
| ❌ fail | [Inserting blank rows](#ecma-48-edit-il-inserts-blank-lines) | A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. |
| ❌ fail | [Deleting rows](#ecma-48-edit-dl-deletes-lines) | A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. |
| ❌ fail | [Typing in insert mode](#ecma-48-edit-irm-inserts-written-characters) | A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. |
| ✅ pass | [Erasing from the cursor to the end of the screen](#ecma-48-erase-ed-zero-erases-to-end-of-screen) | A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. |
| ✅ pass | [Erasing from the top of the screen to the cursor](#ecma-48-erase-ed-one-erases-from-start-of-screen) | A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. |
| ✅ pass | [Clearing the whole screen](#ecma-48-erase-ed-two-erases-whole-screen) | A program can wipe the entire screen in one step. |
| ✅ pass | [Erasing from the cursor to the end of the row](#ecma-48-erase-el-zero-erases-to-end-of-line) | A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. |
| ✅ pass | [Erasing from the start of the row to the cursor](#ecma-48-erase-el-one-erases-from-start-of-line) | A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. |
| ✅ pass | [Erasing the whole row](#ecma-48-erase-el-two-erases-whole-line) | A program can wipe the entire row the cursor is on without touching any other row. |
| ❌ fail | [Blanking out a few characters](#ecma-48-erase-ech-erases-characters-at-cursor) | A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Asking the terminal what kind of device it is](#ecma-48-reports-da-request-answered) | A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. |
| ✅ pass | [Asking the terminal whether it is working](#ecma-48-reports-dsr-five-answered-with-status) | A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". |
| ❌ fail | [Scrolling the screen content up](#ecma-48-scroll-su-moves-content-up) | A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. |
| ⏸️ blocked by another check | [Scrolling the content leaves the cursor where it was](#ecma-48-scroll-su-sd-leave-cursor-in-place) | Not scored: it relies on [“Scrolling the screen content up”](#ecma-48-scroll-su-moves-content-up), which came out fail on this terminal. |
| ❌ fail | [Scrolling the screen content down](#ecma-48-scroll-sd-moves-content-down) | A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. |
| ✅ pass | [Going to the start of the next row in one step](#ecma-48-scroll-nel-moves-to-start-of-next-line) | A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. |
| ✅ pass | [Stepping the cursor up one row](#ecma-48-scroll-ri-moves-cursor-up-one-line) | A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. |
| ❌ fail | [Bold text](#ecma-48-sgr-sgr-one-selects-bold) | A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. |
| ❌ fail | [Underlined text](#ecma-48-sgr-sgr-four-selects-underline) | A program can switch on underlining for whatever it writes next, until it switches it off again. |
| ❌ fail | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again. |
| ✅ pass | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back. |
| ❌ fail | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. |
| ❌ fail | [Switching one text style off](#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | A program can switch off just one style, such as underline, while keeping the others, such as bold. |
| ✅ pass | [Setting a tab stop](#ecma-48-tabs-hts-sets-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. |
| ✅ pass | [Removing one tab stop](#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. |
| ✅ pass | [Removing one tab stop with the short form](#ecma-48-tabs-tbc-no-parameter-means-zero) | When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. |
| ✅ pass | [Removing all tab stops](#ecma-48-tabs-tbc-three-clears-all-stops) | A program can remove every tab stop at once, so it can then set exactly the stops it wants. |

<a id="ecma-48-controls-bs-moves-back-one-position"></a>

## ✅ Moving back one character

In this left-to-right example, a backspace moves the cursor left without printing a character. A program can then replace the character it has just written.

**What you should see:** A covers the dot at row 8, column 19. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 19. If the move fails, the dot remains and A lands elsewhere.

*No screenshot was captured for this behaviour in this run.*

![Moving back one character on Genuine VT100 firmware (emulated) (test demo)](../media/1a/1a06b5bf0cee9e040d26b43f531570d5ecda31f1ca153fb217b94f0d21eb2532.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/bs-moves-back-one-position/README.md)

<sub>`ecma-48/controls/bs-moves-back-one-position` · status verified · tests `ecma-48/controls/bs-moves-back-one-position#interior` ✅, `ecma-48/controls/bs-moves-back-one-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110510Z-e6c0`, single session with resets between cases, recorded 2026-12-19T11:05:10Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 1f6e584065e090db5656df6472181a926b58822c979148bbcfbbe5e489397581.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-cr-moves-to-line-home"></a>

## ✅ Returning to the start of a line

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**What you should see:** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

*No screenshot was captured for this behaviour in this run.*

![Returning to the start of a line on Genuine VT100 firmware (emulated) (test demo)](../media/79/79ff7bf5df209e3ef1d86acfffe6528d6131fd48cb7e0cd7112c4dc69f2948ca.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/cr-moves-to-line-home/README.md)

<sub>`ecma-48/controls/cr-moves-to-line-home` · status verified · tests `ecma-48/controls/cr-moves-to-line-home#interior` ✅, `ecma-48/controls/cr-moves-to-line-home#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T100805Z-9678`, single session with resets between cases, recorded 2026-12-19T10:08:05Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment aa2ea945fa8b983f47516b4cacdef597996fea86924e010fb674062420286cb7.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-lf-moves-to-following-line"></a>

## ✅ Moving down without returning left

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**What you should see:** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

*No screenshot was captured for this behaviour in this run.*

![Moving down without returning left on Genuine VT100 firmware (emulated) (test demo)](../media/0c/0c36672f3c499ad4114a89d69244fb80bb6274a5059b85a0aa4b9d5295d17714.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/lf-moves-to-following-line/README.md)

<sub>`ecma-48/controls/lf-moves-to-following-line` · status verified · tests `ecma-48/controls/lf-moves-to-following-line#interior` ✅, `ecma-48/controls/lf-moves-to-following-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T100805Z-9678`, single session with resets between cases, recorded 2026-12-19T10:08:05Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment aa2ea945fa8b983f47516b4cacdef597996fea86924e010fb674062420286cb7.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-vt-preserves-character-position"></a>

## ✅ Keeping the column during a vertical tab

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

*No screenshot was captured for this behaviour in this run.*

![Keeping the column during a vertical tab on Genuine VT100 firmware (emulated) (test demo)](../media/20/20ea930317dd92b28419e2bfa3bbec0ab12329cdef13046aff86c20168431ea0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/vt-preserves-character-position/README.md)

<sub>`ecma-48/controls/vt-preserves-character-position` · status verified · tests `ecma-48/controls/vt-preserves-character-position#column` ✅, `ecma-48/controls/vt-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T100805Z-9678`, single session with resets between cases, recorded 2026-12-19T10:08:05Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment aa2ea945fa8b983f47516b4cacdef597996fea86924e010fb674062420286cb7.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-ff-preserves-character-position"></a>

## ✅ Keeping the column during a form feed

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

*No screenshot was captured for this behaviour in this run.*

![Keeping the column during a form feed on Genuine VT100 firmware (emulated) (test demo)](../media/f4/f4e99f012c59facc4b9ebbf2104d5b5320d770c8085b3f42c761d2127e85bf8a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/ff-preserves-character-position/README.md)

<sub>`ecma-48/controls/ff-preserves-character-position` · status verified · tests `ecma-48/controls/ff-preserves-character-position#column` ✅, `ecma-48/controls/ff-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T100805Z-9678`, single session with resets between cases, recorded 2026-12-19T10:08:05Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment aa2ea945fa8b983f47516b4cacdef597996fea86924e010fb674062420286cb7.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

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

- Run `2026-12-22T181043Z-8cbd`, primary cold run of a paired acquisition, recorded 2026-12-22T18:10:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup-default-parameters"></a>

## ✅ Leaving out the row or column of a cursor jump

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**What you should see:** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Leaving out the row or column of a cursor jump on Genuine VT100 firmware (emulated) (test demo)](../media/b7/b7469ee63d3ad9f87d687c54a6b6564db0a1e8872fcf98b0e3099adf08fe4377.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup-default-parameters/README.md)

<sub>`ecma-48/cursor/cup-default-parameters` · status verified · tests `ecma-48/cursor/cup-default-parameters#no-parameters` ✅, `ecma-48/cursor/cup-default-parameters#empty-line` ✅, `ecma-48/cursor/cup-default-parameters#empty-column` ✅, `ecma-48/cursor/cup-default-parameters#trailing-column-omitted` ✅, `ecma-48/cursor/cup-default-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuu-moves-cursor-up"></a>

## ✅ Moving the cursor up

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**What you should see:** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor up on Genuine VT100 firmware (emulated) (test demo)](../media/3f/3f6425aa57a338293afde1010c64ca6d72405ed6ab0d48bc66c74bc981d73a24.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuu-moves-cursor-up/README.md)

<sub>`ecma-48/cursor/cuu-moves-cursor-up` · status verified · tests `ecma-48/cursor/cuu-moves-cursor-up#by-count` ✅, `ecma-48/cursor/cuu-moves-cursor-up#no-parameter` ✅, `ecma-48/cursor/cuu-moves-cursor-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cud-moves-cursor-down"></a>

## ✅ Moving the cursor down

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**What you should see:** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor down on Genuine VT100 firmware (emulated) (test demo)](../media/f1/f1676d45407546d42fa46c880a1cffed0cef3250fe0adc3265aff6b8ff2aa027.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cud-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/cud-moves-cursor-down` · status verified · tests `ecma-48/cursor/cud-moves-cursor-down#by-count` ✅, `ecma-48/cursor/cud-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/cud-moves-cursor-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuf-moves-cursor-right"></a>

## ✅ Moving the cursor right

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**What you should see:** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right on Genuine VT100 firmware (emulated) (test demo)](../media/0e/0ebcd6e63c1c3a55eda913b1cfff848e6d8212bf9c5c2622caba9be1cac49234.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuf-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/cuf-moves-cursor-right` · status verified · tests `ecma-48/cursor/cuf-moves-cursor-right#by-count` ✅, `ecma-48/cursor/cuf-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/cuf-moves-cursor-right#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cub-moves-cursor-left"></a>

## ✅ Moving the cursor left

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**What you should see:** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor left on Genuine VT100 firmware (emulated) (test demo)](../media/21/2120fdb77c6bc8ec8afd6750edf73e7f4c18f97e3329d03138d8ede5784ab673.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cub-moves-cursor-left/README.md)

<sub>`ecma-48/cursor/cub-moves-cursor-left` · status verified · tests `ecma-48/cursor/cub-moves-cursor-left#by-count` ✅, `ecma-48/cursor/cub-moves-cursor-left#no-parameter` ✅, `ecma-48/cursor/cub-moves-cursor-left#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

## ✅ Jumping the cursor to a row and column (second form)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**What you should see:** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Jumping the cursor to a row and column (second form) on Genuine VT100 firmware (emulated) (test demo)](../media/9b/9b9d40a9937daa770bbade75ec37240d47e3d6e740c11a46187a29d500eb2838.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

<sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column` · status verified · tests `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#positions` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#no-parameters` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#empty-line` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#column-omitted` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cha-moves-cursor-to-column"></a>

## ❌ Jumping the cursor to a column on the same row

A program can move the cursor to a given column while it stays on the same row. Programs that print tables or line up text in columns use it, because they know the column they want but not the row the cursor is on.

**What you should see:** On row 8, A was written after jumping from column 60 to column 30 and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60.

![Jumping the cursor to a column on the same row on Genuine VT100 firmware (emulated) (test demo)](../media/60/604f4a0ac512acc3076c56ffcb159db93bdafc545b31c68b99b8def713caebda.png)

**What went wrong**

- Test *to-column*: expected the terminal to report the cursor at row 5, column 12; it reported row 5, column 40
- Test *no-parameter*: expected the terminal to report the cursor at row 5, column 1; it reported row 5, column 40
- Test *demo*: expected the terminal to report the cursor at row 8, column 30; it reported row 8, column 60

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/cursor/cha-moves-cursor-to-column/README.md)

<sub>`ecma-48/cursor/cha-moves-cursor-to-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cha-moves-cursor-to-column#to-column` ❌, `ecma-48/cursor/cha-moves-cursor-to-column#no-parameter` ❌, `ecma-48/cursor/cha-moves-cursor-to-column#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143352Z-ce6f`, single session with resets between cases, recorded 2026-12-19T14:33:52Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hpa-moves-cursor-to-column"></a>

## ❌ Jumping the cursor to a column on the same row (second form)

The standard has a second code that also moves the cursor to a given column on the same row. Some programs and terminal libraries send this form instead of the first, so a terminal has to understand both.

**What you should see:** On row 8, A was written after jumping from column 60 to column 30 with the second form and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60.

![Jumping the cursor to a column on the same row (second form) on Genuine VT100 firmware (emulated) (test demo)](../media/e5/e51d0e7aae6580acf5da59bd0f218f5a650c398e8a4b34ebb6406146cb4b58dd.png)

**What went wrong**

- Test *to-column*: expected the terminal to report the cursor at row 5, column 12; it reported row 5, column 40
- Test *no-parameter*: expected the terminal to report the cursor at row 5, column 1; it reported row 5, column 40
- Test *demo*: expected the terminal to report the cursor at row 8, column 30; it reported row 8, column 60

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/cursor/hpa-moves-cursor-to-column/README.md)

<sub>`ecma-48/cursor/hpa-moves-cursor-to-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/hpa-moves-cursor-to-column#to-column` ❌, `ecma-48/cursor/hpa-moves-cursor-to-column#no-parameter` ❌, `ecma-48/cursor/hpa-moves-cursor-to-column#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143352Z-ce6f`, single session with resets between cases, recorded 2026-12-19T14:33:52Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-vpa-moves-cursor-to-line"></a>

## ❌ Jumping the cursor to a row in the same column

A program can move the cursor to a given row while it stays in the same column. Programs that draw vertical bars or columns of figures use it to go to the right row without working out the column again.

**What you should see:** A was written after jumping from row 20 to row 15 in column 10 and covers the dot there. B was written after a jump with no number given (meaning row 1) from row 20, column 70, and covers the dot at the right of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still on row 20.

![Jumping the cursor to a row in the same column on Genuine VT100 firmware (emulated) (test demo)](../media/0b/0bc04f02ae9ed514592a1049436b126752982329d94446bfbcc6859284ef014c.png)

**What went wrong**

- Test *to-line*: expected the terminal to report the cursor at row 15, column 40; it reported row 5, column 40
- Test *no-parameter*: expected the terminal to report the cursor at row 1, column 40; it reported row 5, column 40
- Test *demo*: expected the terminal to report the cursor at row 15, column 10; it reported row 20, column 10

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/cursor/vpa-moves-cursor-to-line/README.md)

<sub>`ecma-48/cursor/vpa-moves-cursor-to-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/vpa-moves-cursor-to-line#to-line` ❌, `ecma-48/cursor/vpa-moves-cursor-to-line#no-parameter` ❌, `ecma-48/cursor/vpa-moves-cursor-to-line#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143352Z-ce6f`, single session with resets between cases, recorded 2026-12-19T14:33:52Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cnl-moves-to-start-of-later-line"></a>

## ❌ Moving the cursor to the start of a later row

A program can move the cursor down a given number of rows and back to the left edge in one step. It saves a program from sending two separate moves when it starts a new block of text further down.

**What you should see:** A was written after moving 3 rows down from row 5, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 12, column 40, and covers the dot at the start of row 13. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 1". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40.

![Moving the cursor to the start of a later row on Genuine VT100 firmware (emulated) (test demo)](../media/67/6702370e4ef5820ad96f124ca7e80dc945fb469fa980a518938aa5271e5399e1.png)

**What went wrong**

- Test *by-count*: expected the terminal to report the cursor at row 8, column 1; it reported row 5, column 40
- Test *no-parameter*: expected the terminal to report the cursor at row 6, column 1; it reported row 5, column 40
- Test *demo*: expected the terminal to report the cursor at row 8, column 1; it reported row 5, column 40

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/cursor/cnl-moves-to-start-of-later-line/README.md)

<sub>`ecma-48/cursor/cnl-moves-to-start-of-later-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cnl-moves-to-start-of-later-line#by-count` ❌, `ecma-48/cursor/cnl-moves-to-start-of-later-line#no-parameter` ❌, `ecma-48/cursor/cnl-moves-to-start-of-later-line#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143352Z-ce6f`, single session with resets between cases, recorded 2026-12-19T14:33:52Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cpl-moves-to-start-of-earlier-line"></a>

## ❌ Moving the cursor to the start of an earlier row

A program can move the cursor up a given number of rows and back to the left edge in one step. Programs that redraw a few lines of status output use it to go back to the start of the first of those lines.

**What you should see:** A was written after moving 3 rows up from row 11, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 14, column 40, and covers the dot at the start of row 13. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 1". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40.

![Moving the cursor to the start of an earlier row on Genuine VT100 firmware (emulated) (test demo)](../media/9f/9f24c5be3e0b6ddaf1a288735aa919a7733035984115cb4a74bd958caeefbf5a.png)

**What went wrong**

- Test *by-count*: expected the terminal to report the cursor at row 7, column 1; it reported row 10, column 40
- Test *no-parameter*: expected the terminal to report the cursor at row 9, column 1; it reported row 10, column 40
- Test *demo*: expected the terminal to report the cursor at row 8, column 1; it reported row 11, column 40

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/cursor/cpl-moves-to-start-of-earlier-line/README.md)

<sub>`ecma-48/cursor/cpl-moves-to-start-of-earlier-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#by-count` ❌, `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#no-parameter` ❌, `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143352Z-ce6f`, single session with resets between cases, recorded 2026-12-19T14:33:52Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hpr-moves-cursor-right"></a>

## ❌ Moving the cursor right (second form)

The standard has a second code for moving the cursor a given number of columns to the right on the same row. Some programs send it instead of the usual one, so a terminal has to understand both.

**What you should see:** On row 8, A was written after moving 20 columns right with the second form from the bar in column 10 and covers the dot in column 30. On row 12, B was written after the same move with no number given (meaning 1 column) and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right (second form) on Genuine VT100 firmware (emulated) (test demo)](../media/f2/f220177486cd7013401b3f20b3c497f192ea28ef58d73ad761c27c63f17c51c3.png)

**What went wrong**

- Test *by-count*: expected the terminal to report the cursor at row 5, column 17; it reported row 5, column 10
- Test *no-parameter*: expected the terminal to report the cursor at row 5, column 11; it reported row 5, column 10
- Test *demo*: expected the terminal to report the cursor at row 8, column 30; it reported row 8, column 10

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/cursor/hpr-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/hpr-moves-cursor-right` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/hpr-moves-cursor-right#by-count` ❌, `ecma-48/cursor/hpr-moves-cursor-right#no-parameter` ❌, `ecma-48/cursor/hpr-moves-cursor-right#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143352Z-ce6f`, single session with resets between cases, recorded 2026-12-19T14:33:52Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-vpr-moves-cursor-down"></a>

## ❌ Moving the cursor down (second form)

The standard has a second code for moving the cursor down a given number of rows in the same column. Some programs send it instead of the usual one, so a terminal has to understand both.

**What you should see:** Two letters were written after moving down from row 8 with the second form: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row.

![Moving the cursor down (second form) on Genuine VT100 firmware (emulated) (test demo)](../media/03/03ebf8609e56b63fc9e4aec8f5615fa2efbfd719e7ce0b2924fce91c0e46f4e3.png)

**What went wrong**

- Test *by-count*: expected the terminal to report the cursor at row 12, column 10; it reported row 5, column 10
- Test *no-parameter*: expected the terminal to report the cursor at row 6, column 10; it reported row 5, column 10
- Test *demo*: expected the terminal to report the cursor at row 15, column 10; it reported row 8, column 10

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/cursor/vpr-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/vpr-moves-cursor-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/vpr-moves-cursor-down#by-count` ❌, `ecma-48/cursor/vpr-moves-cursor-down#no-parameter` ❌, `ecma-48/cursor/vpr-moves-cursor-down#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143352Z-ce6f`, single session with resets between cases, recorded 2026-12-19T14:33:52Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cht-moves-to-later-tab-stop"></a>

## ❌ Jumping forward several tab stops at once

Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor forward over a given number of them in one step, which helps programs that lay text out in tab-aligned columns skip empty columns.

**What you should see:** Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 3 stops forward from column 1 and covers the dot under the stop at column 30. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 1 and covers the dot under the stop at column 10. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands under another stop or at the left edge.

![Jumping forward several tab stops at once on Genuine VT100 firmware (emulated) (test demo)](../media/c5/c52536f118e5482428575574d7c201b6f76ac821c020312df86ce41f05b3484f.png)

**What went wrong**

- Test *by-count*: expected the terminal to report the cursor at row 5, column 20; it reported row 5, column 1
- Test *no-parameter*: expected the terminal to report the cursor at row 5, column 10; it reported row 5, column 1
- Test *demo*: expected the terminal to report the cursor at row 8, column 30; it reported row 8, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/cursor/cht-moves-to-later-tab-stop/README.md)

<sub>`ecma-48/cursor/cht-moves-to-later-tab-stop` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cht-moves-to-later-tab-stop#by-count` ❌, `ecma-48/cursor/cht-moves-to-later-tab-stop#no-parameter` ❌, `ecma-48/cursor/cht-moves-to-later-tab-stop#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143352Z-ce6f`, single session with resets between cases, recorded 2026-12-19T14:33:52Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cbt-moves-to-earlier-tab-stop"></a>

## ❌ Jumping back to an earlier tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor backwards to an earlier stop, which form-filling programs use when you move back to the previous field with Shift+Tab.

**What you should see:** Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 2 stops back from column 55 and covers the dot under the stop at column 40. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 35 and covers the dot under the stop at column 30. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jump goes wrong, a dot stays visible and its letter lands under another stop or stays where the jump started.

![Jumping back to an earlier tab stop on Genuine VT100 firmware (emulated) (test demo)](../media/ee/ee3fca1d8fbada79068e36ec9c0160a3b219a30b1abd2f495840851ae3c0b3a7.png)

**What went wrong**

- Test *by-count*: expected the terminal to report the cursor at row 5, column 20; it reported row 5, column 35
- Test *no-parameter*: expected the terminal to report the cursor at row 5, column 30; it reported row 5, column 35
- Test *demo*: expected the terminal to report the cursor at row 8, column 40; it reported row 8, column 55

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/cursor/cbt-moves-to-earlier-tab-stop/README.md)

<sub>`ecma-48/cursor/cbt-moves-to-earlier-tab-stop` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#by-count` ❌, `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#no-parameter` ❌, `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143352Z-ce6f`, single session with resets between cases, recorded 2026-12-19T14:33:52Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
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

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/ich-inserts-blank-characters#by-count` ❌, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ❌, `ecma-48/edit/ich-inserts-blank-characters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: Readback: screen grid
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ❌ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Deleting characters from a row on Genuine VT100 firmware (emulated) (test demo)](../media/fe/fec9435f5a41688ac7c226428504be7a545b3a0a96a5a5bb5d63b1bb9aef765a.png)

**What went wrong**

- Test *by-count*: expected row 5 to read “ABEFGHIJ”; row 5 read “ABCDEFGHIJ”; expected the cell at row 5, column 10 to hold an empty cell; the cell at row 5, column 10 held “J”
- Test *no-parameter*: expected row 5 to read “ABDEFGHIJ”; row 5 read “ABCDEFGHIJ”; expected the cell at row 5, column 10 to hold an empty cell; the cell at row 5, column 10 held “J”
- Test *demo*: expected row 8 to read “Terminal's result:   ABCDEFGHIOPQRSTUVWXYZ”; row 8 read “Terminal's result:   ABCDEFGHIJKLMNOPQRSTUVWXYZ”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dch-deletes-characters#by-count` ❌, `ecma-48/edit/dch-deletes-characters#no-parameter` ❌, `ecma-48/edit/dch-deletes-characters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `ecma-48/edit/dch-deletes-characters#by-count`: Readback: screen grid
- Note from test `ecma-48/edit/dch-deletes-characters#no-parameter`: Readback: screen grid
- Note from test `ecma-48/edit/dch-deletes-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-il-inserts-blank-lines"></a>

## ❌ Inserting blank rows

A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below.

**What you should see:** Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height.

![Inserting blank rows on Genuine VT100 firmware (emulated) (test demo)](../media/27/2703523e396aee6444e2c22a1dc0844d5270b16d99c98671e9808409cfb4ef07.png)

**What went wrong**

- Test *by-count*: expected row 4 to read “”; row 4 read “two”; expected row 5 to read “”; row 5 read “three”; expected row 6 to read “two”; row 6 read “four”; expected row 7 to read “three”; row 7 was blank; expected row 8 to read “four”; row 8 was blank
- Test *no-parameter*: expected row 4 to read “”; row 4 read “two”; expected row 5 to read “two”; row 5 read “three”; expected row 6 to read “three”; row 6 read “four”; expected row 7 to read “four”; row 7 was blank
- Test *demo*: expected row 10 to read “”; row 10 read “line 3 (written on row 10)”; expected row 11 to read “”; row 11 read “line 4 (written on row 11)”; expected row 12 to read “line 3 (written on row 10)”; row 12 read “line 5 (written on row 12)”; expected row 14 to read “line 5 (written on row 12)”; row 14 was blank

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/il-inserts-blank-lines/README.md)

<sub>`ecma-48/edit/il-inserts-blank-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/il-inserts-blank-lines#by-count` ❌, `ecma-48/edit/il-inserts-blank-lines#no-parameter` ❌, `ecma-48/edit/il-inserts-blank-lines#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dl-deletes-lines"></a>

## ❌ Deleting rows

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**What you should see:** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Deleting rows on Genuine VT100 firmware (emulated) (test demo)](../media/24/245488fb970ba13c0378bbc79d658a927e22941077b79898c88f27608c364f60.png)

**What went wrong**

- Test *by-count*: expected row 4 to read “four”; row 4 read “two”; expected row 5 to read “”; row 5 read “three”; expected row 6 to read “”; row 6 read “four”
- Test *no-parameter*: expected row 4 to read “three”; row 4 read “two”; expected row 5 to read “four”; row 5 read “three”; expected row 6 to read “”; row 6 read “four”
- Test *demo*: expected row 10 to read “line 5 (written on row 12)”; row 10 read “line 3 (written on row 10)”; expected row 12 to read “line 7 (written on row 14)”; row 12 read “line 5 (written on row 12)”; expected row 13 to read “”; row 13 read “line 6 (written on row 13)”; expected row 14 to read “”; row 14 read “line 7 (written on row 14)”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/dl-deletes-lines/README.md)

<sub>`ecma-48/edit/dl-deletes-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dl-deletes-lines#by-count` ❌, `ecma-48/edit/dl-deletes-lines#no-parameter` ❌, `ecma-48/edit/dl-deletes-lines#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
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

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/irm-inserts-written-characters#insert` ❌, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ✅, `ecma-48/edit/irm-inserts-written-characters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `ecma-48/edit/irm-inserts-written-characters#insert`: Readback: screen grid
- Note from test `ecma-48/edit/irm-inserts-written-characters#reset-replaces`: Readback: screen grid
- Note from test `ecma-48/edit/irm-inserts-written-characters#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

## ✅ Erasing from the cursor to the end of the screen

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Erasing from the cursor to the end of the screen on Genuine VT100 firmware (emulated) (test demo)](../media/f4/f44e00c86bb02367b79b5f623b2483b600a93869d44c6f344756cd84b33a0f50.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

<sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter` ✅, `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

## ✅ Erasing from the top of the screen to the cursor

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Erasing from the top of the screen to the cursor on Genuine VT100 firmware (emulated) (test demo)](../media/c0/c0ab053261fb0b2a901f27ff8de174d3f20d2b4d34721568037e27b1e08f8e04.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

<sub>`ecma-48/erase/ed-one-erases-from-start-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before` ✅, `ecma-48/erase/ed-one-erases-from-start-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-two-erases-whole-screen"></a>

## ✅ Clearing the whole screen

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Clearing the whole screen on Genuine VT100 firmware (emulated) (test demo)](../media/3a/3a39e1ee414bff180405b41571012abfe6679de320b1791bcb18ea726087165c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ed-two-erases-whole-screen/README.md)

<sub>`ecma-48/erase/ed-two-erases-whole-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-two-erases-whole-screen#erases-all` ✅, `ecma-48/erase/ed-two-erases-whole-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-zero-erases-to-end-of-line"></a>

## ✅ Erasing from the cursor to the end of the row

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Erasing from the cursor to the end of the row on Genuine VT100 firmware (emulated) (test demo)](../media/8d/8d6caa42a6b69cbd6b73270c7f954dfad0f89ecdd9388bbd1be2d094b1cc4aea.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

<sub>`ecma-48/erase/el-zero-erases-to-end-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter` ✅, `ecma-48/erase/el-zero-erases-to-end-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-one-erases-from-start-of-line"></a>

## ✅ Erasing from the start of the row to the cursor

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Erasing from the start of the row to the cursor on Genuine VT100 firmware (emulated) (test demo)](../media/b8/b874a50d1fe509307cd70a44e0095a233026f6aa92f10a56832e58e10448d7f6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-one-erases-from-start-of-line/README.md)

<sub>`ecma-48/erase/el-one-erases-from-start-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-one-erases-from-start-of-line#erases-before` ✅, `ecma-48/erase/el-one-erases-from-start-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-two-erases-whole-line"></a>

## ✅ Erasing the whole row

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Erasing the whole row on Genuine VT100 firmware (emulated) (test demo)](../media/48/4847a9bca1155412999b4e7c1425b2ed35cd16e00c0ae929a186f4ff12984955.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/el-two-erases-whole-line/README.md)

<sub>`ecma-48/erase/el-two-erases-whole-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-two-erases-whole-line#erases-line` ✅, `ecma-48/erase/el-two-erases-whole-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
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

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ech-erases-characters-at-cursor/README.md)

<sub>`ecma-48/erase/ech-erases-characters-at-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ech-erases-characters-at-cursor#by-count` ❌, `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter` ❌, `ecma-48/erase/ech-erases-characters-at-cursor#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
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

- Run `2026-12-22T181043Z-8cbd`, primary cold run of a paired acquisition, recorded 2026-12-22T18:10:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-da-request-answered"></a>

## ✅ Asking the terminal what kind of device it is

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**What you should see:** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Asking the terminal what kind of device it is on Genuine VT100 firmware (emulated) (test demo)](../media/72/72cd27de413bda81d89281f9c057ed99680d3aff63acc80ec168a3ef08f80460.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/da-request-answered/README.md)

<sub>`ecma-48/reports/da-request-answered` · status verified · tests `ecma-48/reports/da-request-answered#no-parameter` ✅, `ecma-48/reports/da-request-answered#zero-parameter` ✅, `ecma-48/reports/da-request-answered#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on Genuine VT100 firmware (emulated) (test demo)](../media/4e/4e735eb82e2cb447ab96d5d1bb1e2b616ef586c56579b693187768675a2b229c.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-moves-content-up"></a>

## ❌ Scrolling the screen content up

A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. Programs that show a scrolling log or chat in part of the screen use it to make room for new lines without moving the cursor.

**What you should see:** Four lines, each saying which row it was written on (rows 10, 12, 14 and 24), were written and the screen content was then moved up 3 rows. Each line now sits 3 rows higher, next to a marker on its right that names the row it is on: row 7, 9, 11 and 21. Rows 22 to 24 are new and empty. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll in the wrong direction or by the wrong amount leaves them next to blank space.

![Scrolling the screen content up on Genuine VT100 firmware (emulated) (test demo)](../media/35/3545100784acc42d7293b5857c40738eef757d7973faa687af9b2429b21934c5.png)

**What went wrong**

- Test *by-count*: expected row 1 to read “Alpha”; row 1 was blank; expected row 2 to read “Bravo”; row 2 was blank; expected row 3 to read “Charlie”; row 3 read “Alpha”; expected row 4 to read “”; row 4 read “Bravo”; expected row 18 to read “Zulu”; row 18 was blank; expected row 20 to read “”; row 20 read “Zulu”
- Test *no-parameter*: expected row 2 to read “Alpha”; row 2 was blank; expected row 3 to read “Bravo”; row 3 read “Alpha”; expected row 4 to read “Charlie”; row 4 read “Bravo”; expected row 5 to read “”; row 5 read “Charlie”; expected row 19 to read “Zulu”; row 19 was blank; expected row 20 to read “”; row 20 read “Zulu”
- Test *demo*: expected row 7 to read “This line was written on row 10”; row 7 was blank; expected row 9 to read “This line was written on row 12”; row 9 was blank; expected row 11 to read “This line was written on row 14”; row 11 was blank; expected row 21 to read “This line was written on row 24”; row 21 was blank; expected row 10 to read “”; row 10 read “This line was written on row 10”; expected row 24 to read “”; row 24 read “This line was written on row 24”

One behaviour on this card relies on this one and was not scored: [Scrolling the content leaves the cursor where it was](#ecma-48-scroll-su-sd-leave-cursor-in-place).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/scroll/su-moves-content-up/README.md)

<sub>`ecma-48/scroll/su-moves-content-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-moves-content-up#by-count` ❌, `ecma-48/scroll/su-moves-content-up#no-parameter` ❌, `ecma-48/scroll/su-moves-content-up#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-sd-moves-content-down"></a>

## ❌ Scrolling the screen content down

A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. Pagers and editors use it when you scroll back towards the start of a file, so that only the new top rows have to be drawn.

**What you should see:** Four lines, each saying which row it was written on (rows 5, 7, 9 and 23), were written and the screen content was then moved down 3 rows. The first three lines now sit 3 rows lower, next to markers on their right naming rows 8, 10 and 12; the line written on row 23 was pushed off the bottom and is gone. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll the wrong way or by the wrong amount leaves them next to blank space.

![Scrolling the screen content down on Genuine VT100 firmware (emulated) (test demo)](../media/6d/6de1cf8f0c63fec5930ea7cf09b96405b265ccedaa7821a064a08828bf1c7a3c.png)

**What went wrong**

- Test *by-count*: expected row 1 to read “”; row 1 read “Alpha”; expected row 2 to read “”; row 2 read “Bravo”; expected row 3 to read “Alpha”; row 3 was blank; expected row 4 to read “Bravo”; row 4 was blank; expected row 10 to read “”; row 10 read “Charlie”; expected row 12 to read “Charlie”; row 12 was blank
- Test *no-parameter*: expected row 1 to read “”; row 1 read “Alpha”; expected row 2 to read “Alpha”; row 2 read “Bravo”; expected row 3 to read “Bravo”; row 3 was blank; expected row 11 to read “Charlie”; row 11 was blank
- Test *demo*: expected row 8 to read “This line was written on row 5”; row 8 was blank; expected row 10 to read “This line was written on row 7”; row 10 was blank; expected row 12 to read “This line was written on row 9”; row 12 was blank; expected row 5 to read “”; row 5 read “This line was written on row 5”; expected row 7 to read “”; row 7 read “This line was written on row 7”; expected row 23 to read “”; row 23 read “This line was written on row 23”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/scroll/sd-moves-content-down/README.md)

<sub>`ecma-48/scroll/sd-moves-content-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/sd-moves-content-down#by-count` ❌, `ecma-48/scroll/sd-moves-content-down#no-parameter` ❌, `ecma-48/scroll/sd-moves-content-down#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-sd-leave-cursor-in-place"></a>

## ⏸️ Scrolling the content leaves the cursor where it was

When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. Programs rely on this to keep writing at the place they expect after scrolling part of the display.

**What you should see:** The cursor was put on row 12, column 40, the content was moved up 5 rows, and the terminal was asked where the cursor is: the line "Terminal answered:" matches "Correct answer: row 12, column 40". Then the content was moved up 3 and down 3 rows and an X was written at the cursor; the X sits between the brackets, which were drawn afterwards around row 12, column 40. When the scroll drags the cursor along, the answer names another row and the X lands above or below the brackets.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Scrolling the screen content up”](#ecma-48-scroll-su-moves-content-up), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/ecma-48/scroll/su-sd-leave-cursor-in-place/README.md)

<sub>`ecma-48/scroll/su-sd-leave-cursor-in-place` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-up` ⏸️, `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-down` ⏸️, `ecma-48/scroll/su-sd-leave-cursor-in-place#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153350Z-b409`, single session with resets between cases, recorded 2026-12-19T15:33:50Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.

</details>

<a id="ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

## ✅ Going to the start of the next row in one step

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**What you should see:** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Going to the start of the next row in one step on Genuine VT100 firmware (emulated) (test demo)](../media/03/0341fb0b9bcc312ec78de2d47de7c4f660c2c2dc94605b0fd4d29629ab884bfe.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

<sub>`ecma-48/scroll/nel-moves-to-start-of-next-line` · status verified · tests `ecma-48/scroll/nel-moves-to-start-of-next-line#one-step` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#two-steps` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

## ✅ Stepping the cursor up one row

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**What you should see:** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Stepping the cursor up one row on Genuine VT100 firmware (emulated) (test demo)](../media/e8/e80c5016367501abecceef1c30abb3ebbafa633ce5fc65f73b08813af7a02151.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

<sub>`ecma-48/scroll/ri-moves-cursor-up-one-line` · status verified · tests `ecma-48/scroll/ri-moves-cursor-up-one-line#one-step` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#three-steps` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ❌ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on Genuine VT100 firmware (emulated) (test demo)](../media/01/01f37a4183a2d315b86389d3bfe6164ac3af6c61a908294dbd23bbbf612dbd73.png)

Screen measurements for test demo <img src="../media/94/9478191cec29bb752934f9ad101370837a7e47d44c2e84dce5af61c6471d30b8.png" alt="VT100 character reference" width="240"> <img src="../media/94/9478191cec29bb752934f9ad101370837a7e47d44c2e84dce5af61c6471d30b8.png" alt="VT100 character reference" width="240"> <img src="../media/aa/aaa70f43d96623964de073edef025db952f0047fa8778805a687188515473b1a.png" alt="VT100 character reference" width="240"> <img src="../media/94/9478191cec29bb752934f9ad101370837a7e47d44c2e84dce5af61c6471d30b8.png" alt="VT100 character reference" width="240"> <img src="../media/94/9478191cec29bb752934f9ad101370837a7e47d44c2e84dce5af61c6471d30b8.png" alt="VT100 character reference" width="240"> <img src="../media/aa/aaa70f43d96623964de073edef025db952f0047fa8778805a687188515473b1a.png" alt="VT100 character reference" width="240"> <img src="../media/72/722ebaa2de5226410102b7d4184694fbd5b606ef8b103a77750813f285679cea.png" alt="VT100 cursor blink" width="240"> <img src="../media/72/722ebaa2de5226410102b7d4184694fbd5b606ef8b103a77750813f285679cea.png" alt="VT100 cursor blink" width="240"> <img src="../media/ed/ed4aadc8df9ee1215c4486527bcf5c2a1a59b170041fb74f34bfd8acf51ade64.png" alt="VT100 cursor blink" width="240"> <img src="../media/72/722ebaa2de5226410102b7d4184694fbd5b606ef8b103a77750813f285679cea.png" alt="VT100 cursor blink" width="240"> <img src="../media/72/722ebaa2de5226410102b7d4184694fbd5b606ef8b103a77750813f285679cea.png" alt="VT100 cursor blink" width="240"> <img src="../media/ed/ed4aadc8df9ee1215c4486527bcf5c2a1a59b170041fb74f34bfd8acf51ade64.png" alt="VT100 cursor blink" width="240"> <img src="../media/8e/8e08d552f78dedd5451d13a7a9604dc7c7b4112269a01e7ec284a3a5016012f3.png" alt="VT100 cursor blink" width="240"> <img src="../media/8e/8e08d552f78dedd5451d13a7a9604dc7c7b4112269a01e7ec284a3a5016012f3.png" alt="VT100 cursor blink" width="240"> <img src="../media/ed/ed4aadc8df9ee1215c4486527bcf5c2a1a59b170041fb74f34bfd8acf51ade64.png" alt="VT100 cursor blink" width="240"> <img src="../media/8e/8e08d552f78dedd5451d13a7a9604dc7c7b4112269a01e7ec284a3a5016012f3.png" alt="VT100 cursor blink" width="240"> <img src="../media/8e/8e08d552f78dedd5451d13a7a9604dc7c7b4112269a01e7ec284a3a5016012f3.png" alt="VT100 cursor blink" width="240"> <img src="../media/ed/ed4aadc8df9ee1215c4486527bcf5c2a1a59b170041fb74f34bfd8acf51ade64.png" alt="VT100 cursor blink" width="240">

Screen measurements for test sets-bold <img src="../media/10/10c21401936402037f5828f2714b3951a59353dae12941992007b4c8d5b5af43.png" alt="VT100 character reference" width="240"> <img src="../media/10/10c21401936402037f5828f2714b3951a59353dae12941992007b4c8d5b5af43.png" alt="VT100 character reference" width="240"> <img src="../media/18/18909e2ae326cdfd71141aa6e5139d631732785c5d479f34030d1b57065df0fd.png" alt="VT100 character reference" width="240"> <img src="../media/10/10c21401936402037f5828f2714b3951a59353dae12941992007b4c8d5b5af43.png" alt="VT100 character reference" width="240"> <img src="../media/10/10c21401936402037f5828f2714b3951a59353dae12941992007b4c8d5b5af43.png" alt="VT100 character reference" width="240"> <img src="../media/18/18909e2ae326cdfd71141aa6e5139d631732785c5d479f34030d1b57065df0fd.png" alt="VT100 character reference" width="240"> <img src="../media/dd/dd89494a3900a20f909e9efc89755ecceab028a575ac18b13b68c4884e8fb733.png" alt="VT100 cursor blink" width="240"> <img src="../media/dd/dd89494a3900a20f909e9efc89755ecceab028a575ac18b13b68c4884e8fb733.png" alt="VT100 cursor blink" width="240"> <img src="../media/88/887ed4bb50e973907d5d9cf3dfe0535ebedb11f43ef8af3ffadfc930b6492d02.png" alt="VT100 cursor blink" width="240"> <img src="../media/dd/dd89494a3900a20f909e9efc89755ecceab028a575ac18b13b68c4884e8fb733.png" alt="VT100 cursor blink" width="240"> <img src="../media/dd/dd89494a3900a20f909e9efc89755ecceab028a575ac18b13b68c4884e8fb733.png" alt="VT100 cursor blink" width="240"> <img src="../media/88/887ed4bb50e973907d5d9cf3dfe0535ebedb11f43ef8af3ffadfc930b6492d02.png" alt="VT100 cursor blink" width="240"> <img src="../media/4e/4eccbf215c6a3b5f16586ba859e9a0b668324997e442efa794102024daf015aa.png" alt="VT100 cursor blink" width="240"> <img src="../media/4e/4eccbf215c6a3b5f16586ba859e9a0b668324997e442efa794102024daf015aa.png" alt="VT100 cursor blink" width="240"> <img src="../media/88/887ed4bb50e973907d5d9cf3dfe0535ebedb11f43ef8af3ffadfc930b6492d02.png" alt="VT100 cursor blink" width="240"> <img src="../media/4e/4eccbf215c6a3b5f16586ba859e9a0b668324997e442efa794102024daf015aa.png" alt="VT100 cursor blink" width="240"> <img src="../media/4e/4eccbf215c6a3b5f16586ba859e9a0b668324997e442efa794102024daf015aa.png" alt="VT100 cursor blink" width="240"> <img src="../media/88/887ed4bb50e973907d5d9cf3dfe0535ebedb11f43ef8af3ffadfc930b6492d02.png" alt="VT100 cursor blink" width="240">

**What went wrong**

- Test *demo*: expected the cell at row 6, column 23 to hold “B”; the cell at row 6, column 23 held “B”
- Test *sets-bold*: expected the cell at row 5, column 11 to hold “B”; the cell at row 5, column 11 held “B”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-one-selects-bold#demo` ❌, `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T181043Z-8cbd`, primary cold run of a paired acquisition, recorded 2026-12-22T18:10:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ❌ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on Genuine VT100 firmware (emulated) (test demo)](../media/40/402538d42b639fa86a18a340dac8cc6c4966e2f51852d6753a6bbd2d52cdacfb.png)

Screen measurements for test demo <img src="../media/f5/f5c98989e1f2ae6a3085394465cc261b33d620d414916cecc04808950cbd74ce.png" alt="VT100 character reference" width="240"> <img src="../media/f5/f5c98989e1f2ae6a3085394465cc261b33d620d414916cecc04808950cbd74ce.png" alt="VT100 character reference" width="240"> <img src="../media/64/6415bcfc253cd8b2d4b23350cccbb208e44617403b914f67d141a15fd7b04bac.png" alt="VT100 character reference" width="240"> <img src="../media/f5/f5c98989e1f2ae6a3085394465cc261b33d620d414916cecc04808950cbd74ce.png" alt="VT100 character reference" width="240"> <img src="../media/f5/f5c98989e1f2ae6a3085394465cc261b33d620d414916cecc04808950cbd74ce.png" alt="VT100 character reference" width="240"> <img src="../media/64/6415bcfc253cd8b2d4b23350cccbb208e44617403b914f67d141a15fd7b04bac.png" alt="VT100 character reference" width="240"> <img src="../media/fd/fdd146ffb40d267d324a327d9ac977e5325f267b2c104d5e9ceb4fa67850b2e8.png" alt="VT100 cursor blink" width="240"> <img src="../media/fd/fdd146ffb40d267d324a327d9ac977e5325f267b2c104d5e9ceb4fa67850b2e8.png" alt="VT100 cursor blink" width="240"> <img src="../media/de/de8cdcb7def7dbe6581ba1d7305aa0b4c032113a262267285a085817ceb40caf.png" alt="VT100 cursor blink" width="240"> <img src="../media/fd/fdd146ffb40d267d324a327d9ac977e5325f267b2c104d5e9ceb4fa67850b2e8.png" alt="VT100 cursor blink" width="240"> <img src="../media/fd/fdd146ffb40d267d324a327d9ac977e5325f267b2c104d5e9ceb4fa67850b2e8.png" alt="VT100 cursor blink" width="240"> <img src="../media/de/de8cdcb7def7dbe6581ba1d7305aa0b4c032113a262267285a085817ceb40caf.png" alt="VT100 cursor blink" width="240"> <img src="../media/b1/b197f035811455e2be704b4b95a190f80e1c82c79da41f959933b42972f2baba.png" alt="VT100 cursor blink" width="240"> <img src="../media/b1/b197f035811455e2be704b4b95a190f80e1c82c79da41f959933b42972f2baba.png" alt="VT100 cursor blink" width="240"> <img src="../media/de/de8cdcb7def7dbe6581ba1d7305aa0b4c032113a262267285a085817ceb40caf.png" alt="VT100 cursor blink" width="240"> <img src="../media/b1/b197f035811455e2be704b4b95a190f80e1c82c79da41f959933b42972f2baba.png" alt="VT100 cursor blink" width="240"> <img src="../media/b1/b197f035811455e2be704b4b95a190f80e1c82c79da41f959933b42972f2baba.png" alt="VT100 cursor blink" width="240"> <img src="../media/de/de8cdcb7def7dbe6581ba1d7305aa0b4c032113a262267285a085817ceb40caf.png" alt="VT100 cursor blink" width="240">

Screen measurements for test sets-underline <img src="../media/e3/e341d4a8016d73723c9b7eda3766cf3dc3f5349161c80252a835a5cc59b57256.png" alt="VT100 character reference" width="240"> <img src="../media/e3/e341d4a8016d73723c9b7eda3766cf3dc3f5349161c80252a835a5cc59b57256.png" alt="VT100 character reference" width="240"> <img src="../media/79/79c5b5f3e04239684d7e28f2224e79fc1a8fdb1f6be43c6e233297381918d7e6.png" alt="VT100 character reference" width="240"> <img src="../media/e3/e341d4a8016d73723c9b7eda3766cf3dc3f5349161c80252a835a5cc59b57256.png" alt="VT100 character reference" width="240"> <img src="../media/e3/e341d4a8016d73723c9b7eda3766cf3dc3f5349161c80252a835a5cc59b57256.png" alt="VT100 character reference" width="240"> <img src="../media/79/79c5b5f3e04239684d7e28f2224e79fc1a8fdb1f6be43c6e233297381918d7e6.png" alt="VT100 character reference" width="240"> <img src="../media/33/33a62fa4a8835c59e1774d1bb66fbf1839159d993349d8779401d3c8d4bded16.png" alt="VT100 cursor blink" width="240"> <img src="../media/33/33a62fa4a8835c59e1774d1bb66fbf1839159d993349d8779401d3c8d4bded16.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2be7f675d38d82157f59b464496d657cae8e920aa2763586b856841a6299e9be.png" alt="VT100 cursor blink" width="240"> <img src="../media/33/33a62fa4a8835c59e1774d1bb66fbf1839159d993349d8779401d3c8d4bded16.png" alt="VT100 cursor blink" width="240"> <img src="../media/33/33a62fa4a8835c59e1774d1bb66fbf1839159d993349d8779401d3c8d4bded16.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2be7f675d38d82157f59b464496d657cae8e920aa2763586b856841a6299e9be.png" alt="VT100 cursor blink" width="240"> <img src="../media/f9/f97c2d1b13a9bd86864c3c933c2636e156549f2fb232cac37135ce8b4bae8bbb.png" alt="VT100 cursor blink" width="240"> <img src="../media/f9/f97c2d1b13a9bd86864c3c933c2636e156549f2fb232cac37135ce8b4bae8bbb.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2be7f675d38d82157f59b464496d657cae8e920aa2763586b856841a6299e9be.png" alt="VT100 cursor blink" width="240"> <img src="../media/f9/f97c2d1b13a9bd86864c3c933c2636e156549f2fb232cac37135ce8b4bae8bbb.png" alt="VT100 cursor blink" width="240"> <img src="../media/f9/f97c2d1b13a9bd86864c3c933c2636e156549f2fb232cac37135ce8b4bae8bbb.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2be7f675d38d82157f59b464496d657cae8e920aa2763586b856841a6299e9be.png" alt="VT100 cursor blink" width="240">

**What went wrong**

- Test *demo*: expected the cell at row 6, column 23 to hold “U”; the cell at row 6, column 23 held “U”
- Test *sets-underline*: expected the cell at row 5, column 11 to hold “B”; the cell at row 5, column 11 held “B”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-four-selects-underline#demo` ❌, `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T181043Z-8cbd`, primary cold run of a paired acquisition, recorded 2026-12-22T18:10:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ❌ Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Blinking text on Genuine VT100 firmware (emulated) (test demo)](../media/ea/eacbb539f370b8cd2a97b3c1caa86d031af5e46f0b3961524d4f6fa3c04afaaf.gif)

*No change seen during 4.1 seconds (target region).*

Screen measurements for test demo <img src="../media/e8/e8ebb26e54ca62458db0cd7ce359dee130a5f0ddca37a492ce7e3ae835908d9e.png" alt="VT100 character reference" width="240"> <img src="../media/e8/e8ebb26e54ca62458db0cd7ce359dee130a5f0ddca37a492ce7e3ae835908d9e.png" alt="VT100 character reference" width="240"> <img src="../media/d0/d0d14a5a46d1721d4190a80ccc99de75677d0ab5754c385dd74d522f72c29878.png" alt="VT100 character reference" width="240"> <img src="../media/e8/e8ebb26e54ca62458db0cd7ce359dee130a5f0ddca37a492ce7e3ae835908d9e.png" alt="VT100 character reference" width="240"> <img src="../media/e8/e8ebb26e54ca62458db0cd7ce359dee130a5f0ddca37a492ce7e3ae835908d9e.png" alt="VT100 character reference" width="240"> <img src="../media/d0/d0d14a5a46d1721d4190a80ccc99de75677d0ab5754c385dd74d522f72c29878.png" alt="VT100 character reference" width="240"> <img src="../media/3d/3d7e4c62c6da5651f93f95f29fa295a26208d00a43bd3f9cefc3db0f4da184d7.png" alt="VT100 cursor blink" width="240"> <img src="../media/3d/3d7e4c62c6da5651f93f95f29fa295a26208d00a43bd3f9cefc3db0f4da184d7.png" alt="VT100 cursor blink" width="240"> <img src="../media/50/509ebfc5068c71daecd01797f336b6054d2a89de6d077f11037173ffebc60ba9.png" alt="VT100 cursor blink" width="240"> <img src="../media/3d/3d7e4c62c6da5651f93f95f29fa295a26208d00a43bd3f9cefc3db0f4da184d7.png" alt="VT100 cursor blink" width="240"> <img src="../media/3d/3d7e4c62c6da5651f93f95f29fa295a26208d00a43bd3f9cefc3db0f4da184d7.png" alt="VT100 cursor blink" width="240"> <img src="../media/50/509ebfc5068c71daecd01797f336b6054d2a89de6d077f11037173ffebc60ba9.png" alt="VT100 cursor blink" width="240"> <img src="../media/20/20ec5b9c9f7c61f745534bada80c9858a0e3dabe01bd34d8b32e819d3ce9b010.png" alt="VT100 cursor blink" width="240"> <img src="../media/20/20ec5b9c9f7c61f745534bada80c9858a0e3dabe01bd34d8b32e819d3ce9b010.png" alt="VT100 cursor blink" width="240"> <img src="../media/50/509ebfc5068c71daecd01797f336b6054d2a89de6d077f11037173ffebc60ba9.png" alt="VT100 cursor blink" width="240"> <img src="../media/20/20ec5b9c9f7c61f745534bada80c9858a0e3dabe01bd34d8b32e819d3ce9b010.png" alt="VT100 cursor blink" width="240"> <img src="../media/20/20ec5b9c9f7c61f745534bada80c9858a0e3dabe01bd34d8b32e819d3ce9b010.png" alt="VT100 cursor blink" width="240"> <img src="../media/50/509ebfc5068c71daecd01797f336b6054d2a89de6d077f11037173ffebc60ba9.png" alt="VT100 cursor blink" width="240">

Screen measurements for test sets-blink <img src="../media/98/980701547f7775e6b5255347ac4daf5025e1b02d8d076de7cd4139ca6393d5ee.png" alt="VT100 character reference" width="240"> <img src="../media/98/980701547f7775e6b5255347ac4daf5025e1b02d8d076de7cd4139ca6393d5ee.png" alt="VT100 character reference" width="240"> <img src="../media/46/463eaad6680e00de128350ef1114afb5d2dc3eb0ddaed32306633d41340caad1.png" alt="VT100 character reference" width="240"> <img src="../media/98/980701547f7775e6b5255347ac4daf5025e1b02d8d076de7cd4139ca6393d5ee.png" alt="VT100 character reference" width="240"> <img src="../media/98/980701547f7775e6b5255347ac4daf5025e1b02d8d076de7cd4139ca6393d5ee.png" alt="VT100 character reference" width="240"> <img src="../media/46/463eaad6680e00de128350ef1114afb5d2dc3eb0ddaed32306633d41340caad1.png" alt="VT100 character reference" width="240"> <img src="../media/dd/dd89494a3900a20f909e9efc89755ecceab028a575ac18b13b68c4884e8fb733.png" alt="VT100 cursor blink" width="240"> <img src="../media/dd/dd89494a3900a20f909e9efc89755ecceab028a575ac18b13b68c4884e8fb733.png" alt="VT100 cursor blink" width="240"> <img src="../media/88/887ed4bb50e973907d5d9cf3dfe0535ebedb11f43ef8af3ffadfc930b6492d02.png" alt="VT100 cursor blink" width="240"> <img src="../media/dd/dd89494a3900a20f909e9efc89755ecceab028a575ac18b13b68c4884e8fb733.png" alt="VT100 cursor blink" width="240"> <img src="../media/dd/dd89494a3900a20f909e9efc89755ecceab028a575ac18b13b68c4884e8fb733.png" alt="VT100 cursor blink" width="240"> <img src="../media/88/887ed4bb50e973907d5d9cf3dfe0535ebedb11f43ef8af3ffadfc930b6492d02.png" alt="VT100 cursor blink" width="240"> <img src="../media/4e/4eccbf215c6a3b5f16586ba859e9a0b668324997e442efa794102024daf015aa.png" alt="VT100 cursor blink" width="240"> <img src="../media/4e/4eccbf215c6a3b5f16586ba859e9a0b668324997e442efa794102024daf015aa.png" alt="VT100 cursor blink" width="240"> <img src="../media/88/887ed4bb50e973907d5d9cf3dfe0535ebedb11f43ef8af3ffadfc930b6492d02.png" alt="VT100 cursor blink" width="240"> <img src="../media/4e/4eccbf215c6a3b5f16586ba859e9a0b668324997e442efa794102024daf015aa.png" alt="VT100 cursor blink" width="240"> <img src="../media/4e/4eccbf215c6a3b5f16586ba859e9a0b668324997e442efa794102024daf015aa.png" alt="VT100 cursor blink" width="240"> <img src="../media/88/887ed4bb50e973907d5d9cf3dfe0535ebedb11f43ef8af3ffadfc930b6492d02.png" alt="VT100 cursor blink" width="240">

**What went wrong**

- Test *demo*: expected the cell at row 6, column 23 to hold “B”; the cell at row 6, column 23 held “B”
- Test *sets-blink*: expected the cell at row 5, column 11 to hold “B”; the cell at row 5, column 11 held “B”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-five-selects-blink#demo` ❌, `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T180245Z-9771`, primary cold run of a paired acquisition, recorded 2026-12-22T18:02:45Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ✅ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on Genuine VT100 firmware (emulated) (test demo)](../media/98/98370b7eb22316832e5fe9adcd78075de60dec01f63ae25e0e0da53d7a8daea5.png)

Screen measurements for test demo <img src="../media/1b/1bf102b1c87c96b8e9d023f9fe71fac43d17e84110fa899cb0d75fde6f1be630.png" alt="VT100 character reference" width="240"> <img src="../media/1b/1bf102b1c87c96b8e9d023f9fe71fac43d17e84110fa899cb0d75fde6f1be630.png" alt="VT100 character reference" width="240"> <img src="../media/06/06d7aae5480f189d696748460da2b5a1320ab3797a34ca5b0096e1b7f3624cfe.png" alt="VT100 character reference" width="240"> <img src="../media/1b/1bf102b1c87c96b8e9d023f9fe71fac43d17e84110fa899cb0d75fde6f1be630.png" alt="VT100 character reference" width="240"> <img src="../media/1b/1bf102b1c87c96b8e9d023f9fe71fac43d17e84110fa899cb0d75fde6f1be630.png" alt="VT100 character reference" width="240"> <img src="../media/06/06d7aae5480f189d696748460da2b5a1320ab3797a34ca5b0096e1b7f3624cfe.png" alt="VT100 character reference" width="240"> <img src="../media/44/447161de44add307c5f3b6a572e4ee5f2646f9dc3fa4ef693d25864eb4356ceb.png" alt="VT100 cursor blink" width="240"> <img src="../media/44/447161de44add307c5f3b6a572e4ee5f2646f9dc3fa4ef693d25864eb4356ceb.png" alt="VT100 cursor blink" width="240"> <img src="../media/24/24243e90a7c858bf31786033f10538b100a4c202cefef3cd24b46250099f2968.png" alt="VT100 cursor blink" width="240"> <img src="../media/44/447161de44add307c5f3b6a572e4ee5f2646f9dc3fa4ef693d25864eb4356ceb.png" alt="VT100 cursor blink" width="240"> <img src="../media/44/447161de44add307c5f3b6a572e4ee5f2646f9dc3fa4ef693d25864eb4356ceb.png" alt="VT100 cursor blink" width="240"> <img src="../media/24/24243e90a7c858bf31786033f10538b100a4c202cefef3cd24b46250099f2968.png" alt="VT100 cursor blink" width="240"> <img src="../media/95/956f391551954fffa86a0fe96be2eae3bd43c7a70e674d05d1e9a4b8e65dedc9.png" alt="VT100 cursor blink" width="240"> <img src="../media/95/956f391551954fffa86a0fe96be2eae3bd43c7a70e674d05d1e9a4b8e65dedc9.png" alt="VT100 cursor blink" width="240"> <img src="../media/24/24243e90a7c858bf31786033f10538b100a4c202cefef3cd24b46250099f2968.png" alt="VT100 cursor blink" width="240"> <img src="../media/95/956f391551954fffa86a0fe96be2eae3bd43c7a70e674d05d1e9a4b8e65dedc9.png" alt="VT100 cursor blink" width="240"> <img src="../media/95/956f391551954fffa86a0fe96be2eae3bd43c7a70e674d05d1e9a4b8e65dedc9.png" alt="VT100 cursor blink" width="240"> <img src="../media/24/24243e90a7c858bf31786033f10538b100a4c202cefef3cd24b46250099f2968.png" alt="VT100 cursor blink" width="240">

Screen measurements for test sets-negative-image <img src="../media/ea/ea72be967acd5f2e86226ad0dc871d641d1195fb4a799976d244cc08c059367d.png" alt="VT100 character reference" width="240"> <img src="../media/ea/ea72be967acd5f2e86226ad0dc871d641d1195fb4a799976d244cc08c059367d.png" alt="VT100 character reference" width="240"> <img src="../media/13/131d5cc5d94ca92dc3e7a371f4e742701b8fca70d1c22001075bf861d7a7eedb.png" alt="VT100 character reference" width="240"> <img src="../media/ea/ea72be967acd5f2e86226ad0dc871d641d1195fb4a799976d244cc08c059367d.png" alt="VT100 character reference" width="240"> <img src="../media/ea/ea72be967acd5f2e86226ad0dc871d641d1195fb4a799976d244cc08c059367d.png" alt="VT100 character reference" width="240"> <img src="../media/13/131d5cc5d94ca92dc3e7a371f4e742701b8fca70d1c22001075bf861d7a7eedb.png" alt="VT100 character reference" width="240"> <img src="../media/33/33a62fa4a8835c59e1774d1bb66fbf1839159d993349d8779401d3c8d4bded16.png" alt="VT100 cursor blink" width="240"> <img src="../media/33/33a62fa4a8835c59e1774d1bb66fbf1839159d993349d8779401d3c8d4bded16.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2be7f675d38d82157f59b464496d657cae8e920aa2763586b856841a6299e9be.png" alt="VT100 cursor blink" width="240"> <img src="../media/33/33a62fa4a8835c59e1774d1bb66fbf1839159d993349d8779401d3c8d4bded16.png" alt="VT100 cursor blink" width="240"> <img src="../media/33/33a62fa4a8835c59e1774d1bb66fbf1839159d993349d8779401d3c8d4bded16.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2be7f675d38d82157f59b464496d657cae8e920aa2763586b856841a6299e9be.png" alt="VT100 cursor blink" width="240"> <img src="../media/f9/f97c2d1b13a9bd86864c3c933c2636e156549f2fb232cac37135ce8b4bae8bbb.png" alt="VT100 cursor blink" width="240"> <img src="../media/f9/f97c2d1b13a9bd86864c3c933c2636e156549f2fb232cac37135ce8b4bae8bbb.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2be7f675d38d82157f59b464496d657cae8e920aa2763586b856841a6299e9be.png" alt="VT100 cursor blink" width="240"> <img src="../media/f9/f97c2d1b13a9bd86864c3c933c2636e156549f2fb232cac37135ce8b4bae8bbb.png" alt="VT100 cursor blink" width="240"> <img src="../media/f9/f97c2d1b13a9bd86864c3c933c2636e156549f2fb232cac37135ce8b4bae8bbb.png" alt="VT100 cursor blink" width="240"> <img src="../media/2b/2be7f675d38d82157f59b464496d657cae8e920aa2763586b856841a6299e9be.png" alt="VT100 cursor blink" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ✅, `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T181043Z-8cbd`, primary cold run of a paired acquisition, recorded 2026-12-22T18:10:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ❌ Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Switching all text styles off at once on Genuine VT100 firmware (emulated) (test demo)](../media/88/88fc8bc92d84642ba4148da0f4eb7ea9ddda429a23e2b1e9bcf1e12d3faeb4cc.gif)

*No change seen during 4.1 seconds (target region).*

Screen measurements for test demo <img src="../media/fc/fc3793f4798dbd25b1c3eea785aac337d84deb0d196c9c5dc4e03045d69167de.png" alt="VT100 character reference" width="240"> <img src="../media/fc/fc3793f4798dbd25b1c3eea785aac337d84deb0d196c9c5dc4e03045d69167de.png" alt="VT100 character reference" width="240"> <img src="../media/c2/c2e30b08e7562bc52b2662b152bfeb4dd9d42cdc661cc1e17c46318ce915b30f.png" alt="VT100 character reference" width="240"> <img src="../media/fc/fc3793f4798dbd25b1c3eea785aac337d84deb0d196c9c5dc4e03045d69167de.png" alt="VT100 character reference" width="240"> <img src="../media/fc/fc3793f4798dbd25b1c3eea785aac337d84deb0d196c9c5dc4e03045d69167de.png" alt="VT100 character reference" width="240"> <img src="../media/c2/c2e30b08e7562bc52b2662b152bfeb4dd9d42cdc661cc1e17c46318ce915b30f.png" alt="VT100 character reference" width="240"> <img src="../media/78/787dd25a0ac91de1c551961a616487255fbedf4c847563e70382fa7165c4d45c.png" alt="VT100 cursor blink" width="240"> <img src="../media/78/787dd25a0ac91de1c551961a616487255fbedf4c847563e70382fa7165c4d45c.png" alt="VT100 cursor blink" width="240"> <img src="../media/7c/7c0214d8241b0b93f48d072f2d1e007fe18bacb4a4023a8528c39912ad1b7c29.png" alt="VT100 cursor blink" width="240"> <img src="../media/78/787dd25a0ac91de1c551961a616487255fbedf4c847563e70382fa7165c4d45c.png" alt="VT100 cursor blink" width="240"> <img src="../media/78/787dd25a0ac91de1c551961a616487255fbedf4c847563e70382fa7165c4d45c.png" alt="VT100 cursor blink" width="240"> <img src="../media/7c/7c0214d8241b0b93f48d072f2d1e007fe18bacb4a4023a8528c39912ad1b7c29.png" alt="VT100 cursor blink" width="240"> <img src="../media/b7/b73d0697ff5e5aae013daa58360b2d79f177e8afe9aab1475d7aae0a1f18a84f.png" alt="VT100 cursor blink" width="240"> <img src="../media/b7/b73d0697ff5e5aae013daa58360b2d79f177e8afe9aab1475d7aae0a1f18a84f.png" alt="VT100 cursor blink" width="240"> <img src="../media/7c/7c0214d8241b0b93f48d072f2d1e007fe18bacb4a4023a8528c39912ad1b7c29.png" alt="VT100 cursor blink" width="240"> <img src="../media/b7/b73d0697ff5e5aae013daa58360b2d79f177e8afe9aab1475d7aae0a1f18a84f.png" alt="VT100 cursor blink" width="240"> <img src="../media/b7/b73d0697ff5e5aae013daa58360b2d79f177e8afe9aab1475d7aae0a1f18a84f.png" alt="VT100 cursor blink" width="240"> <img src="../media/7c/7c0214d8241b0b93f48d072f2d1e007fe18bacb4a4023a8528c39912ad1b7c29.png" alt="VT100 cursor blink" width="240">

Screen measurements for test no-parameter <img src="../media/23/23da351521b90618b5e920f3f0d91a84328322a3e2ae6687c08338256b84d8b7.png" alt="VT100 character reference" width="240"> <img src="../media/23/23da351521b90618b5e920f3f0d91a84328322a3e2ae6687c08338256b84d8b7.png" alt="VT100 character reference" width="240"> <img src="../media/fb/fb28a9d670f5dcd608fc109a50d9d0aa52bb290b7b84c98848b082aacc20f5c2.png" alt="VT100 character reference" width="240"> <img src="../media/23/23da351521b90618b5e920f3f0d91a84328322a3e2ae6687c08338256b84d8b7.png" alt="VT100 character reference" width="240"> <img src="../media/23/23da351521b90618b5e920f3f0d91a84328322a3e2ae6687c08338256b84d8b7.png" alt="VT100 character reference" width="240"> <img src="../media/fb/fb28a9d670f5dcd608fc109a50d9d0aa52bb290b7b84c98848b082aacc20f5c2.png" alt="VT100 character reference" width="240"> <img src="../media/73/7386176b56397d680cdfc4d1ef749d7c79d583379db868c60c29bd6700e78276.png" alt="VT100 cursor blink" width="240"> <img src="../media/73/7386176b56397d680cdfc4d1ef749d7c79d583379db868c60c29bd6700e78276.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e7c2383ffd3dd38a1d435246e2be33ea02153ae28c139e99316a85e05f3b9bb.png" alt="VT100 cursor blink" width="240"> <img src="../media/73/7386176b56397d680cdfc4d1ef749d7c79d583379db868c60c29bd6700e78276.png" alt="VT100 cursor blink" width="240"> <img src="../media/73/7386176b56397d680cdfc4d1ef749d7c79d583379db868c60c29bd6700e78276.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e7c2383ffd3dd38a1d435246e2be33ea02153ae28c139e99316a85e05f3b9bb.png" alt="VT100 cursor blink" width="240"> <img src="../media/6d/6de846afff20904623841a703045684345676e189e1f32c3671237eb9ae8f58c.png" alt="VT100 cursor blink" width="240"> <img src="../media/6d/6de846afff20904623841a703045684345676e189e1f32c3671237eb9ae8f58c.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e7c2383ffd3dd38a1d435246e2be33ea02153ae28c139e99316a85e05f3b9bb.png" alt="VT100 cursor blink" width="240"> <img src="../media/6d/6de846afff20904623841a703045684345676e189e1f32c3671237eb9ae8f58c.png" alt="VT100 cursor blink" width="240"> <img src="../media/6d/6de846afff20904623841a703045684345676e189e1f32c3671237eb9ae8f58c.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e7c2383ffd3dd38a1d435246e2be33ea02153ae28c139e99316a85e05f3b9bb.png" alt="VT100 cursor blink" width="240">

Screen measurements for test zero-parameter <img src="../media/f6/f6470cd503e755999fd932ec7d1182039e5c562f389011147d4def09002dc30e.png" alt="VT100 character reference" width="240"> <img src="../media/f6/f6470cd503e755999fd932ec7d1182039e5c562f389011147d4def09002dc30e.png" alt="VT100 character reference" width="240"> <img src="../media/71/719b3a3163cd72dc7529249a337292dea860c48d85d6fc7854c13ff25c66dc42.png" alt="VT100 character reference" width="240"> <img src="../media/f6/f6470cd503e755999fd932ec7d1182039e5c562f389011147d4def09002dc30e.png" alt="VT100 character reference" width="240"> <img src="../media/f6/f6470cd503e755999fd932ec7d1182039e5c562f389011147d4def09002dc30e.png" alt="VT100 character reference" width="240"> <img src="../media/71/719b3a3163cd72dc7529249a337292dea860c48d85d6fc7854c13ff25c66dc42.png" alt="VT100 character reference" width="240"> <img src="../media/73/7386176b56397d680cdfc4d1ef749d7c79d583379db868c60c29bd6700e78276.png" alt="VT100 cursor blink" width="240"> <img src="../media/73/7386176b56397d680cdfc4d1ef749d7c79d583379db868c60c29bd6700e78276.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e7c2383ffd3dd38a1d435246e2be33ea02153ae28c139e99316a85e05f3b9bb.png" alt="VT100 cursor blink" width="240"> <img src="../media/73/7386176b56397d680cdfc4d1ef749d7c79d583379db868c60c29bd6700e78276.png" alt="VT100 cursor blink" width="240"> <img src="../media/73/7386176b56397d680cdfc4d1ef749d7c79d583379db868c60c29bd6700e78276.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e7c2383ffd3dd38a1d435246e2be33ea02153ae28c139e99316a85e05f3b9bb.png" alt="VT100 cursor blink" width="240"> <img src="../media/6d/6de846afff20904623841a703045684345676e189e1f32c3671237eb9ae8f58c.png" alt="VT100 cursor blink" width="240"> <img src="../media/6d/6de846afff20904623841a703045684345676e189e1f32c3671237eb9ae8f58c.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e7c2383ffd3dd38a1d435246e2be33ea02153ae28c139e99316a85e05f3b9bb.png" alt="VT100 cursor blink" width="240"> <img src="../media/6d/6de846afff20904623841a703045684345676e189e1f32c3671237eb9ae8f58c.png" alt="VT100 cursor blink" width="240"> <img src="../media/6d/6de846afff20904623841a703045684345676e189e1f32c3671237eb9ae8f58c.png" alt="VT100 cursor blink" width="240"> <img src="../media/6e/6e7c2383ffd3dd38a1d435246e2be33ea02153ae28c139e99316a85e05f3b9bb.png" alt="VT100 cursor blink" width="240">

**What went wrong**

- Test *demo*: expected the cell at row 6, column 11 to hold “A”; the cell at row 6, column 11 held “A”
- Test *no-parameter*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”
- Test *zero-parameter*: expected the cell at row 5, column 10 to hold “A”; the cell at row 5, column 10 held “A”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ❌, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ❌, `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T181043Z-8cbd`, primary cold run of a paired acquisition, recorded 2026-12-22T18:10:43Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-cancel-codes-clear-one-rendition"></a>

## ❌ Switching one text style off

A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over.

**What you should see:** Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain.

![Switching one text style off on Genuine VT100 firmware (emulated) (test demo)](../media/65/656d1af1b111db4778321b6cd52298fb62be46b01b4e37bc5dfea8bfbb754988.gif)

*No change seen during 4.1 seconds (target region).*

Screen measurements for test code-22 <img src="../media/f4/f45fc725d75df54bf09a697bc889752a8845ad311c27202087baf45c411abe27.png" alt="VT100 character reference" width="240"> <img src="../media/f4/f45fc725d75df54bf09a697bc889752a8845ad311c27202087baf45c411abe27.png" alt="VT100 character reference" width="240"> <img src="../media/a1/a10278f32772da0a3e18a5b3dba205f9f22639b9117a37ca5cb5a9797dd14e67.png" alt="VT100 character reference" width="240"> <img src="../media/f4/f45fc725d75df54bf09a697bc889752a8845ad311c27202087baf45c411abe27.png" alt="VT100 character reference" width="240"> <img src="../media/f4/f45fc725d75df54bf09a697bc889752a8845ad311c27202087baf45c411abe27.png" alt="VT100 character reference" width="240"> <img src="../media/a1/a10278f32772da0a3e18a5b3dba205f9f22639b9117a37ca5cb5a9797dd14e67.png" alt="VT100 character reference" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240">

Screen measurements for test code-24 <img src="../media/74/74a4a5fe8a70660e2692690739bf5bf305e2ebd609b6242e7a9ea85143430fa9.png" alt="VT100 character reference" width="240"> <img src="../media/74/74a4a5fe8a70660e2692690739bf5bf305e2ebd609b6242e7a9ea85143430fa9.png" alt="VT100 character reference" width="240"> <img src="../media/a0/a0d641445c424cfbf6bd8d72f9263ea00ea5528a4756e76bb98b18a74d96c5f1.png" alt="VT100 character reference" width="240"> <img src="../media/74/74a4a5fe8a70660e2692690739bf5bf305e2ebd609b6242e7a9ea85143430fa9.png" alt="VT100 character reference" width="240"> <img src="../media/74/74a4a5fe8a70660e2692690739bf5bf305e2ebd609b6242e7a9ea85143430fa9.png" alt="VT100 character reference" width="240"> <img src="../media/a0/a0d641445c424cfbf6bd8d72f9263ea00ea5528a4756e76bb98b18a74d96c5f1.png" alt="VT100 character reference" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240">

Screen measurements for test code-25 <img src="../media/bc/bc83d92bccae2796a8c93e40064bd82cb8008e0ad724d07b0d74ad3ac1e198c2.png" alt="VT100 character reference" width="240"> <img src="../media/bc/bc83d92bccae2796a8c93e40064bd82cb8008e0ad724d07b0d74ad3ac1e198c2.png" alt="VT100 character reference" width="240"> <img src="../media/12/12202012d828f5348a3ded2a7cda91bc804f33473bf178f5f6b4842022c6a316.png" alt="VT100 character reference" width="240"> <img src="../media/bc/bc83d92bccae2796a8c93e40064bd82cb8008e0ad724d07b0d74ad3ac1e198c2.png" alt="VT100 character reference" width="240"> <img src="../media/bc/bc83d92bccae2796a8c93e40064bd82cb8008e0ad724d07b0d74ad3ac1e198c2.png" alt="VT100 character reference" width="240"> <img src="../media/12/12202012d828f5348a3ded2a7cda91bc804f33473bf178f5f6b4842022c6a316.png" alt="VT100 character reference" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240">

Screen measurements for test code-27 <img src="../media/a2/a218a7e837ba18c3a589444950aba20cf9e333b8159a86e6918cae3802f69abd.png" alt="VT100 character reference" width="240"> <img src="../media/a2/a218a7e837ba18c3a589444950aba20cf9e333b8159a86e6918cae3802f69abd.png" alt="VT100 character reference" width="240"> <img src="../media/82/82118ab6e7779bbab2075ceafbe2dc206193b0f97bbac6ed63ce046a4423eb35.png" alt="VT100 character reference" width="240"> <img src="../media/a2/a218a7e837ba18c3a589444950aba20cf9e333b8159a86e6918cae3802f69abd.png" alt="VT100 character reference" width="240"> <img src="../media/a2/a218a7e837ba18c3a589444950aba20cf9e333b8159a86e6918cae3802f69abd.png" alt="VT100 character reference" width="240"> <img src="../media/82/82118ab6e7779bbab2075ceafbe2dc206193b0f97bbac6ed63ce046a4423eb35.png" alt="VT100 character reference" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/71/7114ae16ac4202efbdd6164e52ceb33d5c8d6451ef674a2c082ca29cc1dac8f5.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/b4/b4c22236a7191232275686fa7290481fa2c8698842d0ec0a49b356d749269256.png" alt="VT100 cursor blink" width="240"> <img src="../media/a3/a364245b557b500b28bd07e80f90060db38a28e375f3a26cec65c7d41f2e6b8f.png" alt="VT100 cursor blink" width="240">

Screen measurements for test demo <img src="../media/71/713e2e858dbddb2952a7610ea152d54849f5a5245a4f1a5ca25c0f1516899e63.png" alt="VT100 character reference" width="240"> <img src="../media/71/713e2e858dbddb2952a7610ea152d54849f5a5245a4f1a5ca25c0f1516899e63.png" alt="VT100 character reference" width="240"> <img src="../media/38/38953b1e489b932c9577cbdb442579e2c10b95f5e519031b39eb52d9f8a57911.png" alt="VT100 character reference" width="240"> <img src="../media/71/713e2e858dbddb2952a7610ea152d54849f5a5245a4f1a5ca25c0f1516899e63.png" alt="VT100 character reference" width="240"> <img src="../media/71/713e2e858dbddb2952a7610ea152d54849f5a5245a4f1a5ca25c0f1516899e63.png" alt="VT100 character reference" width="240"> <img src="../media/38/38953b1e489b932c9577cbdb442579e2c10b95f5e519031b39eb52d9f8a57911.png" alt="VT100 character reference" width="240"> <img src="../media/a6/a6d381f0466cda3fb63ec3be5788d0c596cb229ad18ad9676eb4e2a4467003b4.png" alt="VT100 cursor blink" width="240"> <img src="../media/a6/a6d381f0466cda3fb63ec3be5788d0c596cb229ad18ad9676eb4e2a4467003b4.png" alt="VT100 cursor blink" width="240"> <img src="../media/5d/5d971a03a112e3a7789f45c05f4171fb4121c154f958e0970a47bcbf94732249.png" alt="VT100 cursor blink" width="240"> <img src="../media/a6/a6d381f0466cda3fb63ec3be5788d0c596cb229ad18ad9676eb4e2a4467003b4.png" alt="VT100 cursor blink" width="240"> <img src="../media/a6/a6d381f0466cda3fb63ec3be5788d0c596cb229ad18ad9676eb4e2a4467003b4.png" alt="VT100 cursor blink" width="240"> <img src="../media/5d/5d971a03a112e3a7789f45c05f4171fb4121c154f958e0970a47bcbf94732249.png" alt="VT100 cursor blink" width="240"> <img src="../media/f2/f2921910ac3f889c1702e28c4cd2c0d5e9e4489358d3017851abd0be9afce55b.png" alt="VT100 cursor blink" width="240"> <img src="../media/f2/f2921910ac3f889c1702e28c4cd2c0d5e9e4489358d3017851abd0be9afce55b.png" alt="VT100 cursor blink" width="240"> <img src="../media/5d/5d971a03a112e3a7789f45c05f4171fb4121c154f958e0970a47bcbf94732249.png" alt="VT100 cursor blink" width="240"> <img src="../media/f2/f2921910ac3f889c1702e28c4cd2c0d5e9e4489358d3017851abd0be9afce55b.png" alt="VT100 cursor blink" width="240"> <img src="../media/f2/f2921910ac3f889c1702e28c4cd2c0d5e9e4489358d3017851abd0be9afce55b.png" alt="VT100 cursor blink" width="240"> <img src="../media/5d/5d971a03a112e3a7789f45c05f4171fb4121c154f958e0970a47bcbf94732249.png" alt="VT100 cursor blink" width="240">

**What went wrong**

- Test *code-22*: expected the cell at row 5, column 10 to hold “X”; the cell at row 5, column 10 held “X”
- Test *code-24*: expected the cell at row 5, column 10 to hold “X”; the cell at row 5, column 10 held “X”
- Test *code-25*: expected the cell at row 5, column 10 to hold “X”; the cell at row 5, column 10 held “X”
- Test *code-27*: expected the cell at row 5, column 10 to hold “X”; the cell at row 5, column 10 held “X”
- Test *demo*: expected the cell at row 5, column 50 to hold “A”; the cell at row 5, column 50 held “A”; expected the cell at row 5, column 57 to hold “N”; the cell at row 5, column 57 held “N”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)

<sub>`ecma-48/sgr/sgr-cancel-codes-clear-one-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22` ❌, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24` ❌, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25` ❌, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27` ❌, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T180245Z-9771`, primary cold run of a paired acquisition, recorded 2026-12-22T18:02:45Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `522984d68f38caf1e3dcc72133323208f7bf35da`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment b2054469e497e57f1b5adcf920e5ce0d02177a00964d3f22a4907a19c8cbcee5.
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo`: Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen checksum (DECRQCRA) read through the terminal's own screen copy; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on Genuine VT100 firmware (emulated) (test demo)](../media/97/97c559183eadc9e454a25b8eb00b18011adc171099f119be4600fbecbf587237.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status verified · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T143352Z-ce6f`, single session with resets between cases, recorded 2026-12-19T14:33:52Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

## ✅ Removing one tab stop

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop on Genuine VT100 firmware (emulated) (test demo)](../media/c0/c01c5c5c729f84cf18e88ea10e593a0c1b88c6ef5ca3095a893a37c60437cfaf.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

<sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor` · status verified · tests `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#zero-parameter` ✅, `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-no-parameter-means-zero"></a>

## ✅ Removing one tab stop with the short form

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop with the short form on Genuine VT100 firmware (emulated) (test demo)](../media/8f/8f64b3caa44872225b7e005733ea0ea50c791e4f3d451d7a2d4b8e729ccec62e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

<sub>`ecma-48/tabs/tbc-no-parameter-means-zero` · status verified · tests `ecma-48/tabs/tbc-no-parameter-means-zero#no-parameter` ✅, `ecma-48/tabs/tbc-no-parameter-means-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on Genuine VT100 firmware (emulated) (test demo)](../media/05/055d092de2546427ab209eac25e96b28a61596858374019b365021f1029bdf18.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status verified · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T041531Z-2a1a`, primary cold run of a paired acquisition, recorded 2026-12-03T04:15:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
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
| ecma-48 | 56% (28/50) | 98.0% (50/51) | 51 | 28 | 22 | 0 | 0 | 1 | 0 | 0 |
| ecma-48 (own) | 56% (28/50) | 98.0% (50/51) | 51 | 28 | 22 | 0 | 0 | 1 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-48 | 100% (21/21) | 100% (21/21) | 21 | 21 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | 100% (21/21) | 100% (21/21) | 21 | 21 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T181043Z-8cbd`: primary cold run of a paired acquisition · no level limit · 6 behaviours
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
- Run `2026-12-22T180245Z-9771`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-12-22T164839Z-61bd`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- Run `2026-12-19T153350Z-b409`: single session with resets between cases · no level limit · 15 behaviours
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
- Run `2026-12-19T143352Z-ce6f`: single session with resets between cases · no level limit · 10 behaviours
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
- Run `2026-12-19T110510Z-e6c0`: single session with resets between cases · no level limit · 1 behaviour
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
- Run `2026-12-19T100805Z-9678`: single session with resets between cases · no level limit · 4 behaviours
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
- Run `2026-12-03T041531Z-2a1a`: primary cold run of a paired acquisition · no level limit · 18 behaviours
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

</details>
