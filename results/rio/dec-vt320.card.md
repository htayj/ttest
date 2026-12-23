# How Rio in an isolated X11 window did against DEC VT320 (DEC Level 3)

Rio running on a private display with a fixed font and a fresh configuration, drawn by the software Vulkan driver. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 31 behaviours: 11 pass, 6 fail, 11 unsupported, 3 unobservable. 1 more rests on a rule that is disputed or unsettled and is not counted. Of the unobservable ones: 2 blocked by another check, 1 not checked yet.

<sub>Verification of the rules themselves: 5 verified; 22 awaiting re-verification; 4 draft; 1 disputed.</sub>

<sub>ttest scorecard · terminal `rio` 0.5.28 · standard `dec-vt320`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 31 of the 184 behaviours in [DEC VT320 (DEC Level 3)](../../library/README.md#dec-vt320) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 153 have not been run on Rio in an isolated X11 window for this card.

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
| ✅ pass | [Asking whether a standard switch is on or off](#dec-vt320-reports-decrqm-ansi-mode-reports-set-or-reset) | Terminals have on/off switches called modes; insert mode, for example, makes new text push the rest of the line to the right instead of writing over it. |
| ✅ pass | [Asking whether one of DEC's own switches is on or off](#dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset) | Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. |
| ✅ pass | [Asking about a switch the terminal does not have](#dec-vt320-reports-decrqm-unknown-mode-answers-zero) | When a program asks about a switch the terminal has never heard of, the terminal should still answer, saying it does not know that switch. |
| ❌ fail | [A switch the terminal cannot turn on says it is fixed off](#dec-vt320-reports-decrqm-hem-answers-permanently-reset) | Some standard switches describe features a terminal does not have. |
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

![Jumping the cursor to a row and column on Rio in an isolated X11 window (test demo)](../media/77/77502715f28c0aab28b7db650e82f23e12ae727ddebea329708972e2d12b9ed0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T145740Z-f038`, primary cold run of a paired acquisition, recorded 2026-12-22T14:57:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 30d11276a0b9454d1734e327e74b570388d6f9f73705ab3bcfe890d4a36cf1a5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Rio in an isolated X11 window (test demo)](../media/59/5960b36786470052b65233f26d6e89165ab08b4a23959d9f226ac65edf293d51.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070413Z-0262`, primary cold run of a paired acquisition, recorded 2026-12-23T07:04:13Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 13845cb0e7d12c224c8cae2fd8814df3e879ddb0bb3508fc844801c48fca8850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-hts-sets-tab-stop"></a>

## ✅ Setting a tab stop

Tab stops are columns the terminal remembers, like the stops on a typewriter: the tab character moves the cursor forward to the next one. A program can set a stop at the column where the cursor is, so that later tabs line text up in columns of its choosing.

**What you should see:** All tab stops were cleared and new ones were set at columns 12, 30 and 51, marked with v on row 6. On row 8, A, B and C were each written after one tab, starting from column 1, and cover the three dots under the marks. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 12", where the first tab ended. When setting stops fails, the letters land at other columns (often 9, 17, 25 — the usual stops every 8 columns) and the dots stay visible.

![Setting a tab stop on Rio in an isolated X11 window (test demo)](../media/ce/ceddb85245b4f485b42283f23e5a43a222da434c9e0acb4e22a099ca59120174.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/hts-sets-tab-stop/README.md)

<sub>`ecma-48/tabs/hts-sets-tab-stop` · status verified · tests `ecma-48/tabs/hts-sets-tab-stop#tab-reaches-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#from-between-stops` ✅, `ecma-48/tabs/hts-sets-tab-stop#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T145740Z-f038`, primary cold run of a paired acquisition, recorded 2026-12-22T14:57:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 30d11276a0b9454d1734e327e74b570388d6f9f73705ab3bcfe890d4a36cf1a5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-tabs-tbc-three-clears-all-stops"></a>

## ✅ Removing all tab stops

A program can remove every tab stop at once, so it can then set exactly the stops it wants. Programs that print tables of their own layout clear the stops first so leftover stops from an earlier program do not get in the way.

**What you should see:** Tab stops were set at the columns marked x on row 6, then all stops were removed and a single new stop was set at column 40, marked v. On row 8, A was written after one tab from column 1 and covers the dot under the v; no letter lands under an x. The line "Terminal answered:" matches the line above it, "Correct answer: row 8, column 40". When the old stops survive, A lands under the first x (or at column 9, a usual default stop) and the dot stays visible.

![Removing all tab stops on Rio in an isolated X11 window (test demo)](../media/91/9123f596131287acd5964cb93690a596a3bcc76aeef7d9cabdbd2a92ccbf6471.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/tabs/tbc-three-clears-all-stops/README.md)

<sub>`ecma-48/tabs/tbc-three-clears-all-stops` · status verified · tests `ecma-48/tabs/tbc-three-clears-all-stops#only-new-stop-remains` ✅, `ecma-48/tabs/tbc-three-clears-all-stops#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T145740Z-f038`, primary cold run of a paired acquisition, recorded 2026-12-22T14:57:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 30d11276a0b9454d1734e327e74b570388d6f9f73705ab3bcfe890d4a36cf1a5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Rio in an isolated X11 window (test demo)](../media/04/0421e610ee021cfae94f1fa51c03f7afcfec41f061486fadd311269a1daa6a76.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T221105Z-0a78`, single cold capture, recorded 2026-12-20T22:11:05Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment e4289b21d6c98c46990e3c4683ebc8ee53fef4f54ccc69518a878fc423f4fec1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Rio in an isolated X11 window (test demo)](../media/6f/6f11ec110ae6e58c5fac3ed6aef0e9087f398966e71d9eafe99bbc7010fb8067.png)

Screen measurements for test relative-line <img src="../media/44/44373120ad882b340a23e661422b8236d1caba066c5fb035485f70b167f1c391.png" alt="cursor on a space" width="240"> <img src="../media/3f/3fb9b9d2190abf81280828f5e6f4964bd19c90ea4add6a3e6cfb7be8837dd33e.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/7c/7ce7ad34d13e34073e52bb400b9c13bd4402f66fe39a8a4db871e42ebb30fc62.png" alt="before reading the screen" width="240"> <img src="../media/7c/7ce7ad34d13e34073e52bb400b9c13bd4402f66fe39a8a4db871e42ebb30fc62.png" alt="after reading the screen" width="240"> <img src="../media/7c/7ce7ad34d13e34073e52bb400b9c13bd4402f66fe39a8a4db871e42ebb30fc62.png" alt="before reading the screen" width="240"> <img src="../media/7c/7ce7ad34d13e34073e52bb400b9c13bd4402f66fe39a8a4db871e42ebb30fc62.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/00/0080ede17c76bd19663c7d3145ba763cb486e1d53a063e603ed486015c04b56c.png" alt="cursor on a space" width="240"> <img src="../media/56/566384074412e6660b78de75055f9730e5a93a6b9d905bd54ab733fda1ecceb9.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/72/722e5219a05127b2bb9a37ace0fa9fa2ce04104619f2730983f9fbede7ff7ffd.png" alt="before reading the screen" width="240"> <img src="../media/72/722e5219a05127b2bb9a37ace0fa9fa2ce04104619f2730983f9fbede7ff7ffd.png" alt="after reading the screen" width="240"> <img src="../media/72/722e5219a05127b2bb9a37ace0fa9fa2ce04104619f2730983f9fbede7ff7ffd.png" alt="before reading the screen" width="240"> <img src="../media/72/722e5219a05127b2bb9a37ace0fa9fa2ce04104619f2730983f9fbede7ff7ffd.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/a1/a174185545b88f57339e81894acdaf05edaeab56f92c2195cb96065b22cb4ef0.png" alt="cursor on a space" width="240"> <img src="../media/14/1426697809e6233fc2043f99bc45fc98787d3ece87aed89bfd9bd216a423b81c.png" alt="cursor on A" width="240"> <img src="../media/a3/a35f648e52059ab765fe2726f1270fb8209af424aa5dbcd94cdd79d561213fb2.png" alt="cursor on a printed character" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/8e/8e16a764b36582ef002dd2423b2d1925e3d252901ee47be6b97e1a39fe3a491d.png" alt="before reading the screen" width="240"> <img src="../media/8e/8e16a764b36582ef002dd2423b2d1925e3d252901ee47be6b97e1a39fe3a491d.png" alt="after reading the screen" width="240"> <img src="../media/8e/8e16a764b36582ef002dd2423b2d1925e3d252901ee47be6b97e1a39fe3a491d.png" alt="before reading the screen" width="240"> <img src="../media/8e/8e16a764b36582ef002dd2423b2d1925e3d252901ee47be6b97e1a39fe3a491d.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070413Z-0262`, primary cold run of a paired acquisition, recorded 2026-12-23T07:04:13Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 13845cb0e7d12c224c8cae2fd8814df3e879ddb0bb3508fc844801c48fca8850.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ❌ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Rio in an isolated X11 window (test demo)](../media/a5/a5d22b402c8fd10c6fa4c7e5f7c069e790c9f1854ece537b3427eaa2a35ad052.png)

Screen measurements for test home-of-region <img src="../media/f5/f524c39dbfa540ba412f0073f1844c2a4ca9b6760de46be1b69cdd37e3458c20.png" alt="cursor on a space" width="240"> <img src="../media/78/78c56a980921af4c4cb46c687b54613c4cbef6f1642ba501e10e246a8f6a31fa.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="before reading the screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="after reading the screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/2d/2d1fa1467ad8b9238102638c7cdaad49b7871bc4f1d1b4db18e17d14ff8261e0.png" alt="cursor on a space" width="240"> <img src="../media/7d/7d49e7f3e82de85f3feaf0bf9d673e2e985c6f2786b7ac5e25dd3c92c45d21f5.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/ee/ee7fa1a313c33132e1d61df7459e8bd66f4a8581a85a9a4bafd9442dd650cbb2.png" alt="cursor on a space" width="240"> <img src="../media/09/09a9d51b3fa478cc308d6e0ce936168c42f72308c3c0d2b2fee68278a28f456f.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="before reading the screen" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/5f/5fe68dfcface289f2ac5f9b15a5eb83758438e46973966ecaed5c1802ef42c92.png" alt="cursor on a space" width="240"> <img src="../media/a7/a7edebd9082d667197a691574492758fa3304150e994fda3d56217aff81e1410.png" alt="cursor on A" width="240"> <img src="../media/47/473038132d725b637fd5e8ef2b6a30dc10b7c91a772c6e67db3912cf4b6c811d.png" alt="cleared screen" width="240"> <img src="../media/db/db01431b75bf9dc046151d80897b124b6ece9513ef2420241caf248088f276bd.png" alt="before reading the screen" width="240"> <img src="../media/db/db01431b75bf9dc046151d80897b124b6ece9513ef2420241caf248088f276bd.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *home-of-region*: expected the cursor at row 5, column 1; the cursor was at row 1, column 1
- Test *after-relative-motion*: expected the terminal to report the cursor at row 3, column 4; it reported row 7, column 4
- Test *after-margin-clamp*: expected the cursor at row 5, column 1; the cursor was at row 1, column 1
- Test *demo*: expected an answer like `ESC [ 3 ; 4 R`; it answered `ESC [ 7 ; 4 R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ❌, `dec-vt100/reports/cpr-honours-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070413Z-0262`, primary cold run of a paired acquisition, recorded 2026-12-23T07:04:13Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 13845cb0e7d12c224c8cae2fd8814df3e879ddb0bb3508fc844801c48fca8850.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT300-series terminal

Asked what kind of device it is, a VT320 answers 63, the code for a Level 3 (VT300-series) terminal, followed by numbers for its optional features. Programs use the first number to decide whether they can rely on the VT300 series' features, such as the reports that let them save and restore the terminal's settings.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" must start ESC \[ ? 6 3, like the correct answer above it; the numbers after 63 list optional features (for example 1 for 132 columns, 2 for a printer port) and may differ. A first number other than 63, such as 62 for a VT220-class terminal or 1 for a VT100, means the terminal is not identifying as a VT300-series terminal; "(no answer)" means it did not reply.

![Identifying as a VT300-series terminal on Rio in an isolated X11 window (test demo)](../media/17/1790d48849ce23a4c311e9e1bf030e619b230b6a9173e4abccea0b995fdd9a42.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 3 ; … c`; it answered `ESC [ ? 6 2 ; 4 ; 6 ; 2 2 ; 5 2 c`
- Test *demo*: expected an answer like `ESC [ ? 6 3 ; … c`; it answered `ESC [ ? 6 2 ; 4 ; 6 ; 2 2 ; 5 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt320)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt320 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111640Z-47b4`, single session with resets between cases, recorded 2026-12-19T11:16:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on Rio in an isolated X11 window (test demo)](../media/6f/6f0621ce81dfa022c5560b85a40732ae8312c8c701f95c7c83c3202b8888a488.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141321Z-d067`, single session with resets between cases, recorded 2026-12-19T14:13:21Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 345f7d728fd56aa038fc1a552a6ace6a9dbdebbebbe760c85431f67ff602af28.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on Rio in an isolated X11 window (test demo)](../media/a0/a0167f5097ff09e7196cd01d506ab010ce90a12a676e92a8d4a3a5749abd5251.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T221105Z-0a78`, single cold capture, recorded 2026-12-20T22:11:05Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment e4289b21d6c98c46990e3c4683ebc8ee53fef4f54ccc69518a878fc423f4fec1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ❌ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on Rio in an isolated X11 window (test demo)](../media/37/37b05cba2fe3aa87a7329cff4d950bf68d1746ce64d47f84fa3d0d62ac4b0e11.png)

**What went wrong**

- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 10, column 1
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 10, column 2

2 behaviours on this card rely on this one and were not scored: [Imitating a VT100 does not change what the terminal says it is](#dec-vt320-level-da1-keeps-level-three-after-decscl), [In VT100 mode the newer questions go unanswered](#dec-vt320-level-decscl-sixty-one-drops-vt300-reports).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070413Z-0262`, primary cold run of a paired acquisition, recorded 2026-12-23T07:04:13Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 13845cb0e7d12c224c8cae2fd8814df3e879ddb0bb3508fc844801c48fca8850.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 2
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: reprobed after DECSCL: level 2
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-keyboard-decnkm-selects-keypad-encoding"></a>

## ❌ Two ways to switch the keypad

The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. Four trials compare the mode commands and the older commands using actual keypad keys.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Two ways to switch the keypad on Rio in an isolated X11 window (test demo)](../media/29/296958dda908b2fcebeb0f2062531e0ef2ca2c8f0524db817a129917288b5dad.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC O q`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `ESC O q`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/keyboard/decnkm-selects-keypad-encoding/README.md)

<sub>`dec-vt320/keyboard/decnkm-selects-keypad-encoding` · status draft · tests `dec-vt320/keyboard/decnkm-selects-keypad-encoding#scored` ❌, `dec-vt320/keyboard/decnkm-selects-keypad-encoding#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111640Z-47b4`, single session with resets between cases, recorded 2026-12-19T11:16:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Exact check for test `dec-vt320/keyboard/decnkm-selects-keypad-encoding#scored`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
- Exact check for test `dec-vt320/keyboard/decnkm-selects-keypad-encoding#demo`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `ESC [ F (fail) [hex: 1B 5B 46] (gui)`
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

- Run `2026-12-19T204556Z-ad7d`, single cold capture, recorded 2026-12-19T20:45:56Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.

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

- Run `2026-12-19T204556Z-ad7d`, single cold capture, recorded 2026-12-19T20:45:56Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.

</details>

<a id="dec-vt320-reports-decrqm-ansi-mode-reports-set-or-reset"></a>

## ✅ Asking whether a standard switch is on or off

Terminals have on/off switches called modes; insert mode, for example, makes new text push the rest of the line to the right instead of writing over it. A program can ask whether such a switch is on, so that it can change it for a while and afterwards put it back exactly as it found it.

**What you should see:** Insert mode (switch number 4) was switched on and the terminal was asked about it: the line "Terminal answered:" must match the line above it, "Correct answer: DECRQM says 4 is set (1)". Then it was switched off and asked about again, and the second pair of lines must match too, ending in "reset (2)". A terminal that reports the wrong state shows the other word and number; "(no answer)" means it did not answer the question at all. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether a standard switch is on or off on Rio in an isolated X11 window (test demo)](../media/d6/d6a5b07e9bb78a05063f2d7ef5e6404c6d859b81e2e4a8fa4ff2a2c27562e993.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#irm` ✅, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#lnm` ✅, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T204556Z-ad7d`, single cold capture, recorded 2026-12-19T20:45:56Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset"></a>

## ✅ Asking whether one of DEC's own switches is on or off

Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. A program can ask whether each is on, so that it can restore the terminal exactly as it found it when it finishes.

**What you should see:** Automatic wrapping (DEC switch number 7) was switched off and the terminal was asked about it: the line "Terminal answered:" must match "Correct answer: DECRQM says ?7 is reset (2)" above it. Then wrapping was switched back on and the second pair of lines must match, ending in "set (1)". The wrong word or number means the terminal reports the switch wrongly; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether one of DEC's own switches is on or off on Rio in an isolated X11 window (test demo)](../media/61/61f324ad45539826e1c6d76afae0fd7de75bcf08ef9ec0cbc30441c8412348f3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decom` ✅, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decawm` ✅, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T204556Z-ad7d`, single cold capture, recorded 2026-12-19T20:45:56Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-unknown-mode-answers-zero"></a>

## ✅ Asking about a switch the terminal does not have

When a program asks about a switch the terminal has never heard of, the terminal should still answer, saying it does not know that switch. Programs use this to find out which switches exist, and a terminal that stays silent leaves them waiting for an answer that never comes.

**What you should see:** The terminal was asked about standard switch number 99 and DEC switch number 9999, neither of which exists. Each "Terminal answered:" line must match the line above it, ending in "not recognised (0)". "(no answer)" means the terminal ignored the question; any other word means it claimed to know a switch that does not exist. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking about a switch the terminal does not have on Rio in an isolated X11 window (test demo)](../media/40/4027122f1d38d37fe788aedafe76a7dc3c2f98821991bb5b282eb2750a8efda6.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqm-unknown-mode-answers-zero/README.md)

<sub>`dec-vt320/reports/decrqm-unknown-mode-answers-zero` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-unknown-mode-answers-zero#ansi` ✅, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#dec` ✅, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111640Z-47b4`, single session with resets between cases, recorded 2026-12-19T11:16:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-hem-answers-permanently-reset"></a>

## ❌ A switch the terminal cannot turn on says it is fixed off

Some standard switches describe features a terminal does not have. Asked about such a switch, the terminal should say it is off and cannot be turned on, rather than just "off", so a program knows there is no point trying. The VT320 answers this way for switch number 10, which would change the direction in which inserted characters push the rest of the line.

**What you should see:** The terminal was asked about standard switch 10, then told to turn it on and asked again. Both "Terminal answered:" lines must match the lines above them, ending in "permanently reset (4)". "reset (2)" means the terminal does not say the switch is fixed; "set (1)" means it claims to have turned on a feature the VT320 does not have; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![A switch the terminal cannot turn on says it is fixed off on Rio in an isolated X11 window (test demo)](../media/55/55c7abba26857cc7428fa95e9187f3ee29b9dfa7046953898b3e446c20ad3cce.png)

**What went wrong**

- Test *asked*: expected the terminal to report mode `10` as permanently reset; it said it does not recognise that mode
- Test *after-set*: expected the terminal to report mode `10` as permanently reset; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `10` as permanently reset; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-hem-answers-permanently-reset/README.md)

<sub>`dec-vt320/reports/decrqm-hem-answers-permanently-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-hem-answers-permanently-reset#asked` ❌, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#after-set` ❌, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111640Z-47b4`, single session with resets between cases, recorded 2026-12-19T11:16:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Exact check for test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#asked`: expected `(:MODE (:ANSI 10) :PERMANENTLY-RESET)`; observed `(:MODE (:ANSI 10) :NOT-RECOGNISED 0)`
- Exact check for test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#after-set`: expected `(:MODE (:ANSI 10) :PERMANENTLY-RESET)`; observed `(:MODE (:ANSI 10) :NOT-RECOGNISED 0)`
- Exact check for test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#demo`: expected `(:MODE (:ANSI 10) :PERMANENTLY-RESET)`; observed `(:MODE (:ANSI 10) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-top-and-bottom-margins"></a>

## 🚫 Asking where the scrolling area is

A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. It can also ask the terminal where that area currently is, which lets it borrow the screen, change the area, and put it back afterwards.

**What you should see:** The scrolling area was set to rows 6 to 12, shown by the bracket on the right, and the terminal was asked where it is: the line "Terminal answered:" must start with "DECRQSS "r" answered "6;12r"", like the correct answer above it (a "(flag …)" number after it is not part of this check). Other numbers mean the terminal reports the wrong area; "answered nothing" or "(no answer)" means it did not report it.

![Asking where the scrolling area is on Rio in an isolated X11 window (test demo)](../media/49/490b9e99c4026c1ed74a5c5bcbd5aeb2843c48eacc125d0985fe4f92edddc2fd.png)

**What went wrong**

- Test *three-to-ten*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *five-to-twenty*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-top-and-bottom-margins/README.md)

<sub>`dec-vt320/reports/decrqss-reports-top-and-bottom-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#three-to-ten` 🚫, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#five-to-twenty` 🚫, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141321Z-d067`, single session with resets between cases, recorded 2026-12-19T14:13:21Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 345f7d728fd56aa038fc1a552a6ace6a9dbdebbebbe760c85431f67ff602af28.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#three-to-ten`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#five-to-twenty`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-graphic-rendition"></a>

## 🚫 Asking which text style is switched on

Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. A program can ask which styles are on at the moment, so that it can write something in its own style and then return to the one that was in use.

**What you should see:** The word "Sample" is written bold, underlined and in reverse colours, and the terminal was asked which styles were on while it was written. The line "Terminal answered:" must name the same numbers as the correct answer above it, 0, 1, 4 and 7, in any order (a "(flag …)" number after it is not part of this check). Missing or extra numbers mean the terminal reports styles wrongly; "answered nothing" or "(no answer)" means it did not report them.

![Asking which text style is switched on on Rio in an isolated X11 window (test demo)](../media/47/470d091d3365d47d6725eb0d3cf56f67243dbbb073b8f201bcbb2de73d6aa9e8.png)

**What went wrong**

- Test *bold-underline-reverse*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *blink*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *normal*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/decrqss-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-graphic-rendition#bold-underline-reverse` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#blink` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#normal` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141321Z-d067`, single session with resets between cases, recorded 2026-12-19T14:13:21Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 345f7d728fd56aa038fc1a552a6ace6a9dbdebbebbe760c85431f67ff602af28.
- Note from test `dec-vt320/reports/decrqss-reports-graphic-rendition#bold-underline-reverse`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-graphic-rendition#blink`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-graphic-rendition#normal`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-graphic-rendition#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-conformance-level"></a>

## 🚫 Asking which terminal generation the terminal is imitating

A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. Asking which one is in force tells the program which features it can use right now, because the answer to "what kind of terminal are you" names only the newest generation the terminal is capable of.

**What you should see:** The terminal was switched to VT300 behaviour with 7-bit replies, then asked which level is in force. The line "Terminal answered:" must start with "DECRQSS "\\"p" answered "63;1\\"p"", like the correct answer above it: 63 is Level 3 and 1 means 7-bit replies (a "(flag …)" number after it is not part of this check). A different first number means the terminal reports another level; "answered nothing" or "(no answer)" means it did not report it.

![Asking which terminal generation the terminal is imitating on Rio in an isolated X11 window (test demo)](../media/e5/e5fa23808cdfe761febf70be3ef27a7be42d6dc597eff371cacae03705efbadb.png)

**What went wrong**

- Test *level-three-seven-bit*: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Test *demo*: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-conformance-level/README.md)

<sub>`dec-vt320/reports/decrqss-reports-conformance-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit` 🚫, `dec-vt320/reports/decrqss-reports-conformance-level#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070413Z-0262`, primary cold run of a paired acquisition, recorded 2026-12-23T07:04:13Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 13845cb0e7d12c224c8cae2fd8814df3e879ddb0bb3508fc844801c48fca8850.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit`: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#demo`: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-character-protection"></a>

## 🚫 Asking whether new text is protected from erasing

A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. The program can ask whether that protection is switched on for the text it writes next.

**What you should see:** Protection was switched on and the terminal was asked about it: the line "Terminal answered:" must start with "DECRQSS "\\"q" answered "1\\"q"". Protection was then switched off and the second answer must start with "0\\"q" (or "2\\"q", which means the same). A "(flag …)" number after either is not part of this check. Swapped numbers mean the terminal reports protection wrongly; "answered nothing" or "(no answer)" means it did not report it. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether new text is protected from erasing on Rio in an isolated X11 window (test demo)](../media/87/875e2bbcd0cb9462013c263d11e545dce8526d5039caaa7800f1f3fea1a4007f.png)

