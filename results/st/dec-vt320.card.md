# How st in an isolated X11 window did against DEC VT320 (DEC Level 3)

st running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 31 behaviours: 8 pass, 5 fail, 15 unsupported, 3 unobservable. 1 more rests on a rule that is disputed or unsettled and is not counted. Of the unobservable ones: 2 blocked by another check, 1 not checked yet.

<sub>Verification of the rules themselves: 5 verified; 22 awaiting re-verification; 4 draft; 1 disputed.</sub>

<sub>ttest scorecard · terminal `st` 0.9.3 · standard `dec-vt320`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 31 of the 184 behaviours in [DEC VT320 (DEC Level 3)](../../library/README.md#dec-vt320) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 153 have not been run on st in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Setting a tab stop](#ecma-48-tabs-hts-sets-tab-stop) | Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. |
| ✅ pass | [Removing all tab stops](#ecma-48-tabs-tbc-three-clears-all-stops) | A program can remove every tab stop at once, so it can then set exactly the stops it wants. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ❌ fail | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ❌ fail | [Identifying as a VT300-series terminal](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT320 answers 63, the code for a Level 3 (VT300-series) terminal, followed by numbers for its optional features. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ❌ fail | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ⏸️ blocked by another check | [Imitating a VT100 does not change what the terminal says it is](#dec-vt320-level-da1-keeps-level-three-after-decscl), [In VT100 mode the newer questions go unanswered](#dec-vt320-level-decscl-sixty-one-drops-vt300-reports) | Not scored: they rely on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal. |
| ❌ fail | [Two ways to switch the keypad](#dec-vt320-keyboard-decnkm-selects-keypad-encoding) | The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. |
| 🚫 unsupported | [Asking whether a standard switch is on or off](#dec-vt320-reports-decrqm-ansi-mode-reports-set-or-reset) | Terminals have on/off switches called modes; insert mode, for example, makes new text push the rest of the line to the right instead of writing over it. |
| 🚫 unsupported | [Asking whether one of DEC's own switches is on or off](#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. |
| 🚫 unsupported | [Asking about a switch the terminal does not have](#dec-vt320-reports-decrqm-unknown-mode-answers-zero) | When a program asks about a switch the terminal has never heard of, the terminal should still answer, saying it does not know that switch. |
| 🚫 unsupported | [A switch the terminal cannot turn on says it is fixed off](#dec-vt320-reports-decrqm-hem-answers-permanently-reset) | Some standard switches describe features a terminal does not have. |
| 🚫 unsupported | [Asking where the scrolling area is](#dec-vt320-reports-decrqss-reports-top-and-bottom-margins) | A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. |
| 🚫 unsupported | [Asking which text style is switched on](#dec-vt320-reports-decrqss-reports-graphic-rendition) | Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. |
| 🚫 unsupported | [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level) | A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. |
| 🚫 unsupported | [Asking whether new text is protected from erasing](#dec-vt320-reports-decrqss-reports-character-protection) | A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. |
| 🚫 unsupported | [Asking about a setting the terminal cannot report](#dec-vt320-reports-decrqss-unknown-request-has-no-data) | When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. |
| 🚫 unsupported<sub> · not counted: the rule itself is disputed or unsettled</sub> | [The first digit of a settings report says whether the question made sense](#dec-vt320-reports-decrpss-valid-flag-is-zero) | Every answer to a settings question starts with a digit saying whether the question was understood. |
| 🚫 unsupported | [Asking for the saved-cursor details: the position](#dec-vt320-reports-deccir-reports-cursor-position) | Besides the ordinary "where is the cursor" question, a VT320 can send a fuller report of everything that saving the cursor would remember: its position, the text style, the character sets in use and a few flags. |
| ❔ not checked yet | [Asking for the saved-cursor details: origin mode and the waiting wrap](#dec-vt320-reports-deccir-reports-origin-and-wrap-flags) | The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character.<br>*It relies on “Cursor jumps inside a scrolling region (origin mode)”, which now passes on this terminal; this check has not been run again since.* |
| 🚫 unsupported | [Asking for the saved-cursor details: the text style](#dec-vt320-reports-deccir-reports-graphic-rendition) | The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. |
| 🚫 unsupported | [Asking for the saved-cursor details: the character sets](#dec-vt320-reports-deccir-reports-character-sets) | A terminal keeps up to four character sets loaded, such as ordinary letters and the line-drawing set used for boxes, and switches between them. |
| 🚫 unsupported | [Asking where the tab stops are](#dec-vt320-reports-dectabsr-lists-tab-stops) | The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. |
| ❌ fail | [Putting back a saved list of tab stops](#dec-vt320-reports-decrsps-restores-tab-stops) | A program that has asked for the list of tab stops can later send the same list back, and the terminal sets exactly those stops again. |
| 🚫 unsupported | [Asking which set of accented letters the user prefers](#dec-vt320-reports-decrqupss-reports-supplemental-set) | A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. |
| 🚫 unsupported | [Asking whether saved-cursor text is protected from erasing](#dec-vt320-reports-deccir-reports-character-protection) | The full cursor report includes whether newly written text is protected from selective erasing. |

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

- Run `2026-12-22T145939Z-f75c`, primary cold run of a paired acquisition, recorded 2026-12-22T14:59:39Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6ac6111ebd8a1e22be323924411aff24ae88769dc1fb7ce59914d2e66944eaa4.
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

- Run `2026-12-23T070611Z-21c1`, primary cold run of a paired acquisition, recorded 2026-12-23T07:06:11Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 00a01ad96d077994645c6dd3957609ded3ee9c58d065b7559447073f67660e91.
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

- Run `2026-12-22T145939Z-f75c`, primary cold run of a paired acquisition, recorded 2026-12-22T14:59:39Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6ac6111ebd8a1e22be323924411aff24ae88769dc1fb7ce59914d2e66944eaa4.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on st in an isolated X11 window (test demo)](../media/39/39ed2ecebfab063200cfef3cad735a9fa778656afaeacecf8c0cd406bb701ad1.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status verified · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T145939Z-f75c`, primary cold run of a paired acquisition, recorded 2026-12-22T14:59:39Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6ac6111ebd8a1e22be323924411aff24ae88769dc1fb7ce59914d2e66944eaa4.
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

- Run `2026-12-19T111930Z-cd7b`, single session with resets between cases, recorded 2026-12-19T11:19:30Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on st in an isolated X11 window (test demo)](../media/41/41af45ea8c250db10c06d784a6be9120bc69c9a4efa00ccf3cbc1dc612472353.png)

Screen measurements for test relative-line <img src="../media/f3/f36dfdb1e8c0a2873e8a660421ca74d062dcca9fd77ff11b62a7d49a231e9438.png" alt="cursor on a space" width="240"> <img src="../media/67/670f415146315986c5ea2040b2a32d4989633626e9247555e6f84500d729844d.png" alt="cursor on A" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen" width="240"> <img src="../media/8f/8f702c89e7e8c1a108f9b8549362d56f2419225b014fe3dc9f9cf63acf3237b3.png" alt="before reading the screen" width="240"> <img src="../media/8f/8f702c89e7e8c1a108f9b8549362d56f2419225b014fe3dc9f9cf63acf3237b3.png" alt="after reading the screen" width="240"> <img src="../media/8f/8f702c89e7e8c1a108f9b8549362d56f2419225b014fe3dc9f9cf63acf3237b3.png" alt="before reading the screen" width="240"> <img src="../media/8f/8f702c89e7e8c1a108f9b8549362d56f2419225b014fe3dc9f9cf63acf3237b3.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/8a/8aaea5427811da43d67f470ef88a2cd58451a36e64dcdaa30bf7d29cf3bad418.png" alt="cursor on a space" width="240"> <img src="../media/82/82c6ed6577c93d030294a21c6ddff0951617f9f0f03a636471e420431385e3b7.png" alt="cursor on A" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen" width="240"> <img src="../media/87/875c0801629cacb6c6a49b1e9b7dc5de93edf8145b4d7da06183dc57e7b38a6c.png" alt="before reading the screen" width="240"> <img src="../media/87/875c0801629cacb6c6a49b1e9b7dc5de93edf8145b4d7da06183dc57e7b38a6c.png" alt="after reading the screen" width="240"> <img src="../media/87/875c0801629cacb6c6a49b1e9b7dc5de93edf8145b4d7da06183dc57e7b38a6c.png" alt="before reading the screen" width="240"> <img src="../media/87/875c0801629cacb6c6a49b1e9b7dc5de93edf8145b4d7da06183dc57e7b38a6c.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/1d/1d3499a0543cfb44ab6cbe3f4d76528903e359da7886c269422a773fee268139.png" alt="cursor on a space" width="240"> <img src="../media/f9/f9c1d70ff5aeffd0ddaf9647446e2ed9f6cda31b7ee969466cbb4bad2adbeb86.png" alt="cursor on A" width="240"> <img src="../media/3b/3b76306ea24ba8f086c691ac925180675915bd0132f26f7ef805091d2cf07aa4.png" alt="cursor on a printed character" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen" width="240"> <img src="../media/c2/c29f617062f8bdc304c51554867f4ddf146db68242d169a98d4ac0b3fef00644.png" alt="before reading the screen" width="240"> <img src="../media/c2/c29f617062f8bdc304c51554867f4ddf146db68242d169a98d4ac0b3fef00644.png" alt="after reading the screen" width="240"> <img src="../media/c2/c29f617062f8bdc304c51554867f4ddf146db68242d169a98d4ac0b3fef00644.png" alt="before reading the screen" width="240"> <img src="../media/c2/c29f617062f8bdc304c51554867f4ddf146db68242d169a98d4ac0b3fef00644.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070611Z-21c1`, primary cold run of a paired acquisition, recorded 2026-12-23T07:06:11Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 00a01ad96d077994645c6dd3957609ded3ee9c58d065b7559447073f67660e91.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ❌ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on st in an isolated X11 window (test demo)](../media/74/749bfe66fc74302f8160e5028318ab44ac726a838e5320a5f5b258f94d80c160.png)

Screen measurements for test home-of-region <img src="../media/c9/c97ade592746937170e673f28451caa0429c3ac4a5332b23a36a95cc277b9ff7.png" alt="cursor on a space" width="240"> <img src="../media/6e/6e97c2af15304f5be76837b0aef77c3c40d34ba0bbadbc0a9980bd5d0b7b3079.png" alt="cursor on A" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/1e/1e535ed8427009f567563e0aef666152ec2fc7ebda0f3af0b597a784599dcb8f.png" alt="cursor on a space" width="240"> <img src="../media/2c/2c3f28fd20e668cb87aed7ae00f519cd76b9e20531d5482068124a01afe0345f.png" alt="cursor on A" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/35/35395e30bfc555d2e6f6bef592d86031e396d3954eb00ef46e353f87705f48fe.png" alt="cursor on a space" width="240"> <img src="../media/a0/a053ecd0a4b1c96f4dc58bd4d03445269a9fe9475cd5b0f02a6702263a8ab944.png" alt="cursor on A" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen" width="240">

Screen measurements for test demo <img src="../media/54/540ab1e3dd7f8f827d35accbb681b89cad365a8a1004a0c41a406ffa0112a1e0.png" alt="cursor on a space" width="240"> <img src="../media/42/42ef11e4dd1849702da345a52b8110934d317c833a9573f01b4d49dd0cf46533.png" alt="cursor on A" width="240"> <img src="../media/b0/b05a09bad97688e6dff7221c020c1bb23ada28945b6c5779385efed7f0e5347d.png" alt="cleared screen" width="240"> <img src="../media/a5/a52060af8c021e8588a9e33e9277ac0a82123fc3aef314d3a4c61aab7d0bf05a.png" alt="before reading the screen" width="240"> <img src="../media/a5/a52060af8c021e8588a9e33e9277ac0a82123fc3aef314d3a4c61aab7d0bf05a.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *home-of-region*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 1
- Test *after-relative-motion*: expected the terminal to report the cursor at row 3, column 4; it reported row 7, column 4
- Test *after-margin-clamp*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 1
- Test *demo*: expected an answer like `ESC [ 3 ; 4 R`; it answered `ESC [ 7 ; 4 R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ❌, `dec-vt100/reports/cpr-honours-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070611Z-21c1`, primary cold run of a paired acquisition, recorded 2026-12-23T07:06:11Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 00a01ad96d077994645c6dd3957609ded3ee9c58d065b7559447073f67660e91.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT300-series terminal

Asked what kind of device it is, a VT320 answers 63, the code for a Level 3 (VT300-series) terminal, followed by numbers for its optional features. Programs use the first number to decide whether they can rely on the VT300 series' features, such as the reports that let them save and restore the terminal's settings.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" must start ESC \[ ? 6 3, like the correct answer above it; the numbers after 63 list optional features (for example 1 for 132 columns, 2 for a printer port) and may differ. A first number other than 63, such as 62 for a VT220-class terminal or 1 for a VT100, means the terminal is not identifying as a VT300-series terminal; "(no answer)" means it did not reply.

![Identifying as a VT300-series terminal on st in an isolated X11 window (test demo)](../media/c7/c70544c4aa8f5fa3d71daca9efad5099294f23dd9da243b56c300ed742251196.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 3 ; … c`; it answered `ESC [ ? 6 c`
- Test *demo*: expected an answer like `ESC [ ? 6 3 ; … c`; it answered `ESC [ ? 6 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt320)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt320 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111930Z-cd7b`, single session with resets between cases, recorded 2026-12-19T11:19:30Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on st in an isolated X11 window (test demo)](../media/99/992b27ccb16a5d5e26655526654aa182cc647abe7e1ac3f43cdf27f555fb4d1d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145851Z-2143`, single session with resets between cases, recorded 2026-12-19T14:58:51Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset`: Readback: printed screen contents
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#demo`: Readback: printed screen contents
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

- Run `2026-12-19T111930Z-cd7b`, single session with resets between cases, recorded 2026-12-19T11:19:30Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt100/wrap/decawm-pending-wrap#advance`: Readback: printed screen contents
- Note from test `dec-vt100/wrap/decawm-pending-wrap#mid-screen`: Readback: printed screen contents
- Note from test `dec-vt100/wrap/decawm-pending-wrap#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ❌ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on st in an isolated X11 window (test demo)](../media/79/796a661d70ef8ce3c93a5e843a5b20c2c1d68883f5a4fcdc683c6694a9efcd89.png)

**What went wrong**

- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 10, column 1
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 10, column 2

2 behaviours on this card rely on this one and were not scored: [Imitating a VT100 does not change what the terminal says it is](#dec-vt320-level-da1-keeps-level-three-after-decscl), [In VT100 mode the newer questions go unanswered](#dec-vt320-level-decscl-sixty-one-drops-vt300-reports).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070611Z-21c1`, primary cold run of a paired acquisition, recorded 2026-12-23T07:06:11Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 00a01ad96d077994645c6dd3957609ded3ee9c58d065b7559447073f67660e91.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-keyboard-decnkm-selects-keypad-encoding"></a>

## ❌ Two ways to switch the keypad

The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. Four trials compare the mode commands and the older commands using actual keypad keys.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Two ways to switch the keypad on st in an isolated X11 window (test demo)](../media/23/23184328da18ce9f22cc6f2f82e1b1b38efaa7e33f6c32ac6f2329d60470d269.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC O q`; it sent `ESC [ 4 ~`
- Test *demo*: expected the terminal to send `ESC O q`; it sent `ESC [ 4 ~`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/keyboard/decnkm-selects-keypad-encoding/README.md)

<sub>`dec-vt320/keyboard/decnkm-selects-keypad-encoding` · status draft · tests `dec-vt320/keyboard/decnkm-selects-keypad-encoding#scored` ❌, `dec-vt320/keyboard/decnkm-selects-keypad-encoding#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111930Z-cd7b`, single session with resets between cases, recorded 2026-12-19T11:19:30Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Exact check for test `dec-vt320/keyboard/decnkm-selects-keypad-encoding#scored`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ 4 ~ (fail) [hex: 1B 5B 34 7E] (gui)`
- Exact check for test `dec-vt320/keyboard/decnkm-selects-keypad-encoding#demo`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ 4 ~ (fail) [hex: 1B 5B 34 7E] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-level-da1-keeps-level-three-after-decscl"></a>

## ⏸️ Imitating a VT100 does not change what the terminal says it is

A VT320 can be told to behave like the older VT100, so that old programs work on it. When asked what kind of terminal it is, it should still give its own identity, Level 3, because the answer describes what the terminal can do, not the mode it happens to be in; a program that wants the current mode asks a different question.

**What you should see:** The terminal was told to behave like a VT100 and then asked what kind of device it is. The line "Terminal answered:" must start ESC \[ ? 6 3, like the correct answer above it; the numbers after 63 list optional features and may differ. An answer starting ESC \[ ? 1 ; or ESC \[ ? 6 1 means the terminal changed its identity with the mode; "(no answer)" means it did not reply.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out unobservable on this terminal when this check ran (its newest result is fail), so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt320/level/da1-keeps-level-three-after-decscl/README.md)

<sub>`dec-vt320/level/da1-keeps-level-three-after-decscl` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/level/da1-keeps-level-three-after-decscl#vt100-mode` ⏸️, `dec-vt320/level/da1-keeps-level-three-after-decscl#back-to-level-three` ⏸️, `dec-vt320/level/da1-keeps-level-three-after-decscl#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205758Z-354c`, single cold capture, recorded 2026-12-19T20:57:58Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.

</details>

<a id="dec-vt320-level-decscl-sixty-one-drops-vt300-reports"></a>

## ⏸️ In VT100 mode the newer questions go unanswered

When a VT320 is told to behave like a VT100, it should act like one, including not answering questions a VT100 never knew, such as "is this switch on?" or "give me the full cursor report". Old programs written for the VT100 can then run on it unchanged, and the absence of an answer tells newer programs which mode is in force.

**What you should see:** The terminal was told to behave like a VT100, then asked for the full cursor report and whether automatic wrapping is on. Both "Terminal answered:" lines must read "(no answer)", like the correct answers above them. A reply spelled out on either line means the terminal still answers a question that only exists outside VT100 mode. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out unobservable on this terminal when this check ran (its newest result is fail), so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt320/level/decscl-sixty-one-drops-vt300-reports/README.md)

<sub>`dec-vt320/level/decscl-sixty-one-drops-vt300-reports` · status draft · tests `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqpsr` ⏸️, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqm-dec` ⏸️, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqm-ansi` ⏸️, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205758Z-354c`, single cold capture, recorded 2026-12-19T20:57:58Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.

</details>

<a id="dec-vt320-reports-decrqm-ansi-mode-reports-set-or-reset"></a>

## 🚫 Asking whether a standard switch is on or off

Terminals have on/off switches called modes; insert mode, for example, makes new text push the rest of the line to the right instead of writing over it. A program can ask whether such a switch is on, so that it can change it for a while and afterwards put it back exactly as it found it.

**What you should see:** Insert mode (switch number 4) was switched on and the terminal was asked about it: the line "Terminal answered:" must match the line above it, "Correct answer: DECRQM says 4 is set (1)". Then it was switched off and asked about again, and the second pair of lines must match too, ending in "reset (2)". A terminal that reports the wrong state shows the other word and number; "(no answer)" means it did not answer the question at all. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether a standard switch is on or off on st in an isolated X11 window (test demo)](../media/40/4062fa84c0d9ded39e226af245f3ac249c801e07d12777a86bfaf692aa866495.png)

**What went wrong**

- Test *irm*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *lnm*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#irm` 🚫, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#lnm` 🚫, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205758Z-354c`, single cold capture, recorded 2026-12-19T20:57:58Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.
- Note from test `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#irm`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#lnm`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset"></a>

## 🚫 Asking whether one of DEC's own switches is on or off

Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. A program can ask whether each is on, so that it can restore the terminal exactly as it found it when it finishes.

**What you should see:** Automatic wrapping (DEC switch number 7) was switched off and the terminal was asked about it: the line "Terminal answered:" must match "Correct answer: DECRQM says ?7 is reset (2)" above it. Then wrapping was switched back on and the second pair of lines must match, ending in "set (1)". The wrong word or number means the terminal reports the switch wrongly; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether one of DEC's own switches is on or off on st in an isolated X11 window (test demo)](../media/69/696c09ec561de709c9c77c865aefa361f0bf56136994f7e87741946ef874e0de.png)

**What went wrong**

- Test *decom*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *decawm*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decom` 🚫, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decawm` 🚫, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205758Z-354c`, single cold capture, recorded 2026-12-19T20:57:58Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.
- Note from test `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decom`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decawm`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-unknown-mode-answers-zero"></a>

## 🚫 Asking about a switch the terminal does not have

When a program asks about a switch the terminal has never heard of, the terminal should still answer, saying it does not know that switch. Programs use this to find out which switches exist, and a terminal that stays silent leaves them waiting for an answer that never comes.

**What you should see:** The terminal was asked about standard switch number 99 and DEC switch number 9999, neither of which exists. Each "Terminal answered:" line must match the line above it, ending in "not recognised (0)". "(no answer)" means the terminal ignored the question; any other word means it claimed to know a switch that does not exist. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking about a switch the terminal does not have on st in an isolated X11 window (test demo)](../media/b9/b99743950686db8cda6d1a3f3face80b10ea3e01b99d8ae386e4fb03ca316215.png)

**What went wrong**

- Test *ansi*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *dec*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-unknown-mode-answers-zero/README.md)

<sub>`dec-vt320/reports/decrqm-unknown-mode-answers-zero` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-unknown-mode-answers-zero#ansi` 🚫, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#dec` 🚫, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141424Z-b30f`, single session with resets between cases, recorded 2026-12-19T14:14:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `dec-vt320/reports/decrqm-unknown-mode-answers-zero#ansi`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-unknown-mode-answers-zero#dec`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-unknown-mode-answers-zero#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-hem-answers-permanently-reset"></a>

## 🚫 A switch the terminal cannot turn on says it is fixed off

Some standard switches describe features a terminal does not have. Asked about such a switch, the terminal should say it is off and cannot be turned on, rather than just "off", so a program knows there is no point trying. The VT320 answers this way for switch number 10, which would change the direction in which inserted characters push the rest of the line.

**What you should see:** The terminal was asked about standard switch 10, then told to turn it on and asked again. Both "Terminal answered:" lines must match the lines above them, ending in "permanently reset (4)". "reset (2)" means the terminal does not say the switch is fixed; "set (1)" means it claims to have turned on a feature the VT320 does not have; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![A switch the terminal cannot turn on says it is fixed off on st in an isolated X11 window (test demo)](../media/29/29fc288b121ed0245a8fe3e91485ad00f71a1f18cf7947a1fd864d2c0e1820c9.png)

**What went wrong**

- Test *asked*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *after-set*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-hem-answers-permanently-reset/README.md)

<sub>`dec-vt320/reports/decrqm-hem-answers-permanently-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-hem-answers-permanently-reset#asked` 🚫, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#after-set` 🚫, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141424Z-b30f`, single session with resets between cases, recorded 2026-12-19T14:14:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#asked`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#after-set`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-top-and-bottom-margins"></a>

## 🚫 Asking where the scrolling area is

A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. It can also ask the terminal where that area currently is, which lets it borrow the screen, change the area, and put it back afterwards.

**What you should see:** The scrolling area was set to rows 6 to 12, shown by the bracket on the right, and the terminal was asked where it is: the line "Terminal answered:" must start with "DECRQSS "r" answered "6;12r"", like the correct answer above it (a "(flag …)" number after it is not part of this check). Other numbers mean the terminal reports the wrong area; "answered nothing" or "(no answer)" means it did not report it.

![Asking where the scrolling area is on st in an isolated X11 window (test demo)](../media/23/234ac41ba83091dde76308cf646502ba50e0dc94233122794e208480b8969d79.png)

**What went wrong**

- Test *three-to-ten*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *five-to-twenty*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-top-and-bottom-margins/README.md)

<sub>`dec-vt320/reports/decrqss-reports-top-and-bottom-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#three-to-ten` 🚫, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#five-to-twenty` 🚫, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145851Z-2143`, single session with resets between cases, recorded 2026-12-19T14:58:51Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#three-to-ten`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#five-to-twenty`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-graphic-rendition"></a>

## 🚫 Asking which text style is switched on

Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. A program can ask which styles are on at the moment, so that it can write something in its own style and then return to the one that was in use.

**What you should see:** The word "Sample" is written bold, underlined and in reverse colours, and the terminal was asked which styles were on while it was written. The line "Terminal answered:" must name the same numbers as the correct answer above it, 0, 1, 4 and 7, in any order (a "(flag …)" number after it is not part of this check). Missing or extra numbers mean the terminal reports styles wrongly; "answered nothing" or "(no answer)" means it did not report them.

![Asking which text style is switched on on st in an isolated X11 window (test demo)](../media/c5/c52dc792ada3e20af520d7f2a91a93a7b2e1d627515cd3cb28dc64ac4c7a3aa9.png)

**What went wrong**

- Test *bold-underline-reverse*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *blink*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *normal*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/decrqss-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-graphic-rendition#bold-underline-reverse` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#blink` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#normal` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145851Z-2143`, single session with resets between cases, recorded 2026-12-19T14:58:51Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Note from test `dec-vt320/reports/decrqss-reports-graphic-rendition#bold-underline-reverse`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-graphic-rendition#blink`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-graphic-rendition#normal`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-graphic-rendition#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-conformance-level"></a>

## 🚫 Asking which terminal generation the terminal is imitating

A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. Asking which one is in force tells the program which features it can use right now, because the answer to "what kind of terminal are you" names only the newest generation the terminal is capable of.

**What you should see:** The terminal was switched to VT300 behaviour with 7-bit replies, then asked which level is in force. The line "Terminal answered:" must start with "DECRQSS "\\"p" answered "63;1\\"p"", like the correct answer above it: 63 is Level 3 and 1 means 7-bit replies (a "(flag …)" number after it is not part of this check). A different first number means the terminal reports another level; "answered nothing" or "(no answer)" means it did not report it.

![Asking which terminal generation the terminal is imitating on st in an isolated X11 window (test demo)](../media/76/76bf0094436cd939f3e784f5ff33242f595f6fea88169cf9f777c8034957494c.png)

**What went wrong**

- Test *level-three-seven-bit*: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Test *demo*: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-conformance-level/README.md)

<sub>`dec-vt320/reports/decrqss-reports-conformance-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit` 🚫, `dec-vt320/reports/decrqss-reports-conformance-level#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070611Z-21c1`, primary cold run of a paired acquisition, recorded 2026-12-23T07:06:11Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 00a01ad96d077994645c6dd3957609ded3ee9c58d065b7559447073f67660e91.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit`: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#demo`: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-character-protection"></a>

## 🚫 Asking whether new text is protected from erasing

A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. The program can ask whether that protection is switched on for the text it writes next.

**What you should see:** Protection was switched on and the terminal was asked about it: the line "Terminal answered:" must start with "DECRQSS "\\"q" answered "1\\"q"". Protection was then switched off and the second answer must start with "0\\"q" (or "2\\"q", which means the same). A "(flag …)" number after either is not part of this check. Swapped numbers mean the terminal reports protection wrongly; "answered nothing" or "(no answer)" means it did not report it. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether new text is protected from erasing on st in an isolated X11 window (test demo)](../media/50/505ab9b2781ff3ff23aee7ba8699a13d93c1c9e3d3731095cb350436004382a4.png)

**What went wrong**

- Test *on*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *off*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-character-protection/README.md)

<sub>`dec-vt320/reports/decrqss-reports-character-protection` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-character-protection#on` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#off` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145851Z-2143`, single session with resets between cases, recorded 2026-12-19T14:58:51Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#on`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#off`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-unknown-request-has-no-data"></a>

## 🚫 Asking about a setting the terminal cannot report

When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. Programs rely on that to tell "not supported" apart from a real value, and to avoid waiting for an answer that never comes.

**What you should see:** The terminal was asked for a setting named "z", which no DEC terminal has. The line "Terminal answered:" must read "DECRQSS "z" answered nothing", like the correct answer above it; the "(flag …)" number after it is not part of this check. Any quoted text after "answered" means the terminal invented a value; "(no answer)" means it did not reply at all.

![Asking about a setting the terminal cannot report on st in an isolated X11 window (test demo)](../media/41/41b3bf3f5f29ed04e095889650ef3dbdfe861f881a63c60bb4ba507a242ca7e6.png)

**What went wrong**

- Test *unknown-final*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-unknown-request-has-no-data/README.md)

<sub>`dec-vt320/reports/decrqss-unknown-request-has-no-data` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final` 🚫, `dec-vt320/reports/decrqss-unknown-request-has-no-data#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145851Z-2143`, single session with resets between cases, recorded 2026-12-19T14:58:51Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6859dd05d6fea24ca987dc1e7da47a19f0b5a49b9375fc9f23ee5167bc799eb1.
- Note from test `dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-unknown-request-has-no-data#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrpss-valid-flag-is-zero"></a>

## 🚫 The first digit of a settings report says whether the question made sense

Every answer to a settings question starts with a digit saying whether the question was understood. The VT320's manuals say 0 means understood and 1 means not; later DEC documents, the VT420 and xterm use the opposite. A program that reads the digit has to know which convention the terminal follows.

**What you should see:** The terminal was asked for the text style, a setting it knows, and then for a setting named "z", which it does not know. Following the VT320 manuals, the first answer must start ESC P 0 $ r and the second must be exactly ESC P 1 $ r ESC \\, matching the correct answers above them. A terminal that follows DEC's later documents and xterm shows 1 in the first answer; its second line then reads "(not checked: an earlier step failed)", because checking stops at the first wrong answer. "(no answer)" means the terminal did not reply.

![The first digit of a settings report says whether the question made sense on st in an isolated X11 window (test demo)](../media/79/791e8be8036d5489c4f357796c5dc0e85f8340be75c9deb1eada0b42d91475c5.png)

**What went wrong**

- Test *valid*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *invalid*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrpss-valid-flag-is-zero/README.md)

<sub>`dec-vt320/reports/decrpss-valid-flag-is-zero` · status disputed · tests `dec-vt320/reports/decrpss-valid-flag-is-zero#valid` 🚫, `dec-vt320/reports/decrpss-valid-flag-is-zero#invalid` 🚫, `dec-vt320/reports/decrpss-valid-flag-is-zero#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111930Z-cd7b`, single session with resets between cases, recorded 2026-12-19T11:19:30Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#valid`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#invalid`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-cursor-position"></a>

## 🚫 Asking for the saved-cursor details: the position

Besides the ordinary "where is the cursor" question, a VT320 can send a fuller report of everything that saving the cursor would remember: its position, the text style, the character sets in use and a few flags. A program uses it to save that state and restore it later. This behaviour checks the position part of the report.

**What you should see:** The cursor was put in the gap of the brackets on row 8, column 31, and the terminal was asked for the fuller report. The line "Terminal answered:" must match "Correct answer: DECCIR reports row 8, col 31, page 1" above it. Other numbers mean the report gives the wrong place; "(no answer)" means the terminal does not send this report.

![Asking for the saved-cursor details: the position on st in an isolated X11 window (test demo)](../media/e4/e45dfaccc482bd294a23fe0c8f6e01943999c410c42db65a324a7d55d5011648.png)

**What went wrong**

- Test *mid-screen*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *bottom-right*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-cursor-position/README.md)

<sub>`dec-vt320/reports/deccir-reports-cursor-position` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-cursor-position#mid-screen` 🚫, `dec-vt320/reports/deccir-reports-cursor-position#bottom-right` 🚫, `dec-vt320/reports/deccir-reports-cursor-position#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205758Z-354c`, single cold capture, recorded 2026-12-19T20:57:58Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#mid-screen`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#bottom-right`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-origin-and-wrap-flags"></a>

## ❔ Asking for the saved-cursor details: origin mode and the waiting wrap

The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. A program that saves and restores the cursor through this report loses those details if the flags are wrong.

**What you should see:** X was written in the last column of row 5 and the terminal was asked for the report at once: the first "Terminal answered:" line must match "DECCIR reports pending-wrap T" (T means yes). Then origin mode was switched on and the report requested again: the second line must match "DECCIR reports origin T". NIL instead of T means the flag is missing from the report; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Cursor jumps inside a scrolling region (origin mode)”](#dec-vt100-cursor-cup-honours-origin-mode), which came out unobservable on this terminal when this check ran (its newest result is pass), so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-origin-and-wrap-flags/README.md)

<sub>`dec-vt320/reports/deccir-reports-origin-and-wrap-flags` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss2` ❔, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss3` ❔, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-wrap` ❔, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#origin` ❔, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111930Z-cd7b`, single session with resets between cases, recorded 2026-12-19T11:19:30Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6c8a3913cc4cfe0ade733ab193b821488b89150375e92db10103788ed8483757.

</details>

<a id="dec-vt320-reports-deccir-reports-graphic-rendition"></a>

## 🚫 Asking for the saved-cursor details: the text style

The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. A program that saves the cursor through this report and later restores it needs these styles reported correctly, or the text it writes afterwards changes appearance.

**What you should see:** Bold and underline were switched on and the report requested: the first "Terminal answered:" line must match "DECCIR reports attrs (:BOLD :UNDERLINE)". Then blinking and reverse colours alone were switched on: the second line must match "DECCIR reports attrs (:BLINK :REVERSE)". A missing or extra name means the report gets the styles wrong; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: the text style on st in an isolated X11 window (test demo)](../media/7f/7f2cf1bdc666db0436973f2edcec6aeb54ce7813d031441d0946b79b5b15c831.png)

**What went wrong**

- Test *bold-underline*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *blink-reverse*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *normal*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/deccir-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-graphic-rendition#bold-underline` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#blink-reverse` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#normal` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141424Z-b30f`, single session with resets between cases, recorded 2026-12-19T14:14:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#bold-underline`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#blink-reverse`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#normal`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-sets"></a>

## 🚫 Asking for the saved-cursor details: the character sets

A terminal keeps up to four character sets loaded, such as ordinary letters and the line-drawing set used for boxes, and switches between them. The fuller cursor report says which sets are loaded and which one is in use, so a program can put them back after borrowing the line-drawing set.

**What you should see:** The line-drawing set was loaded as the second set and switched in, which turns the letters l, q and k into the top of a box on row 6. The report was requested then: the line "Terminal answered:" must match "DECCIR reports gl 1, g0 "B", g1 "0"" (set 1 in use; ordinary letters in set 0, line drawing in set 1). Other values mean the report gets the sets wrong; "(no answer)" means the terminal does not send this report.

![Asking for the saved-cursor details: the character sets on st in an isolated X11 window (test demo)](../media/0e/0ea6e1dadfc4f5efc44898785cf7b29106a8a3979dcf81c853e5185e3ef22dd9.png)

**What went wrong**

- Test *g1-line-drawing*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-sets/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-sets` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing` 🚫, `dec-vt320/reports/deccir-reports-character-sets#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141424Z-b30f`, single session with resets between cases, recorded 2026-12-19T14:14:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-character-sets#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-dectabsr-lists-tab-stops"></a>

## 🚫 Asking where the tab stops are

The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. It can also ask the terminal for the list of stops, so it can set its own for a table and put the original ones back afterwards.

**What you should see:** All tab stops were cleared and new ones set at columns 5, 12 and 30, marked by dots on row 6. On row 7 the letters A, B and C were written after tabs and sit under the dots. The line "Terminal answered:" must match "Correct answer: tab stops at 5, 12, 30" above it. Other numbers mean the report lists the wrong stops; "(no answer)" means the terminal does not send this report.

![Asking where the tab stops are on st in an isolated X11 window (test demo)](../media/33/337f638e70745a1a276ad0b76d0f3df670c6069f66ff2daf5db7ed92cef97e7a.png)

**What went wrong**

- Test *three-stops*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Test *none*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/dectabsr-lists-tab-stops/README.md)

<sub>`dec-vt320/reports/dectabsr-lists-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/dectabsr-lists-tab-stops#three-stops` 🚫, `dec-vt320/reports/dectabsr-lists-tab-stops#none` 🚫, `dec-vt320/reports/dectabsr-lists-tab-stops#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205758Z-354c`, single cold capture, recorded 2026-12-19T20:57:58Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.
- Note from test `dec-vt320/reports/dectabsr-lists-tab-stops#three-stops`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Note from test `dec-vt320/reports/dectabsr-lists-tab-stops#none`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Note from test `dec-vt320/reports/dectabsr-lists-tab-stops#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrsps-restores-tab-stops"></a>

## ❌ Putting back a saved list of tab stops

A program that has asked for the list of tab stops can later send the same list back, and the terminal sets exactly those stops again. This lets a program use its own tab stops for a while and then leave the terminal as it found it.

**What you should see:** All tab stops were cleared, then a saved list naming columns 5, 12 and 30 was sent back. On row 7 the letters A, B and C were written after tabs and must sit under the three dots on row 6. The cursor was then asked where it is after a further tab from column 12: the line "Terminal answered:" must match "Correct answer: row 8, column 30". Letters past the dots, or "row 8, column 80", mean the list was not taken; the letters bunch up at the right edge when no stops were set at all.

*No screenshot was captured for this behaviour in this run.*

![Putting back a saved list of tab stops on st in an isolated X11 window (test demo)](../media/ab/ab58eab3042e164143168a84365f9a6655f65ff13d6bfc7a800ffeec216e2f31.png)

**What went wrong**

- Test *reported*: expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80
- Test *tab-walk*: expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80
- Test *demo*: expected the terminal to report the cursor at row 8, column 30; it reported row 8, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrsps-restores-tab-stops/README.md)

<sub>`dec-vt320/reports/decrsps-restores-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrsps-restores-tab-stops#reported` ❌, `dec-vt320/reports/decrsps-restores-tab-stops#tab-walk` ❌, `dec-vt320/reports/decrsps-restores-tab-stops#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T145939Z-f75c`, primary cold run of a paired acquisition, recorded 2026-12-22T14:59:39Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 6ac6111ebd8a1e22be323924411aff24ae88769dc1fb7ce59914d2e66944eaa4.
- Note from test `dec-vt320/reports/decrsps-restores-tab-stops#reported`: After restoring the stops, Tab reached column 80. After explicitly setting a stop at column 5, the same Tab reached column 5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqupss-reports-supplemental-set"></a>

## 🚫 Asking which set of accented letters the user prefers

A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. A program can ask which one is picked, so that it sends accented letters in the codes the terminal will show correctly.

**What you should see:** The terminal, with its factory settings, was asked which extra character set the user prefers. The line "Terminal answered:" must match the correct answer above it, ESC P 0 ! u % 5 ESC \\, which names DEC's own set. ESC P 1 ! u A ESC \\ names the equally valid Latin-1 preference; any other letters after the u name a set that is not a supplemental set at all; "(no answer)" means the terminal does not answer the question.

![Asking which set of accented letters the user prefers on st in an isolated X11 window (test demo)](../media/11/11e78d39efc0029a63084ad5fb14e2d8f769bbe8c9c4918c6234209cde2b78a6.png)

**What went wrong**

- Test *factory-default*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqupss-reports-supplemental-set/README.md)

<sub>`dec-vt320/reports/decrqupss-reports-supplemental-set` · status draft · tests `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default` 🚫, `dec-vt320/reports/decrqupss-reports-supplemental-set#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T205758Z-354c`, single cold capture, recorded 2026-12-19T20:57:58Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 677c87d224641457f1e679820470ffb70337b1b39b36ea4ef612720ab2a49a81.
- Note from test `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrqupss-reports-supplemental-set#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-protection"></a>

## 🚫 Asking whether saved-cursor text is protected from erasing

The full cursor report includes whether newly written text is protected from selective erasing. A program saving this report needs that flag to restore the protection correctly.

**What you should see:** Protection is switched on and then off. The two answers should say protected T and protected NIL respectively. A second T means the report kept protection switched on after it was cleared.

![Asking whether saved-cursor text is protected from erasing on st in an isolated X11 window (test demo)](../media/da/daa63ed633ae37a2201891543461065da194b2cce577e07d7c1d5f011928eee3.png)

**What went wrong**

- Test *on-and-off*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-protection/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-protection` · status draft · tests `dec-vt320/reports/deccir-reports-character-protection#on-and-off` 🚫, `dec-vt320/reports/deccir-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141424Z-b30f`, single session with resets between cases, recorded 2026-12-19T14:14:24Z.
- Terminal `st 0.9.3` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ST; 12 pt; renderer X11 Xft; grid 24 × 80; crop 2 2 800 456; environment 066dc5687627b9afe2f7f78835376dc558c5e04394a377cabc617ba744f8ac22.
- Note from test `dec-vt320/reports/deccir-reports-character-protection#on-and-off`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-character-protection#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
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
| dec-vt320 | 28.6% (8/28) | 90.3% (28/31) | 31 | 8 | 5 | 0 | 15 | 3 | 0 | 0 |
| dec-vt320 (own) | 0% (0/18) | 85.7% (18/21) | 21 | 0 | 3 | 0 | 15 | 3 | 0 | 0 |
| dec-vt220 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (4/5, n<10) | 100% (5/5) | 5 | 4 | 1 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 80% (8/10) | 100% (10/10) | 10 | 8 | 2 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | 0% (0/17) | 85% (17/20) | 20 | 0 | 2 | 0 | 15 | 3 | 0 | 0 |
| cumulative L1–L3 | 28.6% (8/28) | 90.3% (28/31) | 31 | 8 | 5 | 0 | 15 | 3 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt320 | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt320 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L3 | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T070611Z-21c1`: primary cold run of a paired acquisition · no level limit · 5 behaviours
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
- Run `2026-12-22T145939Z-f75c`: primary cold run of a paired acquisition · no level limit · 4 behaviours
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
- Run `2026-12-19T205758Z-354c`: single cold capture · no level limit · 8 behaviours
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
- Run `2026-12-19T145851Z-2143`: single session with resets between cases · no level limit · 5 behaviours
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
- Run `2026-12-19T141424Z-b30f`: single session with resets between cases · no level limit · 5 behaviours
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
- Run `2026-12-19T111930Z-cd7b`: single session with resets between cases · no level limit · 6 behaviours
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
