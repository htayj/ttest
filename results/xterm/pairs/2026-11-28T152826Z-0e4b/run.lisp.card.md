# How Native xterm in an isolated X11 window did against xterm, the terminal (default VT420 personality plus its own extensions)

Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 14 behaviours: 14 pass.

<sub>ttest scorecard · terminal `xterm` 412 · standard `xterm-terminal`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ✅ pass | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ✅ pass | [Asking for a checksum of part of the screen](#dec-vt420-checksum-decrqcra-echoes-request-id) | A program can ask the terminal for a checksum, a single number computed from the characters in a block of the screen, and tag the question with a number of its own; the answer carries the same tag, so the program can match answers to questions. |
| ✅ pass | [The same text gives the same checksum](#dec-vt420-checksum-decrqcra-same-text-same-sum) | A checksum is only useful if the same screen contents always give the same number. |
| ✅ pass | [A single changed letter changes the checksum](#dec-vt420-checksum-decrqcra-one-cell-changes-sum) | A checksum is only useful if it notices changes. |
| ✅ pass | [Inserting blank columns](#dec-vt420-edit-decic-inserts-columns) | A program can open a blank column, or several, down the whole height of the scrolling area in one request: everything to the right of the cursor column shifts right on every line at once. |
| ✅ pass | [Deleting columns](#dec-vt420-edit-decdc-deletes-columns) | A program can remove a column, or several, down the whole height of the scrolling area in one request: everything to the right closes up on every line at once. |
| ✅ pass | [Setting the page width to 80 or 132 columns without clearing the screen](#dec-vt420-geometry-decscpp-selects-132-columns) | A program can ask for a wide screen of 132 columns, for tables and listings with long lines, and for the usual 80 columns again afterwards. |
| ✅ pass | [Making the page taller](#dec-vt420-geometry-decslpp-sets-lines-per-page) | A program can ask for pages with more lines than the usual 24, for example 36, so that more text fits on one page. |
| ✅ pass | [Showing more lines on the screen](#dec-vt420-geometry-decsnls-sets-lines-per-screen) | A VT420 can fit more lines on the screen by switching to a smaller font. |
| ✅ pass | [Backarrow can send Backspace or Delete](#dec-vt420-keyboard-decbkm-selects-backarrow-byte) | The demo taps Backspace twice. |
| ✅ pass | [Asking how much of the page is on view](#dec-vt420-reports-decrqde-reports-displayed-extent) | A program can ask the terminal how many lines and columns of the current page are on the screen, which part of the page is showing, and which page it is. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/20/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/38/captures/dec-vt100-cursor-cup-honours-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: (:route :checksum); cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/35/captures/dec-vt100-reports-cpr-honours-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#home-of-region`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#demo`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ✅ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/41/captures/dec-vt220-level-decscl-performs-soft-reset--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ✅, `dec-vt220/level/decscl-performs-soft-reset#margins` ✅, `dec-vt220/level/decscl-performs-soft-reset#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 4
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 4
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: (:route :checksum); reprobed after DECSCL: level 4
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-checksum-decrqcra-echoes-request-id"></a>

## ✅ Asking for a checksum of part of the screen

A program can ask the terminal for a checksum, a single number computed from the characters in a block of the screen, and tag the question with a number of its own; the answer carries the same tag, so the program can match answers to questions. Test tools use this to check what is on the screen without seeing it.

**What you should see:** The line "Terminal answered:" shows a checksum report for row 8, columns 1 to 12, tagged "pid 11" like the request, with some value after it, as the line "Correct answer:" above it describes. The value itself does not matter here. "(no answer)" means the terminal does not report checksums; a different pid means it lost the request's tag.

![Asking for a checksum of part of the screen on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/2/captures/dec-vt420-checksum-decrqcra-echoes-request-id--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-echoes-request-id/README.md)

<sub>`dec-vt420/checksum/decrqcra-echoes-request-id` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-echoes-request-id#reply-shape` ✅, `dec-vt420/checksum/decrqcra-echoes-request-id#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-checksum-decrqcra-same-text-same-sum"></a>

## ✅ The same text gives the same checksum

A checksum is only useful if the same screen contents always give the same number. Asked for checksums of two places on the screen that hold identical text, the terminal must report the same value for both.

**What you should see:** Rows 8 and 10 both read "Hello, world". Below the line "Terminal answered:" the terminal's checksum for row 8 is shown as "value" and its checksum for row 10 as "other-value": the two numbers must be the same. Different numbers mean the checksum depends on something other than the text; "(no answer)" means the terminal does not report checksums.

![The same text gives the same checksum on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/5/captures/dec-vt420-checksum-decrqcra-same-text-same-sum--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-same-text-same-sum/README.md)

<sub>`dec-vt420/checksum/decrqcra-same-text-same-sum` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-same-text-same-sum#equal` ✅, `dec-vt420/checksum/decrqcra-same-text-same-sum#equal-with-offset` ✅, `dec-vt420/checksum/decrqcra-same-text-same-sum#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-checksum-decrqcra-one-cell-changes-sum"></a>

## ✅ A single changed letter changes the checksum

A checksum is only useful if it notices changes. Asked for checksums of two places on the screen whose text differs in just one letter, the terminal must report different values.

**What you should see:** Row 8 reads "Hello, world" and row 10 "Hello, World", with a capital W. Below the line "Terminal answered:" the terminal's checksum for row 8 is shown as "value" and its checksum for row 10 as "other-value": the two numbers must differ. Equal numbers mean the checksum missed the change; "(no answer)" means the terminal does not report checksums.

![A single changed letter changes the checksum on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/8/captures/dec-vt420-checksum-decrqcra-one-cell-changes-sum--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/checksum/decrqcra-one-cell-changes-sum/README.md)

<sub>`dec-vt420/checksum/decrqcra-one-cell-changes-sum` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs` ✅, `dec-vt420/checksum/decrqcra-one-cell-changes-sum#differs-by-blank` ✅, `dec-vt420/checksum/decrqcra-one-cell-changes-sum#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-edit-decic-inserts-columns"></a>

## ✅ Inserting blank columns

A program can open a blank column, or several, down the whole height of the scrolling area in one request: everything to the right of the cursor column shifts right on every line at once. Spreadsheets and tables use it to add a column without redrawing every row.

**What you should see:** Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, a three-column gap has opened between J and K, so the letters from K onwards sit three columns further right. The top and bottom rows of the alphabet lie outside the margins and are unchanged, with no gap. If no gap appears, the request was ignored; if the gap shows on every row, the margins were ignored.

![Inserting blank columns on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/12/captures/dec-vt420-edit-decic-inserts-columns--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/edit/decic-inserts-columns/README.md)

<sub>`dec-vt420/edit/decic-inserts-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/edit/decic-inserts-columns#insert` ✅, `dec-vt420/edit/decic-inserts-columns#within-top-bottom-margins` ✅, `dec-vt420/edit/decic-inserts-columns#outside-margins-ignored` ✅, `dec-vt420/edit/decic-inserts-columns#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt420/edit/decic-inserts-columns#insert`: (:route :checksum)
- Note from test `dec-vt420/edit/decic-inserts-columns#within-top-bottom-margins`: (:route :checksum)
- Note from test `dec-vt420/edit/decic-inserts-columns#outside-margins-ignored`: (:route :checksum)
- Note from test `dec-vt420/edit/decic-inserts-columns#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-edit-decdc-deletes-columns"></a>

## ✅ Deleting columns

A program can remove a column, or several, down the whole height of the scrolling area in one request: everything to the right closes up on every line at once. Spreadsheets and tables use it to remove a column without redrawing every row.

**What you should see:** Seven rows of the alphabet, one under another. On the five middle rows, which lie inside the top and bottom margins, the letters K, L and M have been removed, so N follows J directly. The top and bottom rows lie outside the margins and still show the whole alphabet. If K, L and M are still on the middle rows, the request was ignored; if they are missing from every row, the margins were ignored.

![Deleting columns on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/16/captures/dec-vt420-edit-decdc-deletes-columns--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/edit/decdc-deletes-columns/README.md)

<sub>`dec-vt420/edit/decdc-deletes-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/edit/decdc-deletes-columns#delete` ✅, `dec-vt420/edit/decdc-deletes-columns#within-top-bottom-margins` ✅, `dec-vt420/edit/decdc-deletes-columns#outside-margins-ignored` ✅, `dec-vt420/edit/decdc-deletes-columns#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt420/edit/decdc-deletes-columns#delete`: (:route :checksum)
- Note from test `dec-vt420/edit/decdc-deletes-columns#within-top-bottom-margins`: (:route :checksum)
- Note from test `dec-vt420/edit/decdc-deletes-columns#outside-margins-ignored`: (:route :checksum)
- Note from test `dec-vt420/edit/decdc-deletes-columns#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-geometry-decscpp-selects-132-columns"></a>

## ✅ Setting the page width to 80 or 132 columns without clearing the screen

A program can ask for a wide screen of 132 columns, for tables and listings with long lines, and for the usual 80 columns again afterwards. Unlike the older switch for the same purpose, this request does not clear the screen.

**What you should see:** The screen is wide: on row 8 the sentence "the screen is 132 columns wide -&gt;|" ends with its bar in the last column, 132, at the far right. The line "Terminal answered:" must match the line "Correct answer: row 8, column 132" above it. If the screen stayed 80 columns wide, the sentence is crammed against the right edge of an ordinary-width screen and the terminal answers column 80.

![Setting the page width to 80 or 132 columns without clearing the screen on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/23/captures/dec-vt420-geometry-decscpp-selects-132-columns--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/geometry/decscpp-selects-132-columns/README.md)

<sub>`dec-vt420/geometry/decscpp-selects-132-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/geometry/decscpp-selects-132-columns#wide` ✅, `dec-vt420/geometry/decscpp-selects-132-columns#default-is-80` ✅, `dec-vt420/geometry/decscpp-selects-132-columns#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-geometry-decslpp-sets-lines-per-page"></a>

## ✅ Making the page taller

A program can ask for pages with more lines than the usual 24, for example 36, so that more text fits on one page. On a VT420 the page lives in the terminal's memory and the screen shows the part around the cursor; terminals in a window simply grow taller.

**What you should see:** The page is 36 lines long: the line "this is line 36, the last line of the page" sits on the bottom row, with the cursor on it, and the report under "Correct answer:" says row 36. If the page stayed 24 lines long, that line ends up on row 24 and the report says row 24.

![Making the page taller on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/25/captures/dec-vt420-geometry-decslpp-sets-lines-per-page--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/geometry/decslpp-sets-lines-per-page/README.md)

<sub>`dec-vt420/geometry/decslpp-sets-lines-per-page` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/geometry/decslpp-sets-lines-per-page#thirty-six` ✅, `dec-vt420/geometry/decslpp-sets-lines-per-page#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-geometry-decsnls-sets-lines-per-screen"></a>

## ✅ Showing more lines on the screen

A VT420 can fit more lines on the screen by switching to a smaller font. It chooses among sizes that fit 24, 39 or 49 lines of text, but shows no more text than the page holds. Here a program asks to see all 36 lines of a 36-line page, then checks how many are actually on view.

**What you should see:** The screen shows 36 lines. The terminal was asked how much of the page it displays, and the line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ 3 6 ; 8 0 ; 1 ; 1 ; 1 " w: 36 lines and 80 columns, starting at line 1, column 1 of page 1. An answer starting with 24 means the screen still shows 24 lines.

![Showing more lines on the screen on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/29/captures/dec-vt420-geometry-decsnls-sets-lines-per-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/geometry/decsnls-sets-lines-per-screen/README.md)

<sub>`dec-vt420/geometry/decsnls-sets-lines-per-screen` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/geometry/decsnls-sets-lines-per-screen#twenty-four-then-thirty-six` ✅, `dec-vt420/geometry/decsnls-sets-lines-per-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-keyboard-decbkm-selects-backarrow-byte"></a>

## ✅ Backarrow can send Backspace or Delete

The demo taps Backspace twice. Backarrow mode set sends byte 8; mode reset sends byte 127. Neither byte is printed directly: the page spells out the captured bytes.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Backarrow can send Backspace or Delete on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/31/captures/dec-vt420-keyboard-decbkm-selects-backarrow-byte--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/keyboard/decbkm-selects-backarrow-byte/README.md)

<sub>`dec-vt420/keyboard/decbkm-selects-backarrow-byte` · status draft · tests `dec-vt420/keyboard/decbkm-selects-backarrow-byte#scored` ✅, `dec-vt420/keyboard/decbkm-selects-backarrow-byte#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-reports-decrqde-reports-displayed-extent"></a>

## ✅ Asking how much of the page is on view

A program can ask the terminal how many lines and columns of the current page are on the screen, which part of the page is showing, and which page it is. Programs use the answer to find out the size of the window they are drawing in.

**What you should see:** The terminal was asked how much of the page it shows. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ 2 4 ; 8 0 ; 1 ; 1 ; 1 " w: 24 lines and 80 columns, starting at column 1, line 1, of page 1. "(no answer)" means the terminal does not support the request; other numbers mean it reported the wrong size or position.

![Asking how much of the page is on view on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T152826Z-0e4b/1/27/captures/dec-vt420-reports-decrqde-reports-displayed-extent--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/reports/decrqde-reports-displayed-extent/README.md)

<sub>`dec-vt420/reports/decrqde-reports-displayed-extent` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/decrqde-reports-displayed-extent#extent` ✅, `dec-vt420/reports/decrqde-reports-displayed-extent#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is less certain. Neither set counts behaviours awaiting re-verification.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-terminal | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-terminal | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt420 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?64;1;2;6;9;15;16;17;18;21;22;28;29c` |
| secondary device attributes (DA2) | `>41;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 4 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:answered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)` |

<details><summary>About this capture</summary>

- Run `2026-11-28T152826Z-0e4b`, whole run, recorded 2026-11-28T15:28:26Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>