**What went wrong**

- Test *on*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *off*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-character-protection/README.md)

<sub>`dec-vt320/reports/decrqss-reports-character-protection` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-character-protection#on` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#off` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141321Z-d067`, single session with resets between cases, recorded 2026-12-19T14:13:21Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 345f7d728fd56aa038fc1a552a6ace6a9dbdebbebbe760c85431f67ff602af28.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#on`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#off`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-unknown-request-has-no-data"></a>

## 🚫 Asking about a setting the terminal cannot report

When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. Programs rely on that to tell "not supported" apart from a real value, and to avoid waiting for an answer that never comes.

**What you should see:** The terminal was asked for a setting named "z", which no DEC terminal has. The line "Terminal answered:" must read "DECRQSS "z" answered nothing", like the correct answer above it; the "(flag …)" number after it is not part of this check. Any quoted text after "answered" means the terminal invented a value; "(no answer)" means it did not reply at all.

![Asking about a setting the terminal cannot report on Rio in an isolated X11 window (test demo)](../media/83/8358229ab320838975ec654c5f720c8837a45a266605836f45138bd94e8c899b.png)

**What went wrong**

- Test *unknown-final*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-unknown-request-has-no-data/README.md)

<sub>`dec-vt320/reports/decrqss-unknown-request-has-no-data` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final` 🚫, `dec-vt320/reports/decrqss-unknown-request-has-no-data#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141321Z-d067`, single session with resets between cases, recorded 2026-12-19T14:13:21Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 345f7d728fd56aa038fc1a552a6ace6a9dbdebbebbe760c85431f67ff602af28.
- Note from test `dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-unknown-request-has-no-data#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrpss-valid-flag-is-zero"></a>

## 🚫 The first digit of a settings report says whether the question made sense

Every answer to a settings question starts with a digit saying whether the question was understood. The VT320's manuals say 0 means understood and 1 means not; later DEC documents, the VT420 and xterm use the opposite. A program that reads the digit has to know which convention the terminal follows.

**What you should see:** The terminal was asked for the text style, a setting it knows, and then for a setting named "z", which it does not know. Following the VT320 manuals, the first answer must start ESC P 0 $ r and the second must be exactly ESC P 1 $ r ESC \\, matching the correct answers above them. A terminal that follows DEC's later documents and xterm shows 1 in the first answer; its second line then reads "(not checked: an earlier step failed)", because checking stops at the first wrong answer. "(no answer)" means the terminal did not reply.

![The first digit of a settings report says whether the question made sense on Rio in an isolated X11 window (test demo)](../media/bf/bfa4a06b01533044a0ac88a709411dfe424e155582e4c27f79970a2108afb77d.png)

**What went wrong**

- Test *valid*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *invalid*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrpss-valid-flag-is-zero/README.md)

<sub>`dec-vt320/reports/decrpss-valid-flag-is-zero` · status disputed · tests `dec-vt320/reports/decrpss-valid-flag-is-zero#valid` 🚫, `dec-vt320/reports/decrpss-valid-flag-is-zero#invalid` 🚫, `dec-vt320/reports/decrpss-valid-flag-is-zero#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T111640Z-47b4`, single session with resets between cases, recorded 2026-12-19T11:16:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#valid`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#invalid`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-cursor-position"></a>

