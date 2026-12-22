# How rxvt-unicode in an isolated X11 window did against ECMA-48 Control Functions for Coded Character Sets (5th edition)

rxvt-unicode running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 23 behaviours: 23 pass.

<sub>Verification of the rules themselves: 3 verified; 20 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `urxvt` 9.31 · standard `ecma-48`</sub>

Scope: declared claim.

This card covers 23 of the 51 behaviours in [ECMA-48 Control Functions for Coded Character Sets (5th edition)](../../library/README.md#ecma-48). The other 28 have not been run on rxvt-unicode in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Jumping the cursor to a column on the same row](#ecma-48-cursor-cha-moves-cursor-to-column) | A program can move the cursor to a given column while it stays on the same row. |
| ✅ pass | [Jumping the cursor to a column on the same row (second form)](#ecma-48-cursor-hpa-moves-cursor-to-column) | The standard has a second code that also moves the cursor to a given column on the same row. |
| ✅ pass | [Jumping the cursor to a row in the same column](#ecma-48-cursor-vpa-moves-cursor-to-line) | A program can move the cursor to a given row while it stays in the same column. |
| ✅ pass | [Moving the cursor to the start of a later row](#ecma-48-cursor-cnl-moves-to-start-of-later-line) | A program can move the cursor down a given number of rows and back to the left edge in one step. |
| ✅ pass | [Moving the cursor to the start of an earlier row](#ecma-48-cursor-cpl-moves-to-start-of-earlier-line) | A program can move the cursor up a given number of rows and back to the left edge in one step. |
| ✅ pass | [Moving the cursor right (second form)](#ecma-48-cursor-hpr-moves-cursor-right) | The standard has a second code for moving the cursor a given number of columns to the right on the same row. |
| ✅ pass | [Moving the cursor down (second form)](#ecma-48-cursor-vpr-moves-cursor-down) | The standard has a second code for moving the cursor down a given number of rows in the same column. |
| ✅ pass | [Jumping forward several tab stops at once](#ecma-48-cursor-cht-moves-to-later-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter. |
| ✅ pass | [Jumping back to an earlier tab stop](#ecma-48-cursor-cbt-moves-to-earlier-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter. |
| ✅ pass | [Opening a gap in a row](#ecma-48-edit-ich-inserts-blank-characters) | A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. |
| ✅ pass | [Blanking out a few characters](#ecma-48-erase-ech-erases-characters-at-cursor) | A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Scrolling the screen content up](#ecma-48-scroll-su-moves-content-up) | A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. |
| ✅ pass | [Scrolling the screen content down](#ecma-48-scroll-sd-moves-content-down) | A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. |
| ✅ pass | [Scrolling the content leaves the cursor where it was](#ecma-48-scroll-su-sd-leave-cursor-in-place) | When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. |
| ✅ pass | [Bold text](#ecma-48-sgr-sgr-one-selects-bold) | A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. |
| ✅ pass | [Underlined text](#ecma-48-sgr-sgr-four-selects-underline) | A program can switch on underlining for whatever it writes next, until it switches it off again. |
| ✅ pass (animation not verified) | [Blinking text](#ecma-48-sgr-sgr-five-selects-blink) | A program can make whatever it writes next blink, until it switches blinking off again. |
| ✅ pass | [Reverse-video text](#ecma-48-sgr-sgr-seven-selects-negative-image) | A program can swap the text and background colours for whatever it writes next, until it switches back. |
| ✅ pass (animation not verified) | [Switching all text styles off at once](#ecma-48-sgr-sgr-zero-cancels-all-renditions) | A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. |
| ✅ pass (animation not verified) | [Switching one text style off](#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | A program can switch off just one style, such as underline, while keeping the others, such as bold. |
| ✅ pass | [Setting a tab stop](#ecma-48-tabs-hts-sets-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on rxvt-unicode in an isolated X11 window (test demo)](../media/ec/ec09d10d0b4dd28b27773408698d38e6578c24b2037ad9ee832bfb3ff7d95dce.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161346Z-a89a`, primary cold run of a paired acquisition, recorded 2026-12-22T16:13:46Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf110d1ba4facd8259b86712532c56da7f4cd943395737e3f1549571f511d946.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cha-moves-cursor-to-column"></a>

## ✅ Jumping the cursor to a column on the same row

A program can move the cursor to a given column while it stays on the same row. Programs that print tables or line up text in columns use it, because they know the column they want but not the row the cursor is on.

**What you should see:** On row 8, A was written after jumping from column 60 to column 30 and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60.

![Jumping the cursor to a column on the same row on rxvt-unicode in an isolated X11 window (test demo)](../media/76/7675434f4bb1ebb3d583819f1be4dfeb57d9d7c2208bb68510f4a38c6861856e.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cha-moves-cursor-to-column/README.md)

<sub>`ecma-48/cursor/cha-moves-cursor-to-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cha-moves-cursor-to-column#to-column` ✅, `ecma-48/cursor/cha-moves-cursor-to-column#no-parameter` ✅, `ecma-48/cursor/cha-moves-cursor-to-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hpa-moves-cursor-to-column"></a>

## ✅ Jumping the cursor to a column on the same row (second form)

The standard has a second code that also moves the cursor to a given column on the same row. Some programs and terminal libraries send this form instead of the first, so a terminal has to understand both.

**What you should see:** On row 8, A was written after jumping from column 60 to column 30 with the second form and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60.

![Jumping the cursor to a column on the same row (second form) on rxvt-unicode in an isolated X11 window (test demo)](../media/6d/6dbfdb7fe89611cf30ccc3e4aef38c00574bfd72e22e5ed828a009ae6c01f411.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hpa-moves-cursor-to-column/README.md)

<sub>`ecma-48/cursor/hpa-moves-cursor-to-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/hpa-moves-cursor-to-column#to-column` ✅, `ecma-48/cursor/hpa-moves-cursor-to-column#no-parameter` ✅, `ecma-48/cursor/hpa-moves-cursor-to-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-vpa-moves-cursor-to-line"></a>

## ✅ Jumping the cursor to a row in the same column

A program can move the cursor to a given row while it stays in the same column. Programs that draw vertical bars or columns of figures use it to go to the right row without working out the column again.

**What you should see:** A was written after jumping from row 20 to row 15 in column 10 and covers the dot there. B was written after a jump with no number given (meaning row 1) from row 20, column 70, and covers the dot at the right of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still on row 20.

![Jumping the cursor to a row in the same column on rxvt-unicode in an isolated X11 window (test demo)](../media/73/73225d73cd5920333fbe46ebb97ada7b105429c09f2b31c9d8dc6b50f7c3117f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/vpa-moves-cursor-to-line/README.md)

<sub>`ecma-48/cursor/vpa-moves-cursor-to-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/vpa-moves-cursor-to-line#to-line` ✅, `ecma-48/cursor/vpa-moves-cursor-to-line#no-parameter` ✅, `ecma-48/cursor/vpa-moves-cursor-to-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cnl-moves-to-start-of-later-line"></a>

## ✅ Moving the cursor to the start of a later row

A program can move the cursor down a given number of rows and back to the left edge in one step. It saves a program from sending two separate moves when it starts a new block of text further down.

**What you should see:** A was written after moving 3 rows down from row 5, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 12, column 40, and covers the dot at the start of row 13. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 1". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40.

![Moving the cursor to the start of a later row on rxvt-unicode in an isolated X11 window (test demo)](../media/0d/0d00ff8e9076642ce5386cce6d7972701aed57878b5355d810db6f703d256b7d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cnl-moves-to-start-of-later-line/README.md)

<sub>`ecma-48/cursor/cnl-moves-to-start-of-later-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cnl-moves-to-start-of-later-line#by-count` ✅, `ecma-48/cursor/cnl-moves-to-start-of-later-line#no-parameter` ✅, `ecma-48/cursor/cnl-moves-to-start-of-later-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cpl-moves-to-start-of-earlier-line"></a>

## ✅ Moving the cursor to the start of an earlier row

A program can move the cursor up a given number of rows and back to the left edge in one step. Programs that redraw a few lines of status output use it to go back to the start of the first of those lines.

**What you should see:** A was written after moving 3 rows up from row 11, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 14, column 40, and covers the dot at the start of row 13. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 1". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40.

![Moving the cursor to the start of an earlier row on rxvt-unicode in an isolated X11 window (test demo)](../media/c7/c7d50f589f2553cdb417b039e705a9b759ae5a3298bca11df4e0eae88ce54f47.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cpl-moves-to-start-of-earlier-line/README.md)

<sub>`ecma-48/cursor/cpl-moves-to-start-of-earlier-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#by-count` ✅, `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#no-parameter` ✅, `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hpr-moves-cursor-right"></a>

## ✅ Moving the cursor right (second form)

The standard has a second code for moving the cursor a given number of columns to the right on the same row. Some programs send it instead of the usual one, so a terminal has to understand both.

**What you should see:** On row 8, A was written after moving 20 columns right with the second form from the bar in column 10 and covers the dot in column 30. On row 12, B was written after the same move with no number given (meaning 1 column) and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right (second form) on rxvt-unicode in an isolated X11 window (test demo)](../media/dd/dd175d435a29a8efeb09b2bfd7aed14a5fc96a4cf527d015b614306e30ffc776.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hpr-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/hpr-moves-cursor-right` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/hpr-moves-cursor-right#by-count` ✅, `ecma-48/cursor/hpr-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/hpr-moves-cursor-right#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-vpr-moves-cursor-down"></a>

## ✅ Moving the cursor down (second form)

The standard has a second code for moving the cursor down a given number of rows in the same column. Some programs send it instead of the usual one, so a terminal has to understand both.

**What you should see:** Two letters were written after moving down from row 8 with the second form: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row.

![Moving the cursor down (second form) on rxvt-unicode in an isolated X11 window (test demo)](../media/d6/d63290e658f845db0f6556e4d0261bfbbc2ccd16fffa7ee556f36203b7221dca.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/vpr-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/vpr-moves-cursor-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/vpr-moves-cursor-down#by-count` ✅, `ecma-48/cursor/vpr-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/vpr-moves-cursor-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cht-moves-to-later-tab-stop"></a>

## ✅ Jumping forward several tab stops at once

Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor forward over a given number of them in one step, which helps programs that lay text out in tab-aligned columns skip empty columns.

**What you should see:** Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 3 stops forward from column 1 and covers the dot under the stop at column 30. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 1 and covers the dot under the stop at column 10. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands under another stop or at the left edge.

![Jumping forward several tab stops at once on rxvt-unicode in an isolated X11 window (test demo)](../media/cc/cca43a288fed6717885cf18de4b7d2f5f356b21eadea7ebaf67f9f53658566c8.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cht-moves-to-later-tab-stop/README.md)

<sub>`ecma-48/cursor/cht-moves-to-later-tab-stop` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cht-moves-to-later-tab-stop#by-count` ✅, `ecma-48/cursor/cht-moves-to-later-tab-stop#no-parameter` ✅, `ecma-48/cursor/cht-moves-to-later-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cbt-moves-to-earlier-tab-stop"></a>

## ✅ Jumping back to an earlier tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor backwards to an earlier stop, which form-filling programs use when you move back to the previous field with Shift+Tab.

**What you should see:** Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 2 stops back from column 55 and covers the dot under the stop at column 40. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 35 and covers the dot under the stop at column 30. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jump goes wrong, a dot stays visible and its letter lands under another stop or stays where the jump started.

![Jumping back to an earlier tab stop on rxvt-unicode in an isolated X11 window (test demo)](../media/7d/7db20c9b0d44194955927656decd64da1887e03c476e6c119ad5278ee6ef05f1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cbt-moves-to-earlier-tab-stop/README.md)

<sub>`ecma-48/cursor/cbt-moves-to-earlier-tab-stop` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#by-count` ✅, `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#no-parameter` ✅, `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-edit-ich-inserts-blank-characters"></a>

## ✅ Opening a gap in a row

A program can open a gap of blank characters at the cursor, pushing the rest of the row to the right. Editors use it when you type in the middle of a line, so that only the shifted part of the line has to move instead of being redrawn.

**What you should see:** The alphabet was written on the "Terminal's result" row and five blanks were inserted in front of the letter J. That row now reads ABCDEFGHI, a five-character gap, then JKLMNOPQRSTUVWXYZ, exactly like the "Correct result" row above it. When insertion fails the alphabet is unbroken; when the gap opens in the wrong place or has the wrong width, the two rows no longer line up.

![Opening a gap in a row on rxvt-unicode in an isolated X11 window (test demo)](../media/05/059692cebd2776e1ccc28281bac97908372f2e51ea16c70f09be24254cae795f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/edit/ich-inserts-blank-characters/README.md)

<sub>`ecma-48/edit/ich-inserts-blank-characters` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/edit/ich-inserts-blank-characters#by-count` ✅, `ecma-48/edit/ich-inserts-blank-characters#no-parameter` ✅, `ecma-48/edit/ich-inserts-blank-characters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: cursor position report (CPR)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-erase-ech-erases-characters-at-cursor"></a>

## ✅ Blanking out a few characters

A program can blank out a given number of characters from the cursor onwards, without moving the rest of the row. Editors and screen libraries use it to clear a short field quickly instead of printing spaces over it.

**What you should see:** Rows 5 to 9 were filled with the letter E, and on row 7 ten characters were erased starting at column 20. Row 7 shows 19 E, a gap of 10 blanks, then the remaining 31 E, which have not moved; the other rows are complete. When erasing fails, row 7 has no gap; when the gap has the wrong width, the E after it start in the wrong place or the letters after the gap have moved left.

![Blanking out a few characters on rxvt-unicode in an isolated X11 window (test demo)](../media/f9/f9eb8e319fc9907cbcfed5996f58ac318a707a99afd888d49bc5b714cf6fdcc8.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/erase/ech-erases-characters-at-cursor/README.md)

<sub>`ecma-48/erase/ech-erases-characters-at-cursor` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/erase/ech-erases-characters-at-cursor#by-count` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter` ✅, `ecma-48/erase/ech-erases-characters-at-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#by-count`: Readback: printed screen contents
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/erase/ech-erases-characters-at-cursor#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on rxvt-unicode in an isolated X11 window (test demo)](../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161346Z-a89a`, primary cold run of a paired acquisition, recorded 2026-12-22T16:13:46Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf110d1ba4facd8259b86712532c56da7f4cd943395737e3f1549571f511d946.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-moves-content-up"></a>

## ✅ Scrolling the screen content up

A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. Programs that show a scrolling log or chat in part of the screen use it to make room for new lines without moving the cursor.

**What you should see:** Four lines, each saying which row it was written on (rows 10, 12, 14 and 24), were written and the screen content was then moved up 3 rows. Each line now sits 3 rows higher, next to a marker on its right that names the row it is on: row 7, 9, 11 and 21. Rows 22 to 24 are new and empty. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll in the wrong direction or by the wrong amount leaves them next to blank space.

![Scrolling the screen content up on rxvt-unicode in an isolated X11 window (test demo)](../media/8b/8b9040a43c35ba35e372aed7fa0b848d8ca05891e091eddfd0d72c4c642bced1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/su-moves-content-up/README.md)

<sub>`ecma-48/scroll/su-moves-content-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-moves-content-up#by-count` ✅, `ecma-48/scroll/su-moves-content-up#no-parameter` ✅, `ecma-48/scroll/su-moves-content-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Note from test `ecma-48/scroll/su-moves-content-up#by-count`: Readback: printed screen contents
- Note from test `ecma-48/scroll/su-moves-content-up#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/scroll/su-moves-content-up#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-sd-moves-content-down"></a>

## ✅ Scrolling the screen content down

A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. Pagers and editors use it when you scroll back towards the start of a file, so that only the new top rows have to be drawn.

**What you should see:** Four lines, each saying which row it was written on (rows 5, 7, 9 and 23), were written and the screen content was then moved down 3 rows. The first three lines now sit 3 rows lower, next to markers on their right naming rows 8, 10 and 12; the line written on row 23 was pushed off the bottom and is gone. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll the wrong way or by the wrong amount leaves them next to blank space.

![Scrolling the screen content down on rxvt-unicode in an isolated X11 window (test demo)](../media/18/18b4847c67b0e5af967e475fde35fead9294aedf5498a9bb21e034e4c702ce0d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/sd-moves-content-down/README.md)

<sub>`ecma-48/scroll/sd-moves-content-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/sd-moves-content-down#by-count` ✅, `ecma-48/scroll/sd-moves-content-down#no-parameter` ✅, `ecma-48/scroll/sd-moves-content-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Note from test `ecma-48/scroll/sd-moves-content-down#by-count`: Readback: printed screen contents
- Note from test `ecma-48/scroll/sd-moves-content-down#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/scroll/sd-moves-content-down#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-sd-leave-cursor-in-place"></a>

## ✅ Scrolling the content leaves the cursor where it was

When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. Programs rely on this to keep writing at the place they expect after scrolling part of the display.

**What you should see:** The cursor was put on row 12, column 40, the content was moved up 5 rows, and the terminal was asked where the cursor is: the line "Terminal answered:" matches "Correct answer: row 12, column 40". Then the content was moved up 3 and down 3 rows and an X was written at the cursor; the X sits between the brackets, which were drawn afterwards around row 12, column 40. When the scroll drags the cursor along, the answer names another row and the X lands above or below the brackets.

![Scrolling the content leaves the cursor where it was on rxvt-unicode in an isolated X11 window (test demo)](../media/91/91710101b1971587dc6160c0a4e7f88d105693ebcb3e089c51a667776fd74003.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/su-sd-leave-cursor-in-place/README.md)

<sub>`ecma-48/scroll/su-sd-leave-cursor-in-place` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-up` ✅, `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-down` ✅, `ecma-48/scroll/su-sd-leave-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-one-selects-bold"></a>

## ✅ Bold text

A program can switch on bold (or brighter) text for whatever it writes next, until it switches it off again. Programs use it for headings, warnings and the names of things you should notice.

**What you should see:** The word BOLD between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BOLD is drawn brighter or with thicker strokes, while the surrounding words look ordinary. When the terminal does not support this style, BOLD looks exactly like the words around it.

![Bold text on rxvt-unicode in an isolated X11 window (test demo)](../media/ce/ce172d2e41ea7ee57caaa76ca14cab8e4425054abc7ba76ab198a88e4cec9d60.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-one-selects-bold/README.md)

<sub>`ecma-48/sgr/sgr-one-selects-bold` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-one-selects-bold#demo` ✅, `ecma-48/sgr/sgr-one-selects-bold#sets-bold` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161346Z-a89a`, primary cold run of a paired acquisition, recorded 2026-12-22T16:13:46Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf110d1ba4facd8259b86712532c56da7f4cd943395737e3f1549571f511d946.
- Note from test `ecma-48/sgr/sgr-one-selects-bold#demo`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-one-selects-bold#sets-bold`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-four-selects-underline"></a>

## ✅ Underlined text

A program can switch on underlining for whatever it writes next, until it switches it off again. Programs use it to mark links, file names and the current choice in a menu.

**What you should see:** The word UNDERLINED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal UNDERLINED has a line under it, while the surrounding words look ordinary. When the terminal does not support this style, UNDERLINED looks exactly like the words around it.

![Underlined text on rxvt-unicode in an isolated X11 window (test demo)](../media/7f/7fa9597cf0c9850510328b82a7aa4c828624c7e5581d491220898112da68b8b6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-four-selects-underline/README.md)

<sub>`ecma-48/sgr/sgr-four-selects-underline` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-four-selects-underline#demo` ✅, `ecma-48/sgr/sgr-four-selects-underline#sets-underline` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161346Z-a89a`, primary cold run of a paired acquisition, recorded 2026-12-22T16:13:46Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf110d1ba4facd8259b86712532c56da7f4cd943395737e3f1549571f511d946.
- Note from test `ecma-48/sgr/sgr-four-selects-underline#demo`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-four-selects-underline#sets-underline`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-five-selects-blink"></a>

## ✅ (animation not verified) Blinking text

A program can make whatever it writes next blink, until it switches blinking off again. It is used sparingly for alarms and urgent messages.

**What you should see:** The word BLINKING between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal BLINKING flashes on and off, while the surrounding words look ordinary. When the terminal does not support this style, BLINKING looks exactly like the words around it.

![Blinking text on rxvt-unicode in an isolated X11 window (test demo)](../media/d9/d95ce9496e10efe70d05ce314bc671257b193ee8b62dcb786eb27d7bfaf9341d.gif)

*Change seen during 4.1 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-five-selects-blink/README.md)

<sub>`ecma-48/sgr/sgr-five-selects-blink` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-five-selects-blink#demo` ✅, `ecma-48/sgr/sgr-five-selects-blink#sets-blink` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161346Z-a89a`, primary cold run of a paired acquisition, recorded 2026-12-22T16:13:46Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf110d1ba4facd8259b86712532c56da7f4cd943395737e3f1549571f511d946.
- Note from test `ecma-48/sgr/sgr-five-selects-blink#demo`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-five-selects-blink#sets-blink`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-seven-selects-negative-image"></a>

## ✅ Reverse-video text

A program can swap the text and background colours for whatever it writes next, until it switches back. Menus, status bars and selected items are usually drawn this way so they stand out as a solid block.

**What you should see:** The word REVERSED between the brackets on row 6 was written with the style switched on and the words around it without it. In a working terminal REVERSED is drawn in negative image, with the text and background colours swapped, while the surrounding words look ordinary. When the terminal does not support this style, REVERSED looks exactly like the words around it.

![Reverse-video text on rxvt-unicode in an isolated X11 window (test demo)](../media/33/33965b2d758f8afd9714435411be407acbd676046eb8ca2d10f2582c6eca3baf.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-seven-selects-negative-image/README.md)

<sub>`ecma-48/sgr/sgr-seven-selects-negative-image` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-seven-selects-negative-image#demo` ✅, `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161346Z-a89a`, primary cold run of a paired acquisition, recorded 2026-12-22T16:13:46Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf110d1ba4facd8259b86712532c56da7f4cd943395737e3f1549571f511d946.
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#demo`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-seven-selects-negative-image#sets-negative-image`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-zero-cancels-all-renditions"></a>

## ✅ (animation not verified) Switching all text styles off at once

A program can switch off bold, underline, blinking and reverse video all at once with a single code, going back to plain text. Nearly every program that uses styled text sends it after each styled word, so a terminal that misses it leaves everything after highlighted.

**What you should see:** Bold, underline, blink and reverse video were all switched on for the words ALL STYLES ON in brackets on row 6, and switched off with one code before the closing bracket. The bracketed words are bold, underlined, blinking and reversed (a solid block with the colours swapped), while the closing bracket and the words plain text after the reset look ordinary. When the reset fails, the text after the brackets is still highlighted.

![Switching all text styles off at once on rxvt-unicode in an isolated X11 window (test demo)](../media/1e/1eaf35088a70ea664b7f8f4fe6463cbf64b541515a5d35973cca1aa4143ce34c.gif)

*No change seen during 4.1 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-zero-cancels-all-renditions/README.md)

<sub>`ecma-48/sgr/sgr-zero-cancels-all-renditions` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter` ✅, `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161346Z-a89a`, primary cold run of a paired acquisition, recorded 2026-12-22T16:13:46Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf110d1ba4facd8259b86712532c56da7f4cd943395737e3f1549571f511d946.
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#demo`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#no-parameter`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-zero-cancels-all-renditions#zero-parameter`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-cancel-codes-clear-one-rendition"></a>

## ✅ (animation not verified) Switching one text style off

A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over.

**What you should see:** Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain.

![Switching one text style off on rxvt-unicode in an isolated X11 window (test demo)](../media/e5/e5fa7bd382e7c63f505571a1be5ccb20b0b4e4ed48d0e3c3c2057739fc101256.gif)

*No change seen during 4.1 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)

<sub>`ecma-48/sgr/sgr-cancel-codes-clear-one-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T161346Z-a89a`, primary cold run of a paired acquisition, recorded 2026-12-22T16:13:46Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `6e591559486051dc60b1e659dd5c1647d94406f9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment cf110d1ba4facd8259b86712532c56da7f4cd943395737e3f1549571f511d946.
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo`: Readback: screen checksum (DECRQCRA) read through rxvt-unicode’s cell attributes; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on rxvt-unicode in an isolated X11 window (test demo)](../media/ea/ea38b44adf96fea39eb3feb9db26dceea4f78367f40e1c91bd6ee9a6e388564f.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status verified · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113007Z-71ac`, single session with resets between cases, recorded 2026-12-19T11:30:07Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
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
| ecma-48 | 100% (23/23) | 100% (23/23) | 23 | 23 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | 100% (23/23) | 100% (23/23) | 23 | 23 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-48 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T161346Z-a89a`: primary cold run of a paired acquisition · no level limit · 8 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>85;95;0c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.
- Run `2026-12-19T113007Z-71ac`: single session with resets between cases · no level limit · 15 behaviours
- device attributes (DA1): `?1;2c`
- secondary device attributes (DA2): `>85;95;0c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- screen print (Media Copy): `(:calibrated :format :text :attributes nil :rows 24 :dumps ("c573d73f0c30b96dba7a825b403265d7ffb2aeff68b365e47bd53aba10c8a8f7" "d6b1220615917165143db37782fc203ba60bc2c376d685b5f0be615f2bed0e02"))`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- The terminal prints its screen into a private file when asked (Media Copy). On this instance ttest drew a known screen and checked that the print reproduced it exactly, then changed one cell and checked that only that cell changed. Screen contents with no direct readback were read from such prints. A print shows printable ASCII only; blank cells, colour and protection do not appear in it.

</details>
