# How st in an isolated X11 window did against ECMA-48 Control Functions for Coded Character Sets (5th edition)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 18 behaviours: 18 pass.

<sub>Verification of the rules themselves: 3 verified; 15 awaiting re-verification.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `ecma-48`</sub>

Scope: declared claim.

This card covers 18 of the 51 behaviours in [ECMA-48 Control Functions for Coded Character Sets (5th edition)](../../library/README.md#ecma-48). The other 33 have not been run on st in an isolated X11 window for this card.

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
| ✅ pass (animation not verified) | [Switching one text style off](#ecma-48-sgr-sgr-cancel-codes-clear-one-rendition) | A program can switch off just one style, such as underline, while keeping the others, such as bold. |
| ✅ pass | [Setting a tab stop](#ecma-48-tabs-hts-sets-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. |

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

- Run `2026-12-22T183734Z-f4b8`, primary cold run of a paired acquisition, recorded 2026-12-22T18:37:34Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 29bd00ffddd5d738550956d7087017d97d28341a5a3013d7b6d6bd78d27e0380.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cha-moves-cursor-to-column"></a>

## ✅ Jumping the cursor to a column on the same row

A program can move the cursor to a given column while it stays on the same row. Programs that print tables or line up text in columns use it, because they know the column they want but not the row the cursor is on.

**What you should see:** On row 8, A was written after jumping from column 60 to column 30 and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60.

![Jumping the cursor to a column on the same row on st in an isolated X11 window (test demo)](../media/5e/5edaa5ca912253f9dc0d32804ce62c93b37909cafef944e38fd8ccba8a646e29.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cha-moves-cursor-to-column/README.md)

<sub>`ecma-48/cursor/cha-moves-cursor-to-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cha-moves-cursor-to-column#to-column` ✅, `ecma-48/cursor/cha-moves-cursor-to-column#no-parameter` ✅, `ecma-48/cursor/cha-moves-cursor-to-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hpa-moves-cursor-to-column"></a>

## ✅ Jumping the cursor to a column on the same row (second form)

The standard has a second code that also moves the cursor to a given column on the same row. Some programs and terminal libraries send this form instead of the first, so a terminal has to understand both.

**What you should see:** On row 8, A was written after jumping from column 60 to column 30 with the second form and covers the dot there. On row 12, B was written after a jump with no number given (meaning column 1) and covers the dot at the start of that row. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still in column 60.

![Jumping the cursor to a column on the same row (second form) on st in an isolated X11 window (test demo)](../media/d6/d6bfe3d0a6fd0a11fa140e28777f0dad5937cc82570bfca08cc5299af03160da.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hpa-moves-cursor-to-column/README.md)

<sub>`ecma-48/cursor/hpa-moves-cursor-to-column` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/hpa-moves-cursor-to-column#to-column` ✅, `ecma-48/cursor/hpa-moves-cursor-to-column#no-parameter` ✅, `ecma-48/cursor/hpa-moves-cursor-to-column#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-vpa-moves-cursor-to-line"></a>

## ✅ Jumping the cursor to a row in the same column

A program can move the cursor to a given row while it stays in the same column. Programs that draw vertical bars or columns of figures use it to go to the right row without working out the column again.

**What you should see:** A was written after jumping from row 20 to row 15 in column 10 and covers the dot there. B was written after a jump with no number given (meaning row 1) from row 20, column 70, and covers the dot at the right of the top row. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the jump goes wrong, a dot stays visible and its letter lands elsewhere, often still on row 20.

![Jumping the cursor to a row in the same column on st in an isolated X11 window (test demo)](../media/38/3804d631588301be19962e8599b4711fcbb7a54ed37d7365c47f7bc6e3a3a68d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/vpa-moves-cursor-to-line/README.md)

<sub>`ecma-48/cursor/vpa-moves-cursor-to-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/vpa-moves-cursor-to-line#to-line` ✅, `ecma-48/cursor/vpa-moves-cursor-to-line#no-parameter` ✅, `ecma-48/cursor/vpa-moves-cursor-to-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cnl-moves-to-start-of-later-line"></a>

## ✅ Moving the cursor to the start of a later row

A program can move the cursor down a given number of rows and back to the left edge in one step. It saves a program from sending two separate moves when it starts a new block of text further down.

**What you should see:** A was written after moving 3 rows down from row 5, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 12, column 40, and covers the dot at the start of row 13. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 1". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40.

![Moving the cursor to the start of a later row on st in an isolated X11 window (test demo)](../media/c1/c1d8cb8e7966f63e5d9b5d59b5b9c7d82a2ebc59208331f13a5e1fda91a212bb.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cnl-moves-to-start-of-later-line/README.md)

<sub>`ecma-48/cursor/cnl-moves-to-start-of-later-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cnl-moves-to-start-of-later-line#by-count` ✅, `ecma-48/cursor/cnl-moves-to-start-of-later-line#no-parameter` ✅, `ecma-48/cursor/cnl-moves-to-start-of-later-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cpl-moves-to-start-of-earlier-line"></a>

## ✅ Moving the cursor to the start of an earlier row

A program can move the cursor up a given number of rows and back to the left edge in one step. Programs that redraw a few lines of status output use it to go back to the start of the first of those lines.

**What you should see:** A was written after moving 3 rows up from row 11, column 40 and covers the dot at the start of row 8. B was written after the same move with no number given (meaning 1 row) from row 14, column 40, and covers the dot at the start of row 13. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 1". When the move goes wrong, a dot stays visible and its letter lands elsewhere, often in column 40.

![Moving the cursor to the start of an earlier row on st in an isolated X11 window (test demo)](../media/03/03aee498dee782602402ab57f452daae990b73652f7523eea43abac02b35cea7.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cpl-moves-to-start-of-earlier-line/README.md)

<sub>`ecma-48/cursor/cpl-moves-to-start-of-earlier-line` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#by-count` ✅, `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#no-parameter` ✅, `ecma-48/cursor/cpl-moves-to-start-of-earlier-line#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-hpr-moves-cursor-right"></a>

## ✅ Moving the cursor right (second form)

The standard has a second code for moving the cursor a given number of columns to the right on the same row. Some programs send it instead of the usual one, so a terminal has to understand both.

**What you should see:** On row 8, A was written after moving 20 columns right with the second form from the bar in column 10 and covers the dot in column 30. On row 12, B was written after the same move with no number given (meaning 1 column) and sits right after the bar, covering the dot. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the move goes wrong, a dot stays visible and its letter lands elsewhere on the row or covers the bar.

![Moving the cursor right (second form) on st in an isolated X11 window (test demo)](../media/e5/e5d0224f7da5fe3078daa3cefa16361779ac14866e8daf63858884979907c913.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/hpr-moves-cursor-right/README.md)

<sub>`ecma-48/cursor/hpr-moves-cursor-right` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/hpr-moves-cursor-right#by-count` ✅, `ecma-48/cursor/hpr-moves-cursor-right#no-parameter` ✅, `ecma-48/cursor/hpr-moves-cursor-right#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-vpr-moves-cursor-down"></a>

## ✅ Moving the cursor down (second form)

The standard has a second code for moving the cursor down a given number of rows in the same column. Some programs send it instead of the usual one, so a terminal has to understand both.

**What you should see:** Two letters were written after moving down from row 8 with the second form: A, moved down 7 rows, covers the dot in row 15, and B, moved down with no number given (meaning 1 row), covers the dot in row 9. The line "Terminal answered:" matches the line above it, "Correct answer: row 15, column 10". When the move goes wrong, a dot stays visible and its letter lands in another row.

![Moving the cursor down (second form) on st in an isolated X11 window (test demo)](../media/86/865b82bee982a422354c6382aab31a2e3bc665a21b75aa5f9c6a735ef1445315.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/vpr-moves-cursor-down/README.md)

<sub>`ecma-48/cursor/vpr-moves-cursor-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/vpr-moves-cursor-down#by-count` ✅, `ecma-48/cursor/vpr-moves-cursor-down#no-parameter` ✅, `ecma-48/cursor/vpr-moves-cursor-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cht-moves-to-later-tab-stop"></a>

## ✅ Jumping forward several tab stops at once

Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor forward over a given number of them in one step, which helps programs that lay text out in tab-aligned columns skip empty columns.

**What you should see:** Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 3 stops forward from column 1 and covers the dot under the stop at column 30. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 1 and covers the dot under the stop at column 10. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 30". When the jump goes wrong, a dot stays visible and its letter lands under another stop or at the left edge.

![Jumping forward several tab stops at once on st in an isolated X11 window (test demo)](../media/c4/c4b570cd3420e4ea9a0236f498b6d4a30d2dce3102039f47c58a6a79cecaea3b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cht-moves-to-later-tab-stop/README.md)

<sub>`ecma-48/cursor/cht-moves-to-later-tab-stop` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cht-moves-to-later-tab-stop#by-count` ✅, `ecma-48/cursor/cht-moves-to-later-tab-stop#no-parameter` ✅, `ecma-48/cursor/cht-moves-to-later-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-cursor-cbt-moves-to-earlier-tab-stop"></a>

## ✅ Jumping back to an earlier tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter. This code jumps the cursor backwards to an earlier stop, which form-filling programs use when you move back to the previous field with Shift+Tab.

**What you should see:** Tab stops were set at columns 10, 20, 30, 40 and 50, marked with | on row 6. On row 8, A was written after jumping 2 stops back from column 55 and covers the dot under the stop at column 40. On row 12, B was written after a jump with no number given (meaning 1 stop) from column 35 and covers the dot under the stop at column 30. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the jump goes wrong, a dot stays visible and its letter lands under another stop or stays where the jump started.

![Jumping back to an earlier tab stop on st in an isolated X11 window (test demo)](../media/12/127018ed94ed753c82aec34d944b7be681bf7ba10481a7e9553b960ab4561d88.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cbt-moves-to-earlier-tab-stop/README.md)

<sub>`ecma-48/cursor/cbt-moves-to-earlier-tab-stop` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#by-count` ✅, `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#no-parameter` ✅, `ecma-48/cursor/cbt-moves-to-earlier-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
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

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `ecma-48/edit/ich-inserts-blank-characters#by-count`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/ich-inserts-blank-characters#no-parameter`: Readback: screen grid read through the screen print route; Readback: printed screen contents
- Note from test `ecma-48/edit/ich-inserts-blank-characters#demo`: Readback: cursor position report (CPR)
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

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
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

- Run `2026-12-22T183734Z-f4b8`, primary cold run of a paired acquisition, recorded 2026-12-22T18:37:34Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 29bd00ffddd5d738550956d7087017d97d28341a5a3013d7b6d6bd78d27e0380.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-moves-content-up"></a>

## ✅ Scrolling the screen content up

A program can make everything on the screen move up by a given number of rows, as if the page were pushed up: the top rows disappear and empty rows appear at the bottom. Programs that show a scrolling log or chat in part of the screen use it to make room for new lines without moving the cursor.

**What you should see:** Four lines, each saying which row it was written on (rows 10, 12, 14 and 24), were written and the screen content was then moved up 3 rows. Each line now sits 3 rows higher, next to a marker on its right that names the row it is on: row 7, 9, 11 and 21. Rows 22 to 24 are new and empty. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll in the wrong direction or by the wrong amount leaves them next to blank space.

![Scrolling the screen content up on st in an isolated X11 window (test demo)](../media/ba/ba065dddc667cf731f1d9b68a14eeea4f9bdf1296bd1cf47d2e0cd1259731273.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/su-moves-content-up/README.md)

<sub>`ecma-48/scroll/su-moves-content-up` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-moves-content-up#by-count` ✅, `ecma-48/scroll/su-moves-content-up#no-parameter` ✅, `ecma-48/scroll/su-moves-content-up#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `ecma-48/scroll/su-moves-content-up#by-count`: Readback: printed screen contents
- Note from test `ecma-48/scroll/su-moves-content-up#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/scroll/su-moves-content-up#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-sd-moves-content-down"></a>

## ✅ Scrolling the screen content down

A program can make everything on the screen move down by a given number of rows: the bottom rows disappear and empty rows appear at the top. Pagers and editors use it when you scroll back towards the start of a file, so that only the new top rows have to be drawn.

**What you should see:** Four lines, each saying which row it was written on (rows 5, 7, 9 and 23), were written and the screen content was then moved down 3 rows. The first three lines now sit 3 rows lower, next to markers on their right naming rows 8, 10 and 12; the line written on row 23 was pushed off the bottom and is gone. When scrolling fails, the lines stay where they were written and do not line up with the markers; a scroll the wrong way or by the wrong amount leaves them next to blank space.

![Scrolling the screen content down on st in an isolated X11 window (test demo)](../media/9e/9e2260c2e6b3889062111d362d383dcf025e4f4717965fbf9c80f2a276a61eb8.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/sd-moves-content-down/README.md)

<sub>`ecma-48/scroll/sd-moves-content-down` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/sd-moves-content-down#by-count` ✅, `ecma-48/scroll/sd-moves-content-down#no-parameter` ✅, `ecma-48/scroll/sd-moves-content-down#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `ecma-48/scroll/sd-moves-content-down#by-count`: Readback: printed screen contents
- Note from test `ecma-48/scroll/sd-moves-content-down#no-parameter`: Readback: printed screen contents
- Note from test `ecma-48/scroll/sd-moves-content-down#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-scroll-su-sd-leave-cursor-in-place"></a>

## ✅ Scrolling the content leaves the cursor where it was

When a program moves the screen content up or down, the cursor stays at the same row and column on the screen; only the text moves under it. Programs rely on this to keep writing at the place they expect after scrolling part of the display.

**What you should see:** The cursor was put on row 12, column 40, the content was moved up 5 rows, and the terminal was asked where the cursor is: the line "Terminal answered:" matches "Correct answer: row 12, column 40". Then the content was moved up 3 and down 3 rows and an X was written at the cursor; the X sits between the brackets, which were drawn afterwards around row 12, column 40. When the scroll drags the cursor along, the answer names another row and the X lands above or below the brackets.

![Scrolling the content leaves the cursor where it was on st in an isolated X11 window (test demo)](../media/44/4432d952997780877ac2b6770ca89de72ceeb10321a9579d3d2b6d76a81a9507.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/scroll/su-sd-leave-cursor-in-place/README.md)

<sub>`ecma-48/scroll/su-sd-leave-cursor-in-place` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-up` ✅, `ecma-48/scroll/su-sd-leave-cursor-in-place#scroll-down` ✅, `ecma-48/scroll/su-sd-leave-cursor-in-place#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-sgr-sgr-cancel-codes-clear-one-rendition"></a>

## ✅ (animation not verified) Switching one text style off

A program can switch off just one style, such as underline, while keeping the others, such as bold. Programs that nest styles, for example an underlined link inside bold text, rely on these codes to end one style without starting over.

**What you should see:** Each of rows 5 to 7 switched bold, underline and reverse video on for ALL ON and then switched one of them off: the words NOT BOLD are underlined and reversed but not bold, NOT UNDERLINED is bold and reversed without a line, and NOT REVERSED is bold and underlined on the normal background. On row 8, BLINKING flashes on and off and STEADY does not. When a code is not understood, the words after ALL ON look exactly like ALL ON; when it switches everything off, they look plain.

![Switching one text style off on st in an isolated X11 window (test code-22)](../media/4e/4ee6ce80d0efe9619c182f98883a39e4e38985607a245e2a2f11f66ed1fc8c1e.png)

![Switching one text style off on st in an isolated X11 window (test code-22)](../media/f0/f0b459f493d17ec51cef10b5cd1031d750f03ee2764d9024c167ea64f4fdac97.png)

![Switching one text style off on st in an isolated X11 window (test code-22)](../media/f0/f0b459f493d17ec51cef10b5cd1031d750f03ee2764d9024c167ea64f4fdac97.png)

![Switching one text style off on st in an isolated X11 window (test code-22)](../media/89/89b427a35413c4444fbcd4aabb62c60cc5896d2afda0b42eaf1ed22b54209a6f.png)

![Switching one text style off on st in an isolated X11 window (test code-22)](../media/4e/4ee6ce80d0efe9619c182f98883a39e4e38985607a245e2a2f11f66ed1fc8c1e.png)

![Switching one text style off on st in an isolated X11 window (test code-24)](../media/78/78d5aa12f82d49b6f58b295339401f34ee345dc79dcc13c99458a0f2adba9064.png)

![Switching one text style off on st in an isolated X11 window (test code-24)](../media/06/06775a276afa6d1ce0427a722b3eafba04d61d1308992bbfe697c5e4c61fd807.png)

![Switching one text style off on st in an isolated X11 window (test code-24)](../media/06/06775a276afa6d1ce0427a722b3eafba04d61d1308992bbfe697c5e4c61fd807.png)

![Switching one text style off on st in an isolated X11 window (test code-24)](../media/d5/d5dc49177b46fa57d4330f82561adebeee0725837ebda2e734041b98c92391d7.png)

![Switching one text style off on st in an isolated X11 window (test code-24)](../media/78/78d5aa12f82d49b6f58b295339401f34ee345dc79dcc13c99458a0f2adba9064.png)

![Switching one text style off on st in an isolated X11 window (test code-27)](../media/fe/fe308b7c5a470d5963632824c4064a9aa7408c2bf82ad94faa808c4759cc614a.png)

![Switching one text style off on st in an isolated X11 window (test code-27)](../media/6b/6b9c7d9c1764016dcc78a6d0ebf3e451a019ac12660fca1295884c286fa4f062.png)

![Switching one text style off on st in an isolated X11 window (test code-27)](../media/6b/6b9c7d9c1764016dcc78a6d0ebf3e451a019ac12660fca1295884c286fa4f062.png)

![Switching one text style off on st in an isolated X11 window (test code-27)](../media/cd/cd08984bc153b56cc8509794bbef54fdbb73788ddd5acac7d9e08d353236f697.png)

![Switching one text style off on st in an isolated X11 window (test code-27)](../media/fe/fe308b7c5a470d5963632824c4064a9aa7408c2bf82ad94faa808c4759cc614a.png)

![Switching one text style off on st in an isolated X11 window (test demo)](../media/50/50bca1d7952b172362f77b744285f638cbefaf4fa5db22243b8631e74c4c81a0.gif)

*No change seen during 4.1 seconds (target region).*

![Switching one text style off on st in an isolated X11 window (test demo)](../media/2b/2b65167df00fb30a413eca52d088111d35a81a341244df3090be95976bc5a202.png)

![Switching one text style off on st in an isolated X11 window (test demo)](../media/22/22c2cb942ea4777e4a2c014bcf5be861097eab40064dbc5c3f1f2d3b0437abbd.png)

![Switching one text style off on st in an isolated X11 window (test demo)](../media/22/22c2cb942ea4777e4a2c014bcf5be861097eab40064dbc5c3f1f2d3b0437abbd.png)

![Switching one text style off on st in an isolated X11 window (test demo)](../media/12/12539dc95a73a2c2b36891464af2576b1bdbae2ed3039469d7424a82f8a9b06e.png)

![Switching one text style off on st in an isolated X11 window (test demo)](../media/2b/2b65167df00fb30a413eca52d088111d35a81a341244df3090be95976bc5a202.png)

![Switching one text style off on st in an isolated X11 window (test code-25)](../media/1a/1ae515a1f916a3a7ef1dc90ce8584359c9f345784671b14b61f88faaa890929a.png)

![Switching one text style off on st in an isolated X11 window (test code-25)](../media/6b/6bd7518165fe59beb5f5958f76c4fce5274ca92f91417c8f81ffa76bc0bb7918.png)

![Switching one text style off on st in an isolated X11 window (test code-25)](../media/6b/6bd7518165fe59beb5f5958f76c4fce5274ca92f91417c8f81ffa76bc0bb7918.png)

![Switching one text style off on st in an isolated X11 window (test code-25)](../media/be/beee96cb0d75eef3a091aa4341be11e3b298e6ce5a1120b2f4fe701a63f92316.png)

![Switching one text style off on st in an isolated X11 window (test code-25)](../media/1a/1ae515a1f916a3a7ef1dc90ce8584359c9f345784671b14b61f88faaa890929a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/sgr/sgr-cancel-codes-clear-one-rendition/README.md)

<sub>`ecma-48/sgr/sgr-cancel-codes-clear-one-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo` ✅, `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T183734Z-f4b8`, primary cold run of a paired acquisition, recorded 2026-12-22T18:37:34Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75017e33b69c961085131173b4396e6937bdd310`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 29bd00ffddd5d738550956d7087017d97d28341a5a3013d7b6d6bd78d27e0380.
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-22`: Readback: screen checksum (DECRQCRA) read through the screen copy and both phases of the style chart; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-24`: Readback: screen checksum (DECRQCRA) read through the screen copy and both phases of the style chart; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-27`: Readback: screen checksum (DECRQCRA) read through the screen copy and both phases of the style chart; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#demo`: Readback: screen checksum (DECRQCRA) read through the screen copy and both phases of the style chart; Readback: screen grid attributes
- Note from test `ecma-48/sgr/sgr-cancel-codes-clear-one-rendition#code-25`: Readback: screen checksum (DECRQCRA) read through the screen copy and both phases of the style chart; Readback: screen grid attributes
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on st in an isolated X11 window (test demo)](../media/6b/6b9e369b3dd63b117bf2080e563c4282923aab872e59d82c7270148530ae719d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status verified · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111745Z-a28b`, single session with resets between cases, recorded 2026-12-19T11:17:45Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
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
| ecma-48 | 100% (18/18) | 100% (18/18) | 18 | 18 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | 100% (18/18) | 100% (18/18) | 18 | 18 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| ecma-48 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-22T183734Z-f4b8`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- Run `2026-12-22T182332Z-29e8`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-12-19T111745Z-a28b`: single session with resets between cases · no level limit · 15 behaviours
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