## 🚫 Asking for the saved-cursor details: the position

Besides the ordinary "where is the cursor" question, a VT320 can send a fuller report of everything that saving the cursor would remember: its position, the text style, the character sets in use and a few flags. A program uses it to save that state and restore it later. This behaviour checks the position part of the report.

**What you should see:** The cursor was put in the gap of the brackets on row 8, column 31, and the terminal was asked for the fuller report. The line "Terminal answered:" must match "Correct answer: DECCIR reports row 8, col 31, page 1" above it. Other numbers mean the report gives the wrong place; "(no answer)" means the terminal does not send this report.

![Asking for the saved-cursor details: the position on Rio in an isolated X11 window (test demo)](../media/ea/eab05b89b433db2361791f89a65e254f5b3f452eb773b0056d07e76fbf08ee16.png)

**What went wrong**

- Test *mid-screen*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *bottom-right*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-cursor-position/README.md)

<sub>`dec-vt320/reports/deccir-reports-cursor-position` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-cursor-position#mid-screen` 🚫, `dec-vt320/reports/deccir-reports-cursor-position#bottom-right` 🚫, `dec-vt320/reports/deccir-reports-cursor-position#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T204556Z-ad7d`, single cold capture, recorded 2026-12-19T20:45:56Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#mid-screen`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#bottom-right`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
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

