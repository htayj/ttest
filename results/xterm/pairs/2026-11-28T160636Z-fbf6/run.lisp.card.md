# How Native xterm in an isolated X11 window did against xterm, the terminal (default VT420 personality plus its own extensions)

Native xterm running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

This run recorded outcomes for 21 behaviours: 18 pass, 3 fail.

<sub>ttest scorecard · terminal `xterm` 412 · standard `xterm-terminal`</sub>

Scope: cross-check only; this terminal does not declare this claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Setting a tab stop](#ecma-48-tabs-hts-sets-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. |
| ✅ pass | [Removing all tab stops](#ecma-48-tabs-tbc-three-clears-all-stops) | A program can remove every tab stop at once, so it can then set exactly the stops it wants. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Asking where the scrolling area is](#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. |
| ✅ pass | [Asking which text style is switched on](#dec-vt320-reports-decrqss-reports-graphic-rendition) | Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. |
| ✅ pass | [Asking whether new text is protected from erasing](#dec-vt320-reports-decrqss-reports-character-protection) | A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. |
| ✅ pass | [Asking about a setting the terminal cannot report](#dec-vt320-reports-decrqss-unknown-request-has-no-data) | When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. |
| ❌ fail | [The first digit of a settings report says whether the question made sense](#dec-vt320-reports-decrpss-valid-flag-is-zero) | Every answer to a settings question starts with a digit saying whether the question was understood. |
| ✅ pass | [Asking for the saved-cursor details: origin mode and the waiting wrap](#dec-vt320-reports-deccir-reports-origin-and-wrap-flags) | The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. |
| ✅ pass | [Asking for the saved-cursor details: the text style](#dec-vt320-reports-deccir-reports-graphic-rendition) | The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. |
| ✅ pass | [Asking for the saved-cursor details: the character sets](#dec-vt320-reports-deccir-reports-character-sets) | A terminal keeps up to four character sets loaded, such as ordinary letters and the line-drawing set used for boxes, and switches between them. |
| ✅ pass | [Asking where the tab stops are](#dec-vt320-reports-dectabsr-lists-tab-stops) | The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. |
| ✅ pass | [Putting back a saved list of tab stops](#dec-vt320-reports-decrsps-restores-tab-stops) | A program that has asked for the list of tab stops can later send the same list back, and the terminal sets exactly those stops again. |
| ❌ fail | [Asking which set of accented letters the user prefers](#dec-vt320-reports-decrqupss-reports-supplemental-set) | A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. |
| ❌ fail | [Asking whether saved-cursor text is protected from erasing](#dec-vt320-reports-deccir-reports-character-protection) | The full cursor report includes whether newly written text is protected from selective erasing. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/49/captures/ecma-48-cursor-cup--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/4/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/52/captures/ecma-48-tabs-hts-sets-tab-stop--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/54/captures/ecma-48-tabs-tbc-three-clears-all-stops--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/26/captures/dec-vt100-cursor-cup-clamps-to-screen--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: (:route :checksum)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: (:route :checksum)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/36/captures/dec-vt100-cursor-cup-honours-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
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

![Cursor reports inside a scrolling region (origin mode) on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/33/captures/dec-vt100-reports-cpr-honours-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#home-of-region`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#demo`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner (or at the top of the region when origin mode is on), so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark a region, rows 5 to 10, and the letter O covers the dot at the start of row 5: it was written after the region was set again with origin mode on. When setting a region leaves the cursor where it was, H and O appear near the bottom of the screen and the dots stay visible.

![Setting a scrolling region sends the cursor home on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/7/captures/dec-vt100-scroll-decstbm-homes-cursor--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-set` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset`: (:route :checksum)
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-set`: cursor clauses skipped on the checksum route: CPR is relative to the margins unless DECRQM shows origin mode reset
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/29/captures/dec-vt100-wrap-decawm-pending-wrap--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Note from test `dec-vt100/wrap/decawm-pending-wrap#advance`: (:route :checksum)
- Note from test `dec-vt100/wrap/decawm-pending-wrap#mid-screen`: (:route :checksum)
- Note from test `dec-vt100/wrap/decawm-pending-wrap#demo`: (:route :checksum)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-top-and-bottom-margins"></a>

## ✅ Asking where the scrolling area is

A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. It can also ask the terminal where that area currently is, which lets it borrow the screen, change the area, and put it back afterwards.

**What you should see:** The scrolling area was set to rows 6 to 12, shown by the bracket on the right, and the terminal was asked where it is: the line "Terminal answered:" must start with "DECRQSS "r" answered "6;12r"", like the correct answer above it (a "(flag …)" number after it is not part of this check). Other numbers mean the terminal reports the wrong area; "answered nothing" or "(no answer)" means it did not report it.

![Asking where the scrolling area is on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/10/captures/dec-vt320-reports-decrqss-reports-top-and-bottom-margins--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-top-and-bottom-margins/README.md)

<sub>`dec-vt320/reports/decrqss-reports-top-and-bottom-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#three-to-ten` ✅, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#five-to-twenty` ✅, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-graphic-rendition"></a>

## ✅ Asking which text style is switched on

Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. A program can ask which styles are on at the moment, so that it can write something in its own style and then return to the one that was in use.

**What you should see:** The word "Sample" is written bold, underlined and in reverse colours, and the terminal was asked which styles were on while it was written. The line "Terminal answered:" must name the same numbers as the correct answer above it, 0, 1, 4 and 7, in any order (a "(flag …)" number after it is not part of this check). Missing or extra numbers mean the terminal reports styles wrongly; "answered nothing" or "(no answer)" means it did not report them.

![Asking which text style is switched on on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/14/captures/dec-vt320-reports-decrqss-reports-graphic-rendition--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/decrqss-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-graphic-rendition#bold-underline-reverse` ✅, `dec-vt320/reports/decrqss-reports-graphic-rendition#blink` ✅, `dec-vt320/reports/decrqss-reports-graphic-rendition#normal` ✅, `dec-vt320/reports/decrqss-reports-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-character-protection"></a>

## ✅ Asking whether new text is protected from erasing

A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. The program can ask whether that protection is switched on for the text it writes next.

**What you should see:** Protection was switched on and the terminal was asked about it: the line "Terminal answered:" must start with "DECRQSS "\\"q" answered "1\\"q"". Protection was then switched off and the second answer must start with "0\\"q" (or "2\\"q", which means the same). A "(flag …)" number after either is not part of this check. Swapped numbers mean the terminal reports protection wrongly; "answered nothing" or "(no answer)" means it did not report it. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether new text is protected from erasing on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/17/captures/dec-vt320-reports-decrqss-reports-character-protection--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-character-protection/README.md)

<sub>`dec-vt320/reports/decrqss-reports-character-protection` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-character-protection#on` ✅, `dec-vt320/reports/decrqss-reports-character-protection#off` ✅, `dec-vt320/reports/decrqss-reports-character-protection#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-unknown-request-has-no-data"></a>

## ✅ Asking about a setting the terminal cannot report

When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. Programs rely on that to tell "not supported" apart from a real value, and to avoid waiting for an answer that never comes.

**What you should see:** The terminal was asked for a setting named "z", which no DEC terminal has. The line "Terminal answered:" must read "DECRQSS "z" answered nothing", like the correct answer above it; the "(flag …)" number after it is not part of this check. Any quoted text after "answered" means the terminal invented a value; "(no answer)" means it did not reply at all.

![Asking about a setting the terminal cannot report on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/19/captures/dec-vt320-reports-decrqss-unknown-request-has-no-data--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqss-unknown-request-has-no-data/README.md)

<sub>`dec-vt320/reports/decrqss-unknown-request-has-no-data` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final` ✅, `dec-vt320/reports/decrqss-unknown-request-has-no-data#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrpss-valid-flag-is-zero"></a>

## ❌ The first digit of a settings report says whether the question made sense

Every answer to a settings question starts with a digit saying whether the question was understood. The VT320's manuals say 0 means understood and 1 means not; later DEC documents, the VT420 and xterm use the opposite. A program that reads the digit has to know which convention the terminal follows.

**What you should see:** The terminal was asked for the text style, a setting it knows, and then for a setting named "z", which it does not know. Following the VT320 manuals, the first answer must start ESC P 0 $ r and the second must be exactly ESC P 1 $ r ESC \\, matching the correct answers above them. A terminal that follows DEC's later documents and xterm shows 1 in the first answer; its second line then reads "(not checked: an earlier step failed)", because checking stops at the first wrong answer. "(no answer)" means the terminal did not reply.

![The first digit of a settings report says whether the question made sense on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/22/captures/dec-vt320-reports-decrpss-valid-flag-is-zero--demo.png)

**What went wrong**

- Test *valid*: expected an answer like `ESC P … ESC \ (ST terminator)`; it answered `ESC P 1 $ r 0 m ESC \`
- Test *invalid*: expected an answer like `ESC P ESC \ (ST terminator)`; it answered `ESC P 0 $ r ESC \`
- Test *demo*: expected an answer like `ESC P … ESC \ (ST terminator)`; it answered `ESC P 1 $ r 0 m ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrpss-valid-flag-is-zero/README.md)

<sub>`dec-vt320/reports/decrpss-valid-flag-is-zero` · status disputed · tests `dec-vt320/reports/decrpss-valid-flag-is-zero#valid` ❌, `dec-vt320/reports/decrpss-valid-flag-is-zero#invalid` ❌, `dec-vt320/reports/decrpss-valid-flag-is-zero#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-origin-and-wrap-flags"></a>

## ✅ Asking for the saved-cursor details: origin mode and the waiting wrap

The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. A program that saves and restores the cursor through this report loses those details if the flags are wrong.

**What you should see:** X was written in the last column of row 5 and the terminal was asked for the report at once: the first "Terminal answered:" line must match "DECCIR reports pending-wrap T" (T means yes). Then origin mode was switched on and the report requested again: the second line must match "DECCIR reports origin T". NIL instead of T means the flag is missing from the report; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: origin mode and the waiting wrap on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/41/captures/dec-vt320-reports-deccir-reports-origin-and-wrap-flags--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-origin-and-wrap-flags/README.md)

<sub>`dec-vt320/reports/deccir-reports-origin-and-wrap-flags` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss2` ✅, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss3` ✅, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-wrap` ✅, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#origin` ✅, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-graphic-rendition"></a>

## ✅ Asking for the saved-cursor details: the text style

The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. A program that saves the cursor through this report and later restores it needs these styles reported correctly, or the text it writes afterwards changes appearance.

**What you should see:** Bold and underline were switched on and the report requested: the first "Terminal answered:" line must match "DECCIR reports attrs (:BOLD :UNDERLINE)". Then blinking and reverse colours alone were switched on: the second line must match "DECCIR reports attrs (:BLINK :REVERSE)". A missing or extra name means the report gets the styles wrong; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: the text style on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/45/captures/dec-vt320-reports-deccir-reports-graphic-rendition--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/deccir-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-graphic-rendition#bold-underline` ✅, `dec-vt320/reports/deccir-reports-graphic-rendition#blink-reverse` ✅, `dec-vt320/reports/deccir-reports-graphic-rendition#normal` ✅, `dec-vt320/reports/deccir-reports-graphic-rendition#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-sets"></a>

## ✅ Asking for the saved-cursor details: the character sets

A terminal keeps up to four character sets loaded, such as ordinary letters and the line-drawing set used for boxes, and switches between them. The fuller cursor report says which sets are loaded and which one is in use, so a program can put them back after borrowing the line-drawing set.

**What you should see:** The line-drawing set was loaded as the second set and switched in, which turns the letters l, q and k into the top of a box on row 6. The report was requested then: the line "Terminal answered:" must match "DECCIR reports gl 1, g0 "B", g1 "0"" (set 1 in use; ordinary letters in set 0, line drawing in set 1). Other values mean the report gets the sets wrong; "(no answer)" means the terminal does not send this report.

![Asking for the saved-cursor details: the character sets on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/47/captures/dec-vt320-reports-deccir-reports-character-sets--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-sets/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-sets` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing` ✅, `dec-vt320/reports/deccir-reports-character-sets#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-dectabsr-lists-tab-stops"></a>

## ✅ Asking where the tab stops are

The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. It can also ask the terminal for the list of stops, so it can set its own for a table and put the original ones back afterwards.

**What you should see:** All tab stops were cleared and new ones set at columns 5, 12 and 30, marked by dots on row 6. On row 7 the letters A, B and C were written after tabs and sit under the dots. The line "Terminal answered:" must match "Correct answer: tab stops at 5, 12, 30" above it. Other numbers mean the report lists the wrong stops; "(no answer)" means the terminal does not send this report.

![Asking where the tab stops are on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/57/captures/dec-vt320-reports-dectabsr-lists-tab-stops--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/dectabsr-lists-tab-stops/README.md)

<sub>`dec-vt320/reports/dectabsr-lists-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/dectabsr-lists-tab-stops#three-stops` ✅, `dec-vt320/reports/dectabsr-lists-tab-stops#none` ✅, `dec-vt320/reports/dectabsr-lists-tab-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrsps-restores-tab-stops"></a>

## ✅ Putting back a saved list of tab stops

A program that has asked for the list of tab stops can later send the same list back, and the terminal sets exactly those stops again. This lets a program use its own tab stops for a while and then leave the terminal as it found it.

**What you should see:** All tab stops were cleared, then a saved list naming columns 5, 12 and 30 was sent back. On row 7 the letters A, B and C were written after tabs and must sit under the three dots on row 6. The cursor was then asked where it is after a further tab from column 12: the line "Terminal answered:" must match "Correct answer: row 8, column 30". Letters past the dots, or "row 8, column 80", mean the list was not taken; the letters bunch up at the right edge when no stops were set at all.

![Putting back a saved list of tab stops on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/60/captures/dec-vt320-reports-decrsps-restores-tab-stops--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrsps-restores-tab-stops/README.md)

<sub>`dec-vt320/reports/decrsps-restores-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrsps-restores-tab-stops#tab-walk` ✅, `dec-vt320/reports/decrsps-restores-tab-stops#reported` ✅, `dec-vt320/reports/decrsps-restores-tab-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqupss-reports-supplemental-set"></a>

## ❌ Asking which set of accented letters the user prefers

A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. A program can ask which one is picked, so that it sends accented letters in the codes the terminal will show correctly.

**What you should see:** The terminal, with its factory settings, was asked which extra character set the user prefers. The line "Terminal answered:" must match the correct answer above it, ESC P 0 ! u % 5 ESC \\, which names DEC's own set. ESC P 1 ! u A ESC \\ names the equally valid Latin-1 preference; any other letters after the u name a set that is not a supplemental set at all; "(no answer)" means the terminal does not answer the question.

![Asking which set of accented letters the user prefers on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/62/captures/dec-vt320-reports-decrqupss-reports-supplemental-set--demo.png)

**What went wrong**

- Test *factory-default*: expected an answer like `ESC P % 5 ESC \ (ST terminator) or ESC P A ESC \ (ST terminator)`; it answered `ESC P 0 ! u B ESC \`
- Test *demo*: expected an answer like `ESC P % 5 ESC \ (ST terminator) or ESC P A ESC \ (ST terminator)`; it answered `ESC P 0 ! u B ESC \`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqupss-reports-supplemental-set/README.md)

<sub>`dec-vt320/reports/decrqupss-reports-supplemental-set` · status draft · tests `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default` ❌, `dec-vt320/reports/decrqupss-reports-supplemental-set#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-protection"></a>

## ❌ Asking whether saved-cursor text is protected from erasing

The full cursor report includes whether newly written text is protected from selective erasing. A program saving this report needs that flag to restore the protection correctly.

**What you should see:** Protection is switched on and then off. The two answers should say protected T and protected NIL respectively. A second T means the report kept protection switched on after it was cleared.

![Asking whether saved-cursor text is protected from erasing on Native xterm in an isolated X11 window (test demo)](run.lisp.evidence/2026-11-28T160636Z-fbf6/1/64/captures/dec-vt320-reports-deccir-reports-character-protection--demo.png)

**What went wrong**

- Test *on-and-off*: expected the cursor report to show protected characters off; it showed protected characters on
- Test *demo*: expected the cursor report to show protected characters off; it showed protected characters on

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-protection/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-protection` · status draft · tests `dec-vt320/reports/deccir-reports-character-protection#on-and-off` ❌, `dec-vt320/reports/deccir-reports-character-protection#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
- Terminal `xterm 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `41917a51e1816e26c4ee6df7e331f72a97c39b0e`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment d2fc6e294fa4683053cd8cfa6e302f01575f12fe6118b22d72475d49cd0247f5.
- Exact check for test `dec-vt320/reports/deccir-reports-character-protection#on-and-off`: expected `(:CURSOR-REPORT :PROTECTED NIL)`; observed `(:CURSOR-REPORT :PROTECTED T)`
- Exact check for test `dec-vt320/reports/deccir-reports-character-protection#demo`: expected `(:CURSOR-REPORT :PROTECTED NIL)`; observed `(:CURSOR-REPORT :PROTECTED T)`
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
| xterm-terminal | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt320 (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |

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

- Run `2026-11-28T160636Z-fbf6`, whole run, recorded 2026-11-28T16:06:36Z.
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
