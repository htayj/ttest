# How Alacritty in an isolated X11 window did against ECMA-48 Control Functions for Coded Character Sets (5th edition)

Alacritty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 51 behaviours: 30 pass, 21 unobservable. Of the unobservable ones: 21 not checked yet.

<sub>Verification of the rules themselves: 21 verified; 30 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `alacritty` 0.17.0 · standard `ecma-48`</sub>

Scope: cross-check only; this terminal does not declare this claim.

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
| ✅ pass | [Jumping the cursor to a column on the same row](#ecma-48-cursor-cha-moves-cursor-to-column) | A program can move the cursor to a given column while it stays on the same row. |
| ✅ pass | [Jumping the cursor to a column on the same row (second form)](#ecma-48-cursor-hpa-moves-cursor-to-column) | The standard has a second code that also moves the cursor to a given column on the same row. |
| ✅ pass | [Jumping the cursor to a row in the same column](#ecma-48-cursor-vpa-moves-cursor-to-line) | A program can move the cursor to a given row while it stays in the same column. |
| ✅ pass | [Moving the cursor to the start of a later row](#ecma-48-cursor-cnl-moves-to-start-of-later-line) | A program can move the cursor down a given number of rows and back to the left edge in one step. |
| ✅ pass | [Moving the cursor to the start of an earlier row](#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | A program can move the cursor up a given number of rows and back to the left edge in one step. |
| ✅ pass | [Moving the cursor right (second form)](#ecma-48-cursor-hpr-moves-cursor-right) | The standard has a second code for moving the cursor a given number of columns to the right on the same row. |
| ✅ pass | [Moving the cursor down (second form)](#ecma-48-cursor-vpr-moves-cursor-down) | The standard has a second code for moving the cursor down a given number of rows in the same column. |
| ✅ pass | [Jumping forward several tab stops at once](#ecma-48-cursor-cht-moves-to-later-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter. |
| ✅ pass | [Jumping back to an earlier tab stop](#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter. |
| ❔ not checked yet | [Opening a gap in a row](#ecma-48-edit-ich-inserts-blank-characters) | A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Deleting characters from a row](#ecma-48-edit-dch-deletes-characters) | A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Inserting blank rows](#ecma-48-edit-il-inserts-blank-lines) | A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Deleting rows](#ecma-48-edit-dl-deletes-lines) | A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Typing in insert mode](#ecma-48-edit-irm-inserts-written-characters) | A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Erasing from the cursor to the end of the screen](#ecma-48-erase-ed-zero-erases-to-end-of-screen) | A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Erasing from the top of the screen to the cursor](#ecma-48-erase-ed-one-erases-from-start-of-screen) | A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Clearing the whole screen](#ecma-48-erase-ed-two-erases-whole-screen) | A program can wipe the entire screen in one step.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Erasing from the cursor to the end of the row](#ecma-48-erase-el-zero-erases-to-end-of-line) | A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Erasing from the start of the row to the cursor](#ecma-48-erase-el-one-erases-from-start-of-line) | A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Erasing the whole row](#ecma-48-erase-el-two-erases-whole-line) | A program can wipe the entire row the cursor is on without touching any other row.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Blanking out a few characters](#ecma-48-erase-ech-erases-characters-at-cursor) | A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row.<br>*The test could not read the screen to check this.* |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Asking the terminal what kind of device it is](#ecma-48-reports-da-request-answered) | A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. |
| ✅ pass | [Asking the terminal whether it is working](#ecma-48-reports-dsr-five-answered-with-status) | A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". |
| ❔ not checked yet | [Scrolling the screen content up](#ecma-48-scroll-su-moves-content-up) | A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Scrolling the screen content down](#ecma-48-scroll-sd-moves-content-down) | A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top.<br>*The test could not read the screen to check this.* |
| ❔ not checked yet | [Scrolling the content leaves the cursor where it was](#ecma-48-scroll-su-sd-leave-cursor-in-place) | When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it.<br>*It relies on “Scrolling the screen content up”, which has not been decided on this terminal yet.* |
| ✅ pass | [Going to the start of the next row in one step](#ecma-48-scroll-nel-moves-to-start-of-next-line) | A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. |
| ✅ pass | [Stepping the cursor up one row](#ecma-48-scroll-ri-moves-cursor-up-one-line) | A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. |
| ❔ not checked yet | [Bold text](#ecma-48-sgr-sgr-one-selects-bold) | A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [Underlined text](#ecma-48-sgr-sgr-four-selects-underline) | A program can switch on underlining for whatever it writes next, until it switches it off again.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text.<br>*The test could not read the screen attributes this check needs.* |
| ❔ not checked yet | [Switching one text style off](#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | A program can switch off just one style, such as underline, while keeping the others, such as bold.<br>*The test could not read the screen attributes this check needs.* |
| ✅ pass | [Setting a tab stop](#ecma-48-tabs-hts-sets-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. |
| ✅ pass | [Removing one tab stop](#ecma-48-tabs-tbc-zero-clears-stop-at-cursor) | A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. |
| ✅ pass | [Removing one tab stop with the short form](#ecma-48-tabs-tbc-no-parameter-means-zero) | When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. |
| ✅ pass | [Removing all tab stops](#ecma-48-tabs-tbc-three-clears-all-stops) | A program can remove every tab stop at once, so it can then set exactly the stops it wants. |

<a id="ecma-48-controls-bs-moves-back-one-position"></a>

## ✅ Moving back one character

In this left-to-right example, a backspace moves the cursor left without printing a character. A program can then replace the character it has just written.

**What you should see:** A covers the dot at row 8, column 19. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 19. If the move fails, the dot remains and A lands elsewhere.

![Moving back one character on Alacritty in an isolated X11 window (test demo)](../media/de/de74a1c32d09299a2a4311aa5ee78cba9817bf9819129e013edd05281dd45fb7.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/bs-moves-back-one-position/README.md)

<sub>`ecma-48/controls/bs-moves-back-one-position` · status verified · tests `ecma-48/controls/bs-moves-back-one-position#interior` ✅, `ecma-48/controls/bs-moves-back-one-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-cr-moves-to-line-home"></a>

## ✅ Returning to the start of a line

With the line starting at the left edge, a carriage return sends the cursor back there without moving down. It lets a program rewrite a progress message in place.

**What you should see:** A covers the dot at row 8, column 1. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 8, column 1. If the move fails, the dot remains and A lands elsewhere.

![Returning to the start of a line on Alacritty in an isolated X11 window (test demo)](../media/5c/5c369a5a02acb16ef58c0738663e3fee6fbc1854cf11b9dda64446a026a8757d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/cr-moves-to-line-home/README.md)

<sub>`ecma-48/controls/cr-moves-to-line-home` · status verified · tests `ecma-48/controls/cr-moves-to-line-home#interior` ✅, `ecma-48/controls/cr-moves-to-line-home#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-lf-moves-to-following-line"></a>

## ✅ Moving down without returning left

A line feed moves the cursor down a line while keeping its column. A program sends a separate carriage return when it also wants to go back to the left edge.

**What you should see:** A covers the dot at row 9, column 20. It was written after the control was sent from row 8, column 20. The reported position above the drawing agrees with row 9, column 20. If the move fails, the dot remains and A lands elsewhere.

![Moving down without returning left on Alacritty in an isolated X11 window (test demo)](../media/34/34c6df52cc2cd801e2f8395f1974c5fa38bfb30a9796a3788fa289b4a27ab718.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/lf-moves-to-following-line/README.md)

<sub>`ecma-48/controls/lf-moves-to-following-line` · status verified · tests `ecma-48/controls/lf-moves-to-following-line#interior` ✅, `ecma-48/controls/lf-moves-to-following-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-vt-preserves-character-position"></a>

## ✅ Keeping the column during a vertical tab

This old printer control asks for the next line tabulation stop. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a vertical tab on Alacritty in an isolated X11 window (test demo)](../media/3d/3d25445d7fc91bb2e3685a121603711a1524f2930c7676eb42f24465af7872ca.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/vt-preserves-character-position/README.md)

<sub>`ecma-48/controls/vt-preserves-character-position` · status verified · tests `ecma-48/controls/vt-preserves-character-position#column` ✅, `ecma-48/controls/vt-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-controls-ff-preserves-character-position"></a>

## ✅ Keeping the column during a form feed

This old printer control asks for the page home line of the next form or page. The character position across the line stays the same. Here only that sideways position is checked, not where the terminal moves vertically. DEC terminals instead move down just one row.

**What you should see:** On this DEC reference, A is on row 9 in the column marked by the two vertical bars. The terminal reply below the drawing ends in 20 R, reporting column 20. Only the column is scored; no particular row is required. A wrong column puts A out of line with the bars; the reply then also reports a column other than 20.

![Keeping the column during a form feed on Alacritty in an isolated X11 window (test demo)](../media/2c/2c668239b9dcb4b5768d8bffcf45ea222bbbc5438e9c70cef337119f19d8371f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/controls/ff-preserves-character-position/README.md)

<sub>`ecma-48/controls/ff-preserves-character-position` · status verified · tests `ecma-48/controls/ff-preserves-character-position#column` ✅, `ecma-48/controls/ff-preserves-character-position#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on Alacritty in an isolated X11 window (test demo)](../media/ec/ec09d10d0b4dd28b27773408698d38e6578c24b2037ad9ee832bfb3ff7d95dce.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cup-default-parameters"></a>

## ✅ Leaving out the row or column of a cursor jump

When a program leaves a number out of a cursor jump, the terminal uses 1 in its place: with no numbers at all the cursor goes to the top-left corner, and with no column it goes to column 1. Programs and terminal libraries send these short forms all the time, for example to return to the top-left corner before redrawing the screen.

**What you should see:** On the top row the letters A and B sit in columns 1 and 7, each covering the dot that marked its place, and the letters C and D sit at the start of rows 10 and 12, covering their dots. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When a missing number is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![Leaving out the row or column of a cursor jump on Alacritty in an isolated X11 window (test demo)](../media/d2/d27f571384af6c3eee86d48e2dd76f7b0980ae34ccff73c59b9feccdc3e6b053.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup-default-parameters/README.md)

<sub>`ecma-48/cursor/cup-default-parameters` · status verified · tests `ecma-48/cursor/cup-default-parameters#no-parameters` ✅, `ecma-48/cursor/cup-default-parameters#empty-line` ✅, `ecma-48/cursor/cup-default-parameters#empty-column` ✅, `ecma-48/cursor/cup-default-parameters#trailing-column-omitted` ✅, `ecma-48/cursor/cup-default-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuu-moves-cursor-up"></a>

## ✅ Moving the cursor up

A program can move the cursor up a given number of rows while it stays in the same column. Editors use it to step back to an earlier line, and progress displays use it to go back up and redraw what they printed before.

**What you should see:** Two letters were written after moving the cursor up from row 20: A, moved up 5 rows, covers the dot in row 15, and B, moved up with no number given (meaning 1 row), covers the dot in row 19. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor up on Alacritty in an isolated X11 window (test demo)](../media/be/be3627ac6562c2f57c44feac3946de44f869fa517cc76d14eb605bacfb83c67f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuu-moves-cursor-up/README.md)

<sub>`ecma-48/cursor/cuu-moves-cursor-up` · status verified · tests `ecma-48/cursor/cuu-moves-cursor-up#by-count` ✅, `ecma-48/cursor/cuu-moves-cursor-up#no-parameter` ✅, `ecma-48/cursor/cuu-moves-cursor-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cud-moves-cursor-down"></a>

## ✅ Moving the cursor down

A program can move the cursor down a given number of rows while it stays in the same column. Programs use it to step to a later line without printing anything and without going back to the start of the line.

**What you should see:** Two letters were written after moving the cursor down from row 8: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row, and the answer names a different row.

![Moving the cursor down on Alacritty in an isolated X11 window (test demo)](../media/55/5589b1533fe5c66e7d4fdc82240ff25dfa85c67e060ac84a4b0c2e4e3e98e07d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cud-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/cud-moves-cursor-down` · status verified · tests `ecma-48/cursor/cud-moves-cursor-down#by-count` ✅, `ecma-48/cursor/cud-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/cud-moves-cursor-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cuf-moves-cursor-right"></a>

## ✅ Moving the cursor right

A program can move the cursor a given number of columns to the right on the same row without printing anything, so whatever is already on the screen there stays untouched. Programs use it to skip over text they do not want to rewrite.

**What you should see:** On row 8, A was written after moving 20 columns right from the bar in column 10 and covers the dot in column 30. On row 12, B was written after moving right with no number given (meaning 1 column) from the bar in column 10 and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right on Alacritty in an isolated X11 window (test demo)](../media/e9/e9c9b86e8b32046743d55912283d183b5db1d3bb8cb6b062f3a34252c4f0d09d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cuf-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/cuf-moves-cursor-right` · status verified · tests `ecma-48/cursor/cuf-moves-cursor-right#by-count` ✅, `ecma-48/cursor/cuf-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/cuf-moves-cursor-right#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cub-moves-cursor-left"></a>

## ✅ Moving the cursor left

A program can move the cursor a given number of columns to the left on the same row. Line editors in shells use it when you press the left arrow key or delete characters, to put the cursor back over text already shown.

**What you should see:** On row 8, A was written after moving 20 columns left from the bar in column 50 and covers the dot in column 30. On row 12, B was written after moving left with no number given (meaning 1 column) from the bar in column 50 and covers the dot just before the bar. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor left on Alacritty in an isolated X11 window (test demo)](../media/45/4596c323998b1f22c4570669df6a9d69dd09ba16a0b7d8c1c51a200e721d14c8.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cub-moves-cursor-left/README.md)

<sub>`ecma-48/cursor/cub-moves-cursor-left` · status verified · tests `ecma-48/cursor/cub-moves-cursor-left#by-count` ✅, `ecma-48/cursor/cub-moves-cursor-left#no-parameter` ✅, `ecma-48/cursor/cub-moves-cursor-left#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hvp-moves-cursor-to-line-and-column"></a>

## ✅ Jumping the cursor to a row and column (second form)

Besides the usual cursor jump, the standard has a second code that also moves the cursor straight to a given row and column. Older programs and some printers' drivers send this form, so a terminal has to understand both.

**What you should see:** Three letters were written after jumps with the second form: A, sent to row 8, column 40, covers the dot there; B, sent with only a row, 12, covers the dot at the start of row 12; C, sent with only a column, 79, covers the dot at the right end of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jumps go wrong, dots stay visible and the letters land somewhere else.

![Jumping the cursor to a row and column (second form) on Alacritty in an isolated X11 window (test demo)](../media/37/377b8cc547c78e7921b9d550f58b0cc63bdf887e80bf464c5ba1301e8c358e3a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hvp-moves-cursor-to-line-and-column/README.md)

<sub>`ecma-48/cursor/hvp-moves-cursor-to-line-and-column` · status verified · tests `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#positions` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#no-parameters` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#empty-line` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#column-omitted` ✅, `ecma-48/cursor/hvp-moves-cursor-to-line-and-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cha-moves-cursor-to-column"></a>

## ✅ Jumping the cursor to a column on the same row

A program can move the cursor to a given column while it stays on the same row. Programs that print tables or line up text in columns use it, because they know the column they want but not the row the cursor is on.

**What you should see:** On row 8, A was written after jumping from column 60 to column 30 and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60.

![Jumping the cursor to a column on the same row on Alacritty in an isolated X11 window (test demo)](../media/76/7675434f4bb1ebb3d583819f1be4dfeb57d9d7c2208bb68510f4a38c6861856e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cha-moves-cursor-to-column/README.md)

<sub>`ecma-48/cursor/cha-moves-cursor-to-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cha-moves-cursor-to-column#to-column` ✅, `ecma-48/cursor/cha-moves-cursor-to-column#no-parameter` ✅, `ecma-48/cursor/cha-moves-cursor-to-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hpa-moves-cursor-to-column"></a>

## ✅ Jumping the cursor to a column on the same row (second form)

The standard has a second code that also moves the cursor to a given column on the same row. Some programs and terminal libraries send this form instead of the first, so a terminal has to understand both.

**What you should see:** On row 8, A was written after jumping from column 60 to column 30 with the second form and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60.

![Jumping the cursor to a column on the same row (second form) on Alacritty in an isolated X11 window (test demo)](../media/6d/6dbfdb7fe89611cf30ccc3e4aef38c00574bfd72e22e5ed828a009ae6c01f411.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hpa-moves-cursor-to-column/README.md)

<sub>`ecma-48/cursor/hpa-moves-cursor-to-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/hpa-moves-cursor-to-column#to-column` ✅, `ecma-48/cursor/hpa-moves-cursor-to-column#no-parameter` ✅, `ecma-48/cursor/hpa-moves-cursor-to-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-vpa-moves-cursor-to-line"></a>

## ✅ Jumping the cursor to a row in the same column

A program can move the cursor to a given row while it stays in the same column. Programs that draw vertical bars or columns of figures use it to go to the right row without working out the column again.

**What you should see:** A was written after jumping from row 20 to row 15 in column 10 and covers the dot there. B was written after a jump with no number given (meaning row 1) from row 20, column 70, and covers the dot at the right of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still on row 20.

![Jumping the cursor to a row in the same column on Alacritty in an isolated X11 window (test demo)](../media/73/73225d73cd5920333fbe46ebb97ada7b105429c09f2b31c9d8dc6b50f7c3117f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/vpa-moves-cursor-to-line/README.md)

<sub>`ecma-48/cursor/vpa-moves-cursor-to-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/vpa-moves-cursor-to-line#to-line` ✅, `ecma-48/cursor/vpa-moves-cursor-to-line#no-parameter` ✅, `ecma-48/cursor/vpa-moves-cursor-to-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cnl-moves-to-start-of-later-line"></a>

## ✅ Moving the cursor to the start of a later row

A program can move the cursor down a given number of rows and back to the left edge in one step. It saves a program from sending two separate moves when it starts a new block of text further down.

**What you should see:** A was written after moving 3 rows down from row 5, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 12, column 40, and covers the dot at the start of row 13. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 1". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40.

![Moving the cursor to the start of a later row on Alacritty in an isolated X11 window (test demo)](../media/0d/0d00ff8e9076642ce5386cce6d7972701aed57878b5355d810db6f703d256b7d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cnl-moves-to-start-of-later-line/README.md)

<sub>`ecma-48/cursor/cnl-moves-to-start-of-later-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cnl-moves-to-start-of-later-line#by-count` ✅, `ecma-48/cursor/cnl-moves-to-start-of-later-line#no-parameter` ✅, `ecma-48/cursor/cnl-moves-to-start-of-later-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cpl-moves-to-start-of-earlier-line"></a>

## ✅ Moving the cursor to the start of an earlier row

A program can move the cursor up a given number of rows and back to the left edge in one step. Programs that redraw a few lines of status output use it to go back to the start of the first of those lines.

**What you should see:** A was written after moving 3 rows up from row 11, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 14, column 40, and covers the dot at the start of row 13. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 1". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40.

![Moving the cursor to the start of an earlier row on Alacritty in an isolated X11 window (test demo)](../media/c7/c7d50f589f2553cdb417b039e705a9b759ae5a3298bca11df4e0eae88ce54f47.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cpl-moves-to-start-of-earlier-line/README.md)

<sub>`ecma-48/cursor/cpl-moves-to-start-of-earlier-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#by-count` ✅, `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#no-parameter` ✅, `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hpr-moves-cursor-right"></a>

## ✅ Moving the cursor right (second form)

The standard has a second code for moving the cursor a given number of columns to the right on the same row. Some programs send it instead of the usual one, so a terminal has to understand both.

**What you should see:** On row 8, A was written after moving 20 columns right with the second form from the bar in column 10 and covers the dot in column 30. On row 12, B was written after the same move with no number given (meaning 1 column) and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right (second form) on Alacritty in an isolated X11 window (test demo)](../media/dd/dd175d435a29a8efeb09b2bfd7aed14a5fc96a4cf527d015b614306e30ffc776.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hpr-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/hpr-moves-cursor-right` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/hpr-moves-cursor-right#by-count` ✅, `ecma-48/cursor/hpr-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/hpr-moves-cursor-right#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-vpr-moves-cursor-down"></a>

## ✅ Moving the cursor down (second form)

The standard has a second code for moving the cursor down a given number of rows in the same column. Some programs send it instead of the usual one, so a terminal has to understand both.

**What you should see:** Two letters were written after moving down from row 8 with the second form: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row.

![Moving the cursor down (second form) on Alacritty in an isolated X11 window (test demo)](../media/d6/d63290e658f845db0f6556e4d0261bfbbc2ccd16fffa7ee556f36203b7221dca.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/vpr-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/vpr-moves-cursor-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/vpr-moves-cursor-down#by-count` ✅, `ecma-48/cursor/vpr-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/vpr-moves-cursor-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cht-moves-to-later-tab-stop"></a>

## ✅ Jumping forward several tab stops at once

Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor forward over a given number of them in one step, which helps programs that lay text out in tab-aligned columns skip empty columns.

**What you should see:** Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 3 stops forward from column 1 and covers the dot under the stop at column 30. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 1 and covers the dot under the stop at column 10. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands under another stop or at the left edge.

![Jumping forward several tab stops at once on Alacritty in an isolated X11 window (test demo)](../media/cc/cca43a288fed6717885cf18de4b7d2f5f356b21eadea7ebaf67f9f53658566c8.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cht-moves-to-later-tab-stop/README.md)

<sub>`ecma-48/cursor/cht-moves-to-later-tab-stop` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cht-moves-to-later-tab-stop#by-count` ✅, `ecma-48/cursor/cht-moves-to-later-tab-stop#no-parameter` ✅, `ecma-48/cursor/cht-moves-to-later-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cbt-moves-to-earlier-tab-stop"></a>

## ✅ Jumping back to an earlier tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor backwards to an earlier stop, which form-filling programs use when you move back to the previous field with Shift+Tab.

**What you should see:** Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 2 stops back from column 55 and covers the dot under the stop at column 40. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 35 and covers the dot under the stop at column 30. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jump goes wrong, a dot stays visible and its letter lands under another stop or stays where the jump started.

![Jumping back to an earlier tab stop on Alacritty in an isolated X11 window (test demo)](../media/7d/7db20c9b0d44194955927656decd64da1887e03c476e6c119ad5278ee6ef05f1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cbt-moves-to-earlier-tab-stop/README.md)

<sub>`ecma-48/cursor/cbt-moves-to-earlier-tab-stop` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#by-count` ✅, `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#no-parameter` ✅, `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ❔ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on Alacritty in an isolated X11 window (test demo)](../media/05/059692cebd2776e1ccc28281bac97908372f2e51ea16c70f09be24254cae795f.png)

**Why this could not be scored**

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/ich-inserts-blank-characters#by-count` ❔, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ❔, `ecma-48/edit/ich-inserts-blank-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dch-deletes-characters"></a>

## ❔ Deleting characters from a row

A program can delete a given number of characters at the cursor, pulling the rest of the row left to close the gap. Editors and shells use it when you press Delete or Backspace in the middle of a line.

**What you should see:** The alphabet was written on the "Terminal's result" row and five characters were deleted starting at its letter J. That row now reads ABCDEFGHI followed directly by OPQRSTUVWXYZ, exactly like the "Correct result" row above it. When deletion fails the alphabet is complete; when the wrong number of characters goes, or the gap is not closed, the two rows no longer line up.

![Deleting characters from a row on Alacritty in an isolated X11 window (test demo)](../media/71/711a2dec84a4385a82b16bd18dc9f9689aa13d6eb91218ff21b4cd33d972e455.png)

**Why this could not be scored**

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/dch-deletes-characters/README.md)

<sub>`ecma-48/edit/dch-deletes-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dch-deletes-characters#by-count` ❔, `ecma-48/edit/dch-deletes-characters#no-parameter` ❔, `ecma-48/edit/dch-deletes-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/edit/dch-deletes-characters#by-count`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/dch-deletes-characters#no-parameter`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/dch-deletes-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-il-inserts-blank-lines"></a>

## ❔ Inserting blank rows

A program can open up a given number of empty rows at the cursor's row, pushing the rows below it down. Editors and mail readers use it to make room for new lines in the middle of the screen without redrawing everything below.

**What you should see:** Five numbered lines were written on rows 8 to 12 and two blank rows were inserted at row 10. Line 1 and line 2 stay on rows 8 and 9, rows 10 and 11 are empty, and lines 3, 4 and 5 now sit on rows 12, 13 and 14, each still saying the row it was written on. When insertion fails the five lines are still together on rows 8 to 12; when the wrong number of rows opens, the gap has a different height.

![Inserting blank rows on Alacritty in an isolated X11 window (test demo)](../media/0f/0fa6a65aedc090c7afba5895623388477df44898cdd66e3e5c5e998abe039756.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/il-inserts-blank-lines/README.md)

<sub>`ecma-48/edit/il-inserts-blank-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/il-inserts-blank-lines#by-count` ❔, `ecma-48/edit/il-inserts-blank-lines#no-parameter` ❔, `ecma-48/edit/il-inserts-blank-lines#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/edit/il-inserts-blank-lines#by-count`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/il-inserts-blank-lines#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/il-inserts-blank-lines#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-dl-deletes-lines"></a>

## ❔ Deleting rows

A program can delete a given number of rows starting at the cursor's row, pulling the rows below it up and leaving empty rows at the bottom. Editors and mail readers use it to remove lines from the middle of the screen without redrawing everything below.

**What you should see:** Seven numbered lines were written on rows 8 to 14 and two rows were deleted at row 10. Lines 1 and 2 stay on rows 8 and 9, lines 3 and 4 are gone, and lines 5, 6 and 7 now sit on rows 10, 11 and 12, each still saying the row it was written on; rows 13 and 14 are empty. When deletion fails, lines 3 and 4 are still there; when the wrong number of rows goes, a different line follows line 2.

![Deleting rows on Alacritty in an isolated X11 window (test demo)](../media/82/824c09b5eae988fba4cbf1c7200fa0e6bb0a343994cdeae6af5ab2b74dbaa098.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/dl-deletes-lines/README.md)

<sub>`ecma-48/edit/dl-deletes-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/dl-deletes-lines#by-count` ❔, `ecma-48/edit/dl-deletes-lines#no-parameter` ❔, `ecma-48/edit/dl-deletes-lines#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/edit/dl-deletes-lines#by-count`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/dl-deletes-lines#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/edit/dl-deletes-lines#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-irm-inserts-written-characters"></a>

## ❔ Typing in insert mode

A terminal can be switched between overwriting text, like a typewriter, and inserting it, where whatever is under the cursor moves right to make room. Some editors and line editors switch insert mode on so that typing in the middle of a line does not destroy the rest of it.

**What you should see:** The alphabet was written on the "Terminal's result" row, insert mode was switched on, and the digits 123 were written at its letter K. That row now reads ABCDEFGHIJ123KLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. A terminal without insert mode writes the digits over K, L and M instead, so the row shows ABCDEFGHIJ123NOPQRSTUVWXYZ and is three letters short.

![Typing in insert mode on Alacritty in an isolated X11 window (test demo)](../media/5d/5d9797fc4df916be3784d9b3c59991f35e59a25bc81018b8939e12f9b754f9ec.png)

**Why this could not be scored**

- Test *insert*: the test could not read the screen to check this
- Test *reset-replaces*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/edit/irm-inserts-written-characters/README.md)

<sub>`ecma-48/edit/irm-inserts-written-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/irm-inserts-written-characters#insert` ❔, `ecma-48/edit/irm-inserts-written-characters#reset-replaces` ❔, `ecma-48/edit/irm-inserts-written-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/edit/irm-inserts-written-characters#insert`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/irm-inserts-written-characters#reset-replaces`: no route: needs one of :grid, :checksum
- Note from test `ecma-48/edit/irm-inserts-written-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-zero-erases-to-end-of-screen"></a>

## ❔ Erasing from the cursor to the end of the screen

A program can wipe everything from the cursor position to the bottom of the screen in one step, including the character under the cursor, while everything before it stays. Full-screen programs use it to clear the rest of the screen before redrawing it.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from there to the end. Rows 5 and 6 are still full of E, row 7 keeps exactly 29 E (columns 1 to 29), and rows 8 and 9 are empty, as is everything below. When the erase fails, E is left after column 29 on row 7 or on rows 8 and 9; when it erases too much, rows 5 and 6 or the start of row 7 are missing letters.

![Erasing from the cursor to the end of the screen on Alacritty in an isolated X11 window (test demo)](../media/bf/bf7853bc384ee2210ab034f64ea4b98861ac441b7e35d380ced2abf1182aab47.png)

**Why this could not be scored**

- Test *no-parameter*: the test could not read the screen to check this
- Test *zero-parameter*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ed-zero-erases-to-end-of-screen/README.md)

<sub>`ecma-48/erase/ed-zero-erases-to-end-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter` ❔, `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter` ❔, `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#zero-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-zero-erases-to-end-of-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-one-erases-from-start-of-screen"></a>

## ❔ Erasing from the top of the screen to the cursor

A program can wipe everything from the top-left corner of the screen up to the cursor, including the character under the cursor, while everything after it stays. It is the mirror image of erasing to the end of the screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the screen was erased from the top down to that position; the explanations were written afterwards. Rows 5 and 6 are empty, row 7 starts with 30 blanks followed by 30 E, and rows 8 and 9 are still full of E. When the erase fails, E is left on rows 5 and 6 or in the first 30 columns of row 7; when it erases too much, letters are missing from column 31 on row 7 or from rows 8 and 9.

![Erasing from the top of the screen to the cursor on Alacritty in an isolated X11 window (test demo)](../media/04/04df1e753ac59756fc415e817d1b3597d2f460902d16fd24f8ba66de059a2151.png)

**Why this could not be scored**

- Test *erases-before*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ed-one-erases-from-start-of-screen/README.md)

<sub>`ecma-48/erase/ed-one-erases-from-start-of-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before` ❔, `ecma-48/erase/ed-one-erases-from-start-of-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#erases-before`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-one-erases-from-start-of-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ed-two-erases-whole-screen"></a>

## ❔ Clearing the whole screen

A program can wipe the entire screen in one step. This is what the clear command and full-screen programs do when they start, so that they draw on an empty screen.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and the whole screen was erased; the explanations were written afterwards. No E remains anywhere. When the erase fails or stops short, rows of E (or parts of them) are still visible.

![Clearing the whole screen on Alacritty in an isolated X11 window (test demo)](../media/1c/1c010490c1352d4b69600df07972f56380e3e51cbed155f7b6e62174fb1bd89d.png)

**Why this could not be scored**

- Test *erases-all*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ed-two-erases-whole-screen/README.md)

<sub>`ecma-48/erase/ed-two-erases-whole-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ed-two-erases-whole-screen#erases-all` ❔, `ecma-48/erase/ed-two-erases-whole-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#erases-all`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ed-two-erases-whole-screen#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-zero-erases-to-end-of-line"></a>

## ❔ Erasing from the cursor to the end of the row

A program can wipe the rest of the row from the cursor onwards, including the character under the cursor, without touching other rows. Shells and editors use it constantly to clear what is left of a line after rewriting its start.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from there to its end. Row 7 keeps exactly 29 E (columns 1 to 29); rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still runs to column 60; when it erases too much, other rows or the start of row 7 lose letters.

![Erasing from the cursor to the end of the row on Alacritty in an isolated X11 window (test demo)](../media/4f/4f1385fa3ae7d1caa410dfb489e6b36d89313f592bdda335335e5a8c21ed1833.png)

**Why this could not be scored**

- Test *no-parameter*: the test could not read the screen to check this
- Test *zero-parameter*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/el-zero-erases-to-end-of-line/README.md)

<sub>`ecma-48/erase/el-zero-erases-to-end-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter` ❔, `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter` ❔, `ecma-48/erase/el-zero-erases-to-end-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#zero-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-zero-erases-to-end-of-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-one-erases-from-start-of-line"></a>

## ❔ Erasing from the start of the row to the cursor

A program can wipe the start of the row up to the cursor, including the character under the cursor, while the rest of the row and the other rows stay. It is the mirror image of erasing to the end of the row.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that row was erased from its start to the cursor. Row 7 shows 30 blanks followed by 30 E; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still starts with E; when it erases too much, letters are missing after column 30 or from other rows.

![Erasing from the start of the row to the cursor on Alacritty in an isolated X11 window (test demo)](../media/a1/a1a9584bee49913759ce5a709e6984a584ed0cc216a58525dc5cf98d779a490f.png)

**Why this could not be scored**

- Test *erases-before*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/el-one-erases-from-start-of-line/README.md)

<sub>`ecma-48/erase/el-one-erases-from-start-of-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-one-erases-from-start-of-line#erases-before` ❔, `ecma-48/erase/el-one-erases-from-start-of-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#erases-before`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-one-erases-from-start-of-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-el-two-erases-whole-line"></a>

## ❔ Erasing the whole row

A program can wipe the entire row the cursor is on without touching any other row. Programs that update a status line or a progress bar in place use it to clear the old text first.

**What you should see:** Rows 5 to 9 were filled with the letter E, the cursor was put on row 7, column 30, and that whole row was erased. Row 7 is empty; rows 5, 6, 8 and 9 are still full of E. When the erase fails, row 7 still shows E (all of it, or one side of column 30); when it erases too much, other rows lose letters.

![Erasing the whole row on Alacritty in an isolated X11 window (test demo)](../media/94/94ca72ee25d10cb8f545d910ce7cbaa74c21aa950c23aa6c3bdc36278d8746b5.png)

**Why this could not be scored**

- Test *erases-line*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/el-two-erases-whole-line/README.md)

<sub>`ecma-48/erase/el-two-erases-whole-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/el-two-erases-whole-line#erases-line` ❔, `ecma-48/erase/el-two-erases-whole-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/erase/el-two-erases-whole-line#erases-line`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/el-two-erases-whole-line#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ech-erases-characters-at-cursor"></a>

## ❔ Blanking out a few characters

A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it.

**What you should see:** Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left.

![Blanking out a few characters on Alacritty in an isolated X11 window (test demo)](../media/f9/f9eb8e319fc9907cbcfed5996f58ac318a707a99afd888d49bc5b714cf6fdcc8.png)

**Why this could not be scored**

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/erase/ech-erases-characters-at-cursor/README.md)

<sub>`ecma-48/erase/ech-erases-characters-at-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ech-erases-characters-at-cursor#by-count` ❔, `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter` ❔, `ecma-48/erase/ech-erases-characters-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#by-count`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Alacritty in an isolated X11 window (test demo)](../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-da-request-answered"></a>

## ✅ Asking the terminal what kind of device it is

A program can ask the terminal to identify itself, and the terminal answers with a short coded reply describing what kind of device it is. Editors and terminal libraries use the answer to decide which features they can rely on, and some ask while starting up, so a terminal that never answers can leave them waiting.

**What you should see:** The terminal was asked to identify itself. The line "Terminal answered:" shows its reply character by character: ESC \[, possibly a mark such as ?, numbers separated by ; and a final c, for example ESC \[ ? 1 ; 0 c from a VT100 without options. "(no answer)", or a reply that does not end in c, means the terminal did not identify itself.

![Asking the terminal what kind of device it is on Alacritty in an isolated X11 window (test demo)](../media/3c/3cf5bf1d2360204b9018aa319a630004efea32ace72391fa6b062b8a7d3fd401.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/da-request-answered/README.md)

<sub>`ecma-48/reports/da-request-answered` · status verified · tests `ecma-48/reports/da-request-answered#no-parameter` ✅, `ecma-48/reports/da-request-answered#zero-parameter` ✅, `ecma-48/reports/da-request-answered#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-dsr-five-answered-with-status"></a>

## ✅ Asking the terminal whether it is working

A program can ask the terminal whether it is in working order, and the terminal answers with a short coded reply, normally meaning "ready, nothing wrong". Programs use it to check that a terminal is connected and responding before sending it more work.

**What you should see:** The terminal was asked whether it is working. The line "Terminal answered:" shows its reply character by character, normally ESC \[ 0 n, meaning ready with no malfunction. Replies with 1 or 2 mean busy and replies with 3 or 4 mean a malfunction; these are also valid answers. "(no answer)" means it never replied.

![Asking the terminal whether it is working on Alacritty in an isolated X11 window (test demo)](../media/01/01335776cee1b5ecd70cffeb726af17e616e337d00f85b103208b23cff1b4884.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/dsr-five-answered-with-status/README.md)

<sub>`ecma-48/reports/dsr-five-answered-with-status` · status verified · tests `ecma-48/reports/dsr-five-answered-with-status#answered` ✅, `ecma-48/reports/dsr-five-answered-with-status#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-moves-content-up"></a>

## ❔ Scrolling the screen content up

A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. Programs that show a scrolling log or chat in part of the screen use it to make room for new lines without moving the cursor.

**What you should see:** Four lines, each saying which row it was written on (rows 10, 12, 14 and 24), were written and the screen content was then moved up 3 rows. Each line now sits 3 rows higher, next to a marker on its right that names the row it is on: row 7, 9, 11 and 21. Rows 22 to 24 are new and empty. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll in the wrong direction or by the wrong amount leaves them next to blank space.

![Scrolling the screen content up on Alacritty in an isolated X11 window (test demo)](../media/8b/8b9040a43c35ba35e372aed7fa0b848d8ca05891e091eddfd0d72c4c642bced1.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/scroll/su-moves-content-up/README.md)

<sub>`ecma-48/scroll/su-moves-content-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-moves-content-up#by-count` ❔, `ecma-48/scroll/su-moves-content-up#no-parameter` ❔, `ecma-48/scroll/su-moves-content-up#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/scroll/su-moves-content-up#by-count`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/scroll/su-moves-content-up#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/scroll/su-moves-content-up#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-sd-moves-content-down"></a>

## ❔ Scrolling the screen content down

A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. Pagers and editors use it when you scroll back towards the start of a file, so that only the new top rows have to be drawn.

**What you should see:** Four lines, each saying which row it was written on (rows 5, 7, 9 and 23), were written and the screen content was then moved down 3 rows. The first three lines now sit 3 rows lower, next to markers on their right naming rows 8, 10 and 12; the line written on row 23 was pushed off the bottom and is gone. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll the wrong way or by the wrong amount leaves them next to blank space.

![Scrolling the screen content down on Alacritty in an isolated X11 window (test demo)](../media/18/18b4847c67b0e5af967e475fde35fead9294aedf5498a9bb21e034e4c702ce0d.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *by-count*: the test could not read the screen to check this
- Test *no-parameter*: the test could not read the screen to check this
- Test *demo*: the test could not read the screen to check this

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/scroll/sd-moves-content-down/README.md)

<sub>`ecma-48/scroll/sd-moves-content-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/sd-moves-content-down#by-count` ❔, `ecma-48/scroll/sd-moves-content-down#no-parameter` ❔, `ecma-48/scroll/sd-moves-content-down#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/scroll/sd-moves-content-down#by-count`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/scroll/sd-moves-content-down#no-parameter`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `ecma-48/scroll/sd-moves-content-down#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-sd-leave-cursor-in-place"></a>

## ❔ Scrolling the content leaves the cursor where it was

When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. Programs rely on this to keep writing at the place they expect after scrolling part of the display.

**What you should see:** The cursor was put on row 12, column 40, the content was moved up 5 rows, and the terminal was asked where the cursor is: the line "Terminal answered:" matches "Correct answer: row 12, column 40". Then the content was moved up 3 and down 3 rows and an X was written at the cursor; the X sits between the brackets, which were drawn afterwards around row 12, column 40. When the scroll drags the cursor along, the answer names another row and the X lands above or below the brackets.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Scrolling the screen content up”](#ecma-48-scroll-su-moves-content-up), which came out unobservable on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/ecma-48/scroll/su-sd-leave-cursor-in-place/README.md)

<sub>`ecma-48/scroll/su-sd-leave-cursor-in-place` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-up` ❔, `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-down` ❔, `ecma-48/scroll/su-sd-leave-cursor-in-place#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.

</details>

<a id="ecma-48-scroll-nel-moves-to-start-of-next-line"></a>

## ✅ Going to the start of the next row in one step

A program can move the cursor to the start of the next row with a single code, doing the work of a carriage return and a line feed together. Some systems end their lines with it instead of the usual pair of characters.

**What you should see:** A was written after one next-line step from row 5, column 40 and covers the dot at the start of row 6. B was written after two next-line steps from row 10, column 40 and covers the dot at the start of row 12. The line "Terminal answered:" matches the line above it, "Correct answer: row 6, column 1". When the step goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 40 or one row too far.

![Going to the start of the next row in one step on Alacritty in an isolated X11 window (test demo)](../media/61/6186d7496abd29f5d0f462877bbb9533160bad653c3c168ed0c016c8e17fabc1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/nel-moves-to-start-of-next-line/README.md)

<sub>`ecma-48/scroll/nel-moves-to-start-of-next-line` · status verified · tests `ecma-48/scroll/nel-moves-to-start-of-next-line#one-step` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#two-steps` ✅, `ecma-48/scroll/nel-moves-to-start-of-next-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-ri-moves-cursor-up-one-line"></a>

## ✅ Stepping the cursor up one row

A program can step the cursor up one row in the same column with a single code, the reverse of a line feed. Pagers and editors use it, together with its scrolling at the top of the screen, to show the line above when you scroll backwards.

**What you should see:** A was written after one step up from row 10, column 40 and covers the dot on row 9. B was written after three steps up from row 20, column 10 and covers the dot on row 17. The line "Terminal answered:" matches the line above it, "Correct answer: row 9, column 40". When the step goes wrong, a dot stays visible and its letter lands in another row or column.

![Stepping the cursor up one row on Alacritty in an isolated X11 window (test demo)](../media/ac/ac447e77c46e2bcdd6ee576f382cdfef04b721e5a619eab7e816f1ee301d1bfb.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/ri-moves-cursor-up-one-line/README.md)

<sub>`ecma-48/scroll/ri-moves-cursor-up-one-line` · status verified · tests `ecma-48/scroll/ri-moves-cursor-up-one-line#one-step` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#three-steps` ✅, `ecma-48/scroll/ri-moves-cursor-up-one-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ❔ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on Alacritty in an isolated X11 window (test demo)](../media/ce/ce172d2e41ea7ee57caaa76ca14cab8e4425054abc7ba76ab198a88e4cec9d60.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-bold*: the test could not read the screen attributes this check needs
- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ❔, `ecma-48/sgr/sgr-one-selects-bold#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ❔ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on Alacritty in an isolated X11 window (test demo)](../media/74/744326ebaf2650ee7b10c1a9b0a3f77affbc9b34848eb1bffe2dea81df8c5b0a.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-underline*: the test could not read the screen attributes this check needs
- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ❔, `ecma-48/sgr/sgr-four-selects-underline#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ❔ Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Blinking text on Alacritty in an isolated X11 window (test demo)](../media/3c/3cdba643c0f32734b28f6ef4f531f7d2a79b3a969e1b126debb5d0137056ddaf.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-blink*: the test could not read the screen attributes this check needs
- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ❔, `ecma-48/sgr/sgr-five-selects-blink#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ❔ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on Alacritty in an isolated X11 window (test demo)](../media/33/33965b2d758f8afd9714435411be407acbd676046eb8ca2d10f2582c6eca3baf.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *sets-negative-image*: the test could not read the screen attributes this check needs
- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ❔, `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ❔ Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Switching all text styles off at once on Alacritty in an isolated X11 window (test demo)](../media/d6/d67f45272ccc0dce8a3de1c0695a80f4ce6af7485f44d1b46d3479dd6572858b.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *zero-parameter*: the test could not read the screen attributes this check needs
- Test *no-parameter*: the test could not read the screen attributes this check needs
- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ❔, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ❔, `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-cancel-codes-clear-one-rendition"></a>

## ❔ Switching one text style off

A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over.

**What you should see:** Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain.

![Switching one text style off on Alacritty in an isolated X11 window (test demo)](../media/68/688a02f8cf7493d9e8c24dabdc2e7e1d505133d33898cb48c8a9801a96c1bf6f.gif)

*No change seen during 4.0 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *code-22*: the test could not read the screen attributes this check needs
- Test *code-24*: the test could not read the screen attributes this check needs
- Test *code-25*: the test could not read the screen attributes this check needs
- Test *code-27*: the test could not read the screen attributes this check needs
- Test *demo*: the test could not read the screen attributes this check needs

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)

<sub>`ecma-48/sgr/sgr-cancel-codes-clear-one-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22` ❔, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24` ❔, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25` ❔, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27` ❔, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27`: no route: needs one of :decrqss, :checksum
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo`: no route: needs one of :decrqss, :checksum
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on Alacritty in an isolated X11 window (test demo)](../media/ea/ea38b44adf96fea39eb3feb9db26dceea4f78367f40e1c91bd6ee9a6e388564f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status verified · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T145923Z-bb9a`, primary cold run of a paired acquisition, recorded 2026-12-17T14:59:23Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-zero-clears-stop-at-cursor"></a>

## ✅ Removing one tab stop

A program can remove the tab stop at the column where the cursor is, leaving all the other stops in place. Programs that change a table's layout use it to drop one column boundary without resetting the rest.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop on Alacritty in an isolated X11 window (test demo)](../media/15/158692a66b86ba033c081a0646a1a81f4b567d5055400b2ee6ec53bb9e894ee1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-zero-clears-stop-at-cursor/README.md)

<sub>`ecma-48/tabs/tbc-zero-clears-stop-at-cursor` · status verified · tests `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#zero-parameter` ✅, `ecma-48/tabs/tbc-zero-clears-stop-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-no-parameter-means-zero"></a>

## ✅ Removing one tab stop with the short form

When a program sends the code for removing tab stops without a number, the terminal must treat it as "remove the stop at the cursor" and leave all other stops alone. Terminal libraries usually send this short form, so getting the default wrong removes the wrong stops or none.

**What you should see:** Tab stops were set at columns 12, 30 and 51, marked v on row 6, and the one at column 30 was then removed with the short form, which gives no number (the x mark). On row 8, A and B were each written after one tab from column 1: A covers the dot at column 12 and B covers the dot at column 51; nothing lands on the x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 51", where the second tab ended. When the stop is not removed, B lands under the x at column 30 and the dot at column 51 stays visible.

![Removing one tab stop with the short form on Alacritty in an isolated X11 window (test demo)](../media/6e/6ec9fa7b4e0b8bd00c88cd615d3457fe4fb46aee3d36e54ccb0c6020419e5edf.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-no-parameter-means-zero/README.md)

<sub>`ecma-48/tabs/tbc-no-parameter-means-zero` · status verified · tests `ecma-48/tabs/tbc-no-parameter-means-zero#no-parameter` ✅, `ecma-48/tabs/tbc-no-parameter-means-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on Alacritty in an isolated X11 window (test demo)](../media/54/54d84f56e3475dcb19c99ab083355acab714cd10c36f7374248ad9a865e92872.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status verified · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-17T143938Z-a7c8`, primary cold run of a paired acquisition, recorded 2026-12-17T14:39:38Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `7509a3cdd0bc7b4434b60db481098e26f308e15e`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment eb57eefe97b3b9be91a37c1cf7d82c6a3c835c41cecdb000380275479ba1f8ff.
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
| ecma-48 | 100% (30/30) | 58.8% (30/51) | 51 | 30 | 0 | 0 | 0 | 21 | 0 | 0 |
| ecma-48 (own) | 100% (30/30) | 58.8% (30/51) | 51 | 30 | 0 | 0 | 0 | 21 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-48 | 100% (21/21) | 100% (21/21) | 21 | 21 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | 100% (21/21) | 100% (21/21) | 21 | 21 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

This scorecard collects the newest result recorded for each behaviour, so its results can come from different captures. What ttest asked the terminal, how it read the answers, and any DEC level limit belong to the capture that produced each result, not to the whole scorecard. Each behaviour's About this capture block describes its capture.

<details><summary>About these captures</summary>

- Run `2026-12-17T145923Z-bb9a`: primary cold run of a paired acquisition · no level limit · 27 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- Run `2026-12-17T143938Z-a7c8`: primary cold run of a paired acquisition · no level limit · 24 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.

</details>