- Run `2026-12-19T111640Z-47b4`, single session with resets between cases, recorded 2026-12-19T11:16:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment d775645833d42aae9a51a759a6ac92984da01f1d480fa0e5edae279b791adf00.

</details>

<a id="dec-vt320-reports-deccir-reports-graphic-rendition"></a>

## 🚫 Asking for the saved-cursor details: the text style

The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. A program that saves the cursor through this report and later restores it needs these styles reported correctly, or the text it writes afterwards changes appearance.

**What you should see:** Bold and underline were switched on and the report requested: the first "Terminal answered:" line must match "DECCIR reports attrs (:BOLD :UNDERLINE)". Then blinking and reverse colours alone were switched on: the second line must match "DECCIR reports attrs (:BLINK :REVERSE)". A missing or extra name means the report gets the styles wrong; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: the text style on Rio in an isolated X11 window (test demo)](../media/1a/1a031047c8a0eb6812760a6aaa5235e671dd216137f0038e110b9fd6c2de6b42.png)

**What went wrong**

- Test *bold-underline*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *blink-reverse*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *normal*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/deccir-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-graphic-rendition#bold-underline` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#blink-reverse` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#normal` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141321Z-d067`, single session with resets between cases, recorded 2026-12-19T14:13:21Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 345f7d728fd56aa038fc1a552a6ace6a9dbdebbebbe760c85431f67ff602af28.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#bold-underline`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#blink-reverse`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#normal`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-graphic-rendition#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-sets"></a>

## 🚫 Asking for the saved-cursor details: the character sets

A terminal keeps up to four character sets loaded, such as ordinary letters and the line-drawing set used for boxes, and switches between them. The fuller cursor report says which sets are loaded and which one is in use, so a program can put them back after borrowing the line-drawing set.

**What you should see:** The line-drawing set was loaded as the second set and switched in, which turns the letters l, q and k into the top of a box on row 6. The report was requested then: the line "Terminal answered:" must match "DECCIR reports gl 1, g0 "B", g1 "0"" (set 1 in use; ordinary letters in set 0, line drawing in set 1). Other values mean the report gets the sets wrong; "(no answer)" means the terminal does not send this report.

![Asking for the saved-cursor details: the character sets on Rio in an isolated X11 window (test demo)](../media/ce/ce9bc06c588f264334a8e56ae23df23a98054c614c92f602b5b6a0a119be651c.png)

**What went wrong**

- Test *g1-line-drawing*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-sets/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-sets` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing` 🚫, `dec-vt320/reports/deccir-reports-character-sets#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141321Z-d067`, single session with resets between cases, recorded 2026-12-19T14:13:21Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 345f7d728fd56aa038fc1a552a6ace6a9dbdebbebbe760c85431f67ff602af28.
- Note from test `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-character-sets#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-dectabsr-lists-tab-stops"></a>

## 🚫 Asking where the tab stops are

The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. It can also ask the terminal for the list of stops, so it can set its own for a table and put the original ones back afterwards.

**What you should see:** All tab stops were cleared and new ones set at columns 5, 12 and 30, marked by dots on row 6. On row 7 the letters A, B and C were written after tabs and sit under the dots. The line "Terminal answered:" must match "Correct answer: tab stops at 5, 12, 30" above it. Other numbers mean the report lists the wrong stops; "(no answer)" means the terminal does not send this report.

![Asking where the tab stops are on Rio in an isolated X11 window (test demo)](../media/24/24e62e6b105466ea01e5f9be98705bca433fc09561fa9e4b4ef4277a7250427b.png)

**What went wrong**

- Test *three-stops*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Test *none*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/dectabsr-lists-tab-stops/README.md)

<sub>`dec-vt320/reports/dectabsr-lists-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/dectabsr-lists-tab-stops#three-stops` 🚫, `dec-vt320/reports/dectabsr-lists-tab-stops#none` 🚫, `dec-vt320/reports/dectabsr-lists-tab-stops#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T204556Z-ad7d`, single cold capture, recorded 2026-12-19T20:45:56Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.
- Note from test `dec-vt320/reports/dectabsr-lists-tab-stops#three-stops`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Note from test `dec-vt320/reports/dectabsr-lists-tab-stops#none`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Note from test `dec-vt320/reports/dectabsr-lists-tab-stops#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrsps-restores-tab-stops"></a>

## ❌ Putting back a saved list of tab stops

A program that has asked for the list of tab stops can later send the same list back, and the terminal sets exactly those stops again. This lets a program use its own tab stops for a while and then leave the terminal as it found it.

**What you should see:** All tab stops were cleared, then a saved list naming columns 5, 12 and 30 was sent back. On row 7 the letters A, B and C were written after tabs and must sit under the three dots on row 6. The cursor was then asked where it is after a further tab from column 12: the line "Terminal answered:" must match "Correct answer: row 8, column 30". Letters past the dots, or "row 8, column 80", mean the list was not taken; the letters bunch up at the right edge when no stops were set at all.

*No screenshot was captured for this behaviour in this run.*

![Putting back a saved list of tab stops on Rio in an isolated X11 window (test demo)](../media/49/49f652ac007007aa72c42c2db80a856a7604f0b3bbccd14d854236a2958dca68.png)

**What went wrong**

- Test *reported*: expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80
- Test *tab-walk*: expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80
- Test *demo*: expected the terminal to report the cursor at row 8, column 30; it reported row 8, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrsps-restores-tab-stops/README.md)

<sub>`dec-vt320/reports/decrsps-restores-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrsps-restores-tab-stops#reported` ❌, `dec-vt320/reports/decrsps-restores-tab-stops#tab-walk` ❌, `dec-vt320/reports/decrsps-restores-tab-stops#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T145740Z-f038`, primary cold run of a paired acquisition, recorded 2026-12-22T14:57:40Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 30d11276a0b9454d1734e327e74b570388d6f9f73705ab3bcfe890d4a36cf1a5.
- Note from test `dec-vt320/reports/decrsps-restores-tab-stops#reported`: After restoring the stops, Tab reached column 80. After explicitly setting a stop at column 5, the same Tab reached column 5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqupss-reports-supplemental-set"></a>

## 🚫 Asking which set of accented letters the user prefers

A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. A program can ask which one is picked, so that it sends accented letters in the codes the terminal will show correctly.

**What you should see:** The terminal, with its factory settings, was asked which extra character set the user prefers. The line "Terminal answered:" must match the correct answer above it, ESC P 0 ! u % 5 ESC \\, which names DEC's own set. ESC P 1 ! u A ESC \\ names the equally valid Latin-1 preference; any other letters after the u name a set that is not a supplemental set at all; "(no answer)" means the terminal does not answer the question.

![Asking which set of accented letters the user prefers on Rio in an isolated X11 window (test demo)](../media/8c/8c1ee6e312988750f720f44785d1932cdaa026b0cc6c775dfff5ec25bf0baf44.png)

**What went wrong**

- Test *factory-default*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqupss-reports-supplemental-set/README.md)

<sub>`dec-vt320/reports/decrqupss-reports-supplemental-set` · status draft · tests `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default` 🚫, `dec-vt320/reports/decrqupss-reports-supplemental-set#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T204556Z-ad7d`, single cold capture, recorded 2026-12-19T20:45:56Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 17dc23a07f92e35a3185d6f289cf457b7208f3c1597c2d467beac3a8b7770158.
- Note from test `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrqupss-reports-supplemental-set#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-protection"></a>

## 🚫 Asking whether saved-cursor text is protected from erasing

The full cursor report includes whether newly written text is protected from selective erasing. A program saving this report needs that flag to restore the protection correctly.

**What you should see:** Protection is switched on and then off. The two answers should say protected T and protected NIL respectively. A second T means the report kept protection switched on after it was cleared.

![Asking whether saved-cursor text is protected from erasing on Rio in an isolated X11 window (test demo)](../media/f2/f2c9fbac89152b368b99e874325a7885d18a5363648d6d2a8823cc224486d91c.png)

**What went wrong**

- Test *on-and-off*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-protection/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-protection` · status draft · tests `dec-vt320/reports/deccir-reports-character-protection#on-and-off` 🚫, `dec-vt320/reports/deccir-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141321Z-d067`, single session with resets between cases, recorded 2026-12-19T14:13:21Z.
- Terminal `rio 0.5.28` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: RIO; 12 pt; renderer Vulkan lavapipe; grid 24 × 80; crop 0 2 560 336; environment 345f7d728fd56aa038fc1a552a6ace6a9dbdebbebbe760c85431f67ff602af28.
- Note from test `dec-vt320/reports/deccir-reports-character-protection#on-and-off`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-character-protection#demo`: The terminal identified as level 2. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 2; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt320 | 39.3% (11/28) | 90.3% (28/31) | 31 | 11 | 6 | 0 | 11 | 3 | 0 | 0 |
| dec-vt320 (own) | 16.7% (3/18) | 85.7% (18/21) | 21 | 3 | 4 | 0 | 11 | 3 | 0 | 0 |
| dec-vt220 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (4/5, n<10) | 100% (5/5) | 5 | 4 | 1 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 80% (8/10) | 100% (10/10) | 10 | 8 | 2 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | 17.6% (3/17) | 85% (17/20) | 20 | 3 | 3 | 0 | 11 | 3 | 0 | 0 |
| cumulative L1–L3 | 39.3% (11/28) | 90.3% (28/31) | 31 | 11 | 6 | 0 | 11 | 3 | 0 | 0 |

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
| L2 dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L3 | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T070413Z-0262`: primary cold run of a paired acquisition · no level limit · 5 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-22T145740Z-f038`: primary cold run of a paired acquisition · no level limit · 4 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-20T221105Z-0a78`: single cold capture · no level limit · 2 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-19T204556Z-ad7d`: single cold capture · no level limit · 8 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
- Run `2026-12-19T141321Z-d067`: single session with resets between cases · no level limit · 8 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- terminal's own plain text copy: `:rio`
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:unanswered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `:unanswered`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents were not read back through checksums.
- For plain text checks, ttest selects the 24 visible rows as a rectangle on the private X11 display. It checks a fresh marker, the rightmost column and the cleared screen before each test. Each read requires a new selection and verified release. This reader cannot verify cell attributes.
- Run `2026-12-19T111640Z-47b4`: single session with resets between cases · no level limit · 6 behaviours
- device attributes (DA1): `?62;4;6;22;52c`
- secondary device attributes (DA2): `>0;528;1c`
- version (XTVERSION): `Rio 0.5.28`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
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
