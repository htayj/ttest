# How Genuine VT100 firmware (emulated) did against DEC VT320 (DEC Level 3)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results counted 29 behaviours: 9 pass, 3 fail, 16 unsupported, 1 unobservable. 1 more rests on a rule that is disputed or unsettled and is not counted. Of the unobservable ones: 1 blocked by another check.

<sub>Verification of the rules themselves: 5 verified; 20 awaiting re-verification; 4 draft; 1 disputed.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `dec-vt320`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 29 of the 184 behaviours in [DEC VT320 (DEC Level 3)](../../library/README.md#dec-vt320) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 155 have not been run on Genuine VT100 firmware (emulated) for this card.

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
| ❌ fail | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ⏸️ blocked by another check | [In VT100 mode the newer questions go unanswered](#dec-vt320-level-decscl-sixty-one-drops-vt300-reports) | Not scored: it relies on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal. |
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
| 🚫 unsupported | [Asking for the saved-cursor details: origin mode and the waiting wrap](#dec-vt320-reports-deccir-reports-origin-and-wrap-flags) | The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. |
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

![Jumping the cursor to a row and column on Genuine VT100 firmware (emulated) (test demo)](../media/4f/4f0ac7f5ee3fad620db61de4aea0990f3c1920f9335ff24083e86a37b1076417.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T152133Z-5c59`, primary cold run of a paired acquisition, recorded 2026-12-22T15:21:33Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 953c759776814bfc0d44b133c6c698658f4f5f9b74e88a9578725a4dddefdf8b.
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

- Run `2026-12-23T073040Z-55fe`, primary cold run of a paired acquisition, recorded 2026-12-23T07:30:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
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

- Run `2026-12-22T152133Z-5c59`, primary cold run of a paired acquisition, recorded 2026-12-22T15:21:33Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 953c759776814bfc0d44b133c6c698658f4f5f9b74e88a9578725a4dddefdf8b.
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

- Run `2026-12-22T152133Z-5c59`, primary cold run of a paired acquisition, recorded 2026-12-22T15:21:33Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 953c759776814bfc0d44b133c6c698658f4f5f9b74e88a9578725a4dddefdf8b.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Genuine VT100 firmware (emulated) (test demo)](../media/83/83ff01c0fd62264ebe0a8913168f5921d6be668d8728e0497459b1c506c2e939.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T021417Z-3f3e`, primary cold run of a paired acquisition, recorded 2026-12-21T02:14:17Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Genuine VT100 firmware (emulated) (test demo)](../media/1f/1f91322ec9a73858d6c16ec43db23ec0ac3aab43529e89871e60a0d4a0a0ae6e.png)

Screen measurements for test relative-line <img src="../media/95/95a5ff8a86b700b14e061d277c2b47ebeff4141a435a0b8df9fccf1b0d49a0d5.png" alt="cursor on a space" width="240"> <img src="../media/95/95a5ff8a86b700b14e061d277c2b47ebeff4141a435a0b8df9fccf1b0d49a0d5.png" alt="cursor on a space" width="240"> <img src="../media/8d/8df78f2f40fc0e67158aa6556054dbd1747a1f99c13e7414f4e149eab90b4720.png" alt="cursor on a space" width="240"> <img src="../media/95/95a5ff8a86b700b14e061d277c2b47ebeff4141a435a0b8df9fccf1b0d49a0d5.png" alt="cursor on a space" width="240"> <img src="../media/95/95a5ff8a86b700b14e061d277c2b47ebeff4141a435a0b8df9fccf1b0d49a0d5.png" alt="cursor on a space" width="240"> <img src="../media/8d/8df78f2f40fc0e67158aa6556054dbd1747a1f99c13e7414f4e149eab90b4720.png" alt="cursor on a space" width="240"> <img src="../media/ca/ca3af4d89a424b0310ad63ed7464a03b8b6b74f13d40598e44f8a713509854bd.png" alt="cursor on A" width="240"> <img src="../media/ca/ca3af4d89a424b0310ad63ed7464a03b8b6b74f13d40598e44f8a713509854bd.png" alt="cursor on A" width="240"> <img src="../media/8d/8df78f2f40fc0e67158aa6556054dbd1747a1f99c13e7414f4e149eab90b4720.png" alt="cursor on A" width="240"> <img src="../media/ca/ca3af4d89a424b0310ad63ed7464a03b8b6b74f13d40598e44f8a713509854bd.png" alt="cursor on A" width="240"> <img src="../media/ca/ca3af4d89a424b0310ad63ed7464a03b8b6b74f13d40598e44f8a713509854bd.png" alt="cursor on A" width="240"> <img src="../media/8d/8df78f2f40fc0e67158aa6556054dbd1747a1f99c13e7414f4e149eab90b4720.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/b9/b92e742c570436f508786efbb8747e4337457aa157365ff9cf7ff4ab5f7b29ae.png" alt="cursor on a space" width="240"> <img src="../media/b9/b92e742c570436f508786efbb8747e4337457aa157365ff9cf7ff4ab5f7b29ae.png" alt="cursor on a space" width="240"> <img src="../media/03/038afafbd0fda47373521598ae7a19e3ddb452ccc02f8c244a03556156b74367.png" alt="cursor on a space" width="240"> <img src="../media/b9/b92e742c570436f508786efbb8747e4337457aa157365ff9cf7ff4ab5f7b29ae.png" alt="cursor on a space" width="240"> <img src="../media/b9/b92e742c570436f508786efbb8747e4337457aa157365ff9cf7ff4ab5f7b29ae.png" alt="cursor on a space" width="240"> <img src="../media/03/038afafbd0fda47373521598ae7a19e3ddb452ccc02f8c244a03556156b74367.png" alt="cursor on a space" width="240"> <img src="../media/0d/0d10bbd7a83e045f60dec47379882e048ac4cd9eeb2e84fb7aa60614fe7ea82a.png" alt="cursor on A" width="240"> <img src="../media/0d/0d10bbd7a83e045f60dec47379882e048ac4cd9eeb2e84fb7aa60614fe7ea82a.png" alt="cursor on A" width="240"> <img src="../media/03/038afafbd0fda47373521598ae7a19e3ddb452ccc02f8c244a03556156b74367.png" alt="cursor on A" width="240"> <img src="../media/0d/0d10bbd7a83e045f60dec47379882e048ac4cd9eeb2e84fb7aa60614fe7ea82a.png" alt="cursor on A" width="240"> <img src="../media/0d/0d10bbd7a83e045f60dec47379882e048ac4cd9eeb2e84fb7aa60614fe7ea82a.png" alt="cursor on A" width="240"> <img src="../media/03/038afafbd0fda47373521598ae7a19e3ddb452ccc02f8c244a03556156b74367.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="before reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="before reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="after reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="after reading the screen" width="240"> <img src="../media/b3/b3449c0fac9382517f59523963fa30e72dbd5d6e59b804355a6278a7e022e91d.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/ba/ba9e4274eb8145bae66e8f75451741a21fa0689c9bc7ea8816f757ef6d0170df.png" alt="cursor on a space" width="240"> <img src="../media/ba/ba9e4274eb8145bae66e8f75451741a21fa0689c9bc7ea8816f757ef6d0170df.png" alt="cursor on a space" width="240"> <img src="../media/0a/0a40603044b46bf63546071fbb187b4b65e2877b3771b141e60febe16f67040d.png" alt="cursor on a space" width="240"> <img src="../media/ba/ba9e4274eb8145bae66e8f75451741a21fa0689c9bc7ea8816f757ef6d0170df.png" alt="cursor on a space" width="240"> <img src="../media/ba/ba9e4274eb8145bae66e8f75451741a21fa0689c9bc7ea8816f757ef6d0170df.png" alt="cursor on a space" width="240"> <img src="../media/0a/0a40603044b46bf63546071fbb187b4b65e2877b3771b141e60febe16f67040d.png" alt="cursor on a space" width="240"> <img src="../media/07/07959a73d7bd96b286690e4d9b5ec36ff5ea95d0bd8ba97d7adce1796ba31115.png" alt="cursor on A" width="240"> <img src="../media/07/07959a73d7bd96b286690e4d9b5ec36ff5ea95d0bd8ba97d7adce1796ba31115.png" alt="cursor on A" width="240"> <img src="../media/0a/0a40603044b46bf63546071fbb187b4b65e2877b3771b141e60febe16f67040d.png" alt="cursor on A" width="240"> <img src="../media/07/07959a73d7bd96b286690e4d9b5ec36ff5ea95d0bd8ba97d7adce1796ba31115.png" alt="cursor on A" width="240"> <img src="../media/07/07959a73d7bd96b286690e4d9b5ec36ff5ea95d0bd8ba97d7adce1796ba31115.png" alt="cursor on A" width="240"> <img src="../media/0a/0a40603044b46bf63546071fbb187b4b65e2877b3771b141e60febe16f67040d.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="before reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="before reading the screen" width="240"> <img src="../media/f5/f5ceb9b27c58368510260cea5da478577110c5efcbd8bfdf0973a05bc4cf8d95.png" alt="before reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="before reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="before reading the screen" width="240"> <img src="../media/f5/f5ceb9b27c58368510260cea5da478577110c5efcbd8bfdf0973a05bc4cf8d95.png" alt="before reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="after reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="after reading the screen" width="240"> <img src="../media/f5/f5ceb9b27c58368510260cea5da478577110c5efcbd8bfdf0973a05bc4cf8d95.png" alt="after reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="after reading the screen" width="240"> <img src="../media/9f/9f1d5fed7db66752e4a2799ff3abf320dc33dcbc7f48a96917db424aa6a427d4.png" alt="after reading the screen" width="240"> <img src="../media/f5/f5ceb9b27c58368510260cea5da478577110c5efcbd8bfdf0973a05bc4cf8d95.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T073040Z-55fe`, primary cold run of a paired acquisition, recorded 2026-12-23T07:30:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Genuine VT100 firmware (emulated) (test demo)](../media/b1/b1f6ad233404e80b24a5d8fb864d00221752798b7bb65e2be94b0d5040d599d1.png)

Screen measurements for test home-of-region <img src="../media/89/89c52d003963d08a0fd4f5805e9f1ae2f773141d789d98134ee5a9b1252e9525.png" alt="cursor on a space" width="240"> <img src="../media/89/89c52d003963d08a0fd4f5805e9f1ae2f773141d789d98134ee5a9b1252e9525.png" alt="cursor on a space" width="240"> <img src="../media/fa/fa8af729de769c593e0f345059a9a101409b8008bb38bab5b39a6b65191728ed.png" alt="cursor on a space" width="240"> <img src="../media/89/89c52d003963d08a0fd4f5805e9f1ae2f773141d789d98134ee5a9b1252e9525.png" alt="cursor on a space" width="240"> <img src="../media/89/89c52d003963d08a0fd4f5805e9f1ae2f773141d789d98134ee5a9b1252e9525.png" alt="cursor on a space" width="240"> <img src="../media/fa/fa8af729de769c593e0f345059a9a101409b8008bb38bab5b39a6b65191728ed.png" alt="cursor on a space" width="240"> <img src="../media/9a/9a3bfaf6023396de55ceb957acfab6949985454226c1f03d75bcf295f8436dbf.png" alt="cursor on A" width="240"> <img src="../media/9a/9a3bfaf6023396de55ceb957acfab6949985454226c1f03d75bcf295f8436dbf.png" alt="cursor on A" width="240"> <img src="../media/fa/fa8af729de769c593e0f345059a9a101409b8008bb38bab5b39a6b65191728ed.png" alt="cursor on A" width="240"> <img src="../media/9a/9a3bfaf6023396de55ceb957acfab6949985454226c1f03d75bcf295f8436dbf.png" alt="cursor on A" width="240"> <img src="../media/9a/9a3bfaf6023396de55ceb957acfab6949985454226c1f03d75bcf295f8436dbf.png" alt="cursor on A" width="240"> <img src="../media/fa/fa8af729de769c593e0f345059a9a101409b8008bb38bab5b39a6b65191728ed.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/06/067cde6192df4becb020443d86953a01e4eca0d23b02df112b312951868fa292.png" alt="cursor on a space" width="240"> <img src="../media/06/067cde6192df4becb020443d86953a01e4eca0d23b02df112b312951868fa292.png" alt="cursor on a space" width="240"> <img src="../media/76/76f5ced79e1e768c8b3bc9cc09d99779409d11c8a0f8cde4214b4e732fff337d.png" alt="cursor on a space" width="240"> <img src="../media/06/067cde6192df4becb020443d86953a01e4eca0d23b02df112b312951868fa292.png" alt="cursor on a space" width="240"> <img src="../media/06/067cde6192df4becb020443d86953a01e4eca0d23b02df112b312951868fa292.png" alt="cursor on a space" width="240"> <img src="../media/76/76f5ced79e1e768c8b3bc9cc09d99779409d11c8a0f8cde4214b4e732fff337d.png" alt="cursor on a space" width="240"> <img src="../media/6c/6c2c7cc3dfe88123cfa87cf6e63fbd3327c8ea2e7d931289248e8c30db400808.png" alt="cursor on A" width="240"> <img src="../media/6c/6c2c7cc3dfe88123cfa87cf6e63fbd3327c8ea2e7d931289248e8c30db400808.png" alt="cursor on A" width="240"> <img src="../media/76/76f5ced79e1e768c8b3bc9cc09d99779409d11c8a0f8cde4214b4e732fff337d.png" alt="cursor on A" width="240"> <img src="../media/6c/6c2c7cc3dfe88123cfa87cf6e63fbd3327c8ea2e7d931289248e8c30db400808.png" alt="cursor on A" width="240"> <img src="../media/6c/6c2c7cc3dfe88123cfa87cf6e63fbd3327c8ea2e7d931289248e8c30db400808.png" alt="cursor on A" width="240"> <img src="../media/76/76f5ced79e1e768c8b3bc9cc09d99779409d11c8a0f8cde4214b4e732fff337d.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/65/65be0f67bdbf3380e429f4eaf56ea0433efd2a13cc01d35f502e9f53c3d6628f.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/b0/b0a6239f63f022fbf5bfe99c310800f0fba7195b055b5014049bb1668ead1bcb.png" alt="cursor on a space" width="240"> <img src="../media/b0/b0a6239f63f022fbf5bfe99c310800f0fba7195b055b5014049bb1668ead1bcb.png" alt="cursor on a space" width="240"> <img src="../media/18/18677f9183a339a0eedabe70b0f78f3cd785a84201d2226d2da285f4181b0446.png" alt="cursor on a space" width="240"> <img src="../media/b0/b0a6239f63f022fbf5bfe99c310800f0fba7195b055b5014049bb1668ead1bcb.png" alt="cursor on a space" width="240"> <img src="../media/b0/b0a6239f63f022fbf5bfe99c310800f0fba7195b055b5014049bb1668ead1bcb.png" alt="cursor on a space" width="240"> <img src="../media/18/18677f9183a339a0eedabe70b0f78f3cd785a84201d2226d2da285f4181b0446.png" alt="cursor on a space" width="240"> <img src="../media/4b/4b837b8695b786f3fc26bcbac0d74edacb957887b1630a878f4be8376bb62ffe.png" alt="cursor on A" width="240"> <img src="../media/4b/4b837b8695b786f3fc26bcbac0d74edacb957887b1630a878f4be8376bb62ffe.png" alt="cursor on A" width="240"> <img src="../media/18/18677f9183a339a0eedabe70b0f78f3cd785a84201d2226d2da285f4181b0446.png" alt="cursor on A" width="240"> <img src="../media/4b/4b837b8695b786f3fc26bcbac0d74edacb957887b1630a878f4be8376bb62ffe.png" alt="cursor on A" width="240"> <img src="../media/4b/4b837b8695b786f3fc26bcbac0d74edacb957887b1630a878f4be8376bb62ffe.png" alt="cursor on A" width="240"> <img src="../media/18/18677f9183a339a0eedabe70b0f78f3cd785a84201d2226d2da285f4181b0446.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="before reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="before reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/73/73a8f2bf4616218967223937b1daf49619b5f34d904c26b3a62066e9c0501117.png" alt="after reading the screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/bb/bb873e2a9d735c1cc623a6516a75ad58c813a901798662692ba76b88422a5bc9.png" alt="cursor on a space" width="240"> <img src="../media/bb/bb873e2a9d735c1cc623a6516a75ad58c813a901798662692ba76b88422a5bc9.png" alt="cursor on a space" width="240"> <img src="../media/c9/c91a90b3a5221430e8b58e199f014a504fc86c09ba9b47ec8f133d468935c3c4.png" alt="cursor on a space" width="240"> <img src="../media/bb/bb873e2a9d735c1cc623a6516a75ad58c813a901798662692ba76b88422a5bc9.png" alt="cursor on a space" width="240"> <img src="../media/bb/bb873e2a9d735c1cc623a6516a75ad58c813a901798662692ba76b88422a5bc9.png" alt="cursor on a space" width="240"> <img src="../media/c9/c91a90b3a5221430e8b58e199f014a504fc86c09ba9b47ec8f133d468935c3c4.png" alt="cursor on a space" width="240"> <img src="../media/0e/0e0129bd12cae2834f003d6e7d31988db3378d2f5f63d3785df28b3421f18484.png" alt="cursor on A" width="240"> <img src="../media/0e/0e0129bd12cae2834f003d6e7d31988db3378d2f5f63d3785df28b3421f18484.png" alt="cursor on A" width="240"> <img src="../media/c9/c91a90b3a5221430e8b58e199f014a504fc86c09ba9b47ec8f133d468935c3c4.png" alt="cursor on A" width="240"> <img src="../media/0e/0e0129bd12cae2834f003d6e7d31988db3378d2f5f63d3785df28b3421f18484.png" alt="cursor on A" width="240"> <img src="../media/0e/0e0129bd12cae2834f003d6e7d31988db3378d2f5f63d3785df28b3421f18484.png" alt="cursor on A" width="240"> <img src="../media/c9/c91a90b3a5221430e8b58e199f014a504fc86c09ba9b47ec8f133d468935c3c4.png" alt="cursor on A" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/2c/2cbc6c0fadfef6882669afba0b6a7a3cfdb752cfc521d7252a124eab063c4d2b.png" alt="cleared screen" width="240"> <img src="../media/ed/ed8dab7210cf67a55e31a80884139b5f6b581ea0ac928f60ffcf914edd2faaaf.png" alt="cleared screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="before reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="before reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="after reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/bd/bd51b012cb3e094a0f0384cf5d3b35d2c9bf6963638ce050ef4df0bdb7aedb5d.png" alt="after reading the screen" width="240"> <img src="../media/09/09add9852f77e7592c45032711e4740fc4b3a3b0b0fb3205894a5529b088e3c5.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T073040Z-55fe`, primary cold run of a paired acquisition, recorded 2026-12-23T07:30:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on Genuine VT100 firmware (emulated) (test demo)](../media/36/364985f3a591e87c659ea6e500c59647075c3eeca9f481632c6cdb40c2568634.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T190257Z-fe0b`, single cold capture, recorded 2026-12-19T19:02:57Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 6060471867d4b06b65b8725d434b01316f24b9305c0bbd2ec7f812847f75f86f.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on Genuine VT100 firmware (emulated) (test demo)](../media/25/25faa5f7548ac7b01e1fc0424859c7e505cdc272974058c4f5f36b4e8a39ec17.png)

*No screenshot was captured for this behaviour in this run.*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#demo` ✅, `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T021417Z-3f3e`, primary cold run of a paired acquisition, recorded 2026-12-21T02:14:17Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ❌ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on Genuine VT100 firmware (emulated) (test demo)](../media/c4/c4c4c4eeb66ed8322df8e018e0795efb4e38bd700949b690834175ea46e05c87.png)

**What went wrong**

- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 6, column 1
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 6, column 2

One behaviour on this card relies on this one and was not scored: [In VT100 mode the newer questions go unanswered](#dec-vt320-level-decscl-sixty-one-drops-vt300-reports).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T073040Z-55fe`, primary cold run of a paired acquisition, recorded 2026-12-23T07:30:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-keyboard-decnkm-selects-keypad-encoding"></a>

## ❌ Two ways to switch the keypad

The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. Four trials compare the mode commands and the older commands using actual keypad keys.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Two ways to switch the keypad on Genuine VT100 firmware (emulated) (test demo)](../media/9a/9a0a20a0d91d9b6511731f5b167c810b8687128d566383500c994ea9adb87296.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC O q`; it sent `1`
- Test *demo*: expected the terminal to send `ESC O q`; it sent `1`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/keyboard/decnkm-selects-keypad-encoding/README.md)

<sub>`dec-vt320/keyboard/decnkm-selects-keypad-encoding` · status draft · tests `dec-vt320/keyboard/decnkm-selects-keypad-encoding#scored` ❌, `dec-vt320/keyboard/decnkm-selects-keypad-encoding#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153101Z-cdbd`, single session with resets between cases, recorded 2026-12-19T15:31:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Exact check for test `dec-vt320/keyboard/decnkm-selects-keypad-encoding#scored`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `1 (fail) [hex: 31] (gui)`
- Exact check for test `dec-vt320/keyboard/decnkm-selects-keypad-encoding#demo`: expected `(:INPUT (:BYTES 27 79 113))`; input bytes `1 (fail) [hex: 31] (gui)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-level-decscl-sixty-one-drops-vt300-reports"></a>

## ⏸️ In VT100 mode the newer questions go unanswered

When a VT320 is told to behave like a VT100, it should act like one, including not answering questions a VT100 never knew, such as "is this switch on?" or "give me the full cursor report". Old programs written for the VT100 can then run on it unchanged, and the absence of an answer tells newer programs which mode is in force.

**What you should see:** The terminal was told to behave like a VT100, then asked for the full cursor report and whether automatic wrapping is on. Both "Terminal answered:" lines must read "(no answer)", like the correct answers above them. A reply spelled out on either line means the terminal still answers a question that only exists outside VT100 mode. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt320/level/decscl-sixty-one-drops-vt300-reports/README.md)

<sub>`dec-vt320/level/decscl-sixty-one-drops-vt300-reports` · status draft · tests `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqpsr` ⏸️, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqm-dec` ⏸️, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#decrqm-ansi` ⏸️, `dec-vt320/level/decscl-sixty-one-drops-vt300-reports#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T020434Z-0c9b`, single cold capture, recorded 2026-12-20T02:04:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.

</details>

<a id="dec-vt320-reports-decrqm-ansi-mode-reports-set-or-reset"></a>

## 🚫 Asking whether a standard switch is on or off

Terminals have on/off switches called modes; insert mode, for example, makes new text push the rest of the line to the right instead of writing over it. A program can ask whether such a switch is on, so that it can change it for a while and afterwards put it back exactly as it found it.

**What you should see:** Insert mode (switch number 4) was switched on and the terminal was asked about it: the line "Terminal answered:" must match the line above it, "Correct answer: DECRQM says 4 is set (1)". Then it was switched off and asked about again, and the second pair of lines must match too, ending in "reset (2)". A terminal that reports the wrong state shows the other word and number; "(no answer)" means it did not answer the question at all. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether a standard switch is on or off on Genuine VT100 firmware (emulated) (test demo)](../media/fb/fbfbf6d4b0df11c04830438db936136775972bbe68a89edad51288e966f927a2.png)

**What went wrong**

- Test *irm*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *lnm*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#irm` 🚫, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#lnm` 🚫, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T020434Z-0c9b`, single cold capture, recorded 2026-12-20T02:04:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#irm`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#lnm`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset"></a>

## 🚫 Asking whether one of DEC's own switches is on or off

Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. A program can ask whether each is on, so that it can restore the terminal exactly as it found it when it finishes.

**What you should see:** Automatic wrapping (DEC switch number 7) was switched off and the terminal was asked about it: the line "Terminal answered:" must match "Correct answer: DECRQM says ?7 is reset (2)" above it. Then wrapping was switched back on and the second pair of lines must match, ending in "set (1)". The wrong word or number means the terminal reports the switch wrongly; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether one of DEC's own switches is on or off on Genuine VT100 firmware (emulated) (test demo)](../media/2c/2c6a4b89ead3c9b52bc91b16000f5cfc83a31968274d0a108335adeef9a6bdc8.png)

**What went wrong**

- Test *decom*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *decawm*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decom` 🚫, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decawm` 🚫, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T020434Z-0c9b`, single cold capture, recorded 2026-12-20T02:04:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decom`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decawm`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-unknown-mode-answers-zero"></a>

## 🚫 Asking about a switch the terminal does not have

When a program asks about a switch the terminal has never heard of, the terminal should still answer, saying it does not know that switch. Programs use this to find out which switches exist, and a terminal that stays silent leaves them waiting for an answer that never comes.

**What you should see:** The terminal was asked about standard switch number 99 and DEC switch number 9999, neither of which exists. Each "Terminal answered:" line must match the line above it, ending in "not recognised (0)". "(no answer)" means the terminal ignored the question; any other word means it claimed to know a switch that does not exist. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking about a switch the terminal does not have on Genuine VT100 firmware (emulated) (test demo)](../media/87/87fa8cd1ef00dd4d88d8406208e3bc0dc0a517b37f9237de85b87d041f4fb315.png)

**What went wrong**

- Test *ansi*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *dec*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-unknown-mode-answers-zero/README.md)

<sub>`dec-vt320/reports/decrqm-unknown-mode-answers-zero` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-unknown-mode-answers-zero#ansi` 🚫, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#dec` 🚫, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153101Z-cdbd`, single session with resets between cases, recorded 2026-12-19T15:31:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt320/reports/decrqm-unknown-mode-answers-zero#ansi`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-unknown-mode-answers-zero#dec`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-unknown-mode-answers-zero#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-hem-answers-permanently-reset"></a>

## 🚫 A switch the terminal cannot turn on says it is fixed off

Some standard switches describe features a terminal does not have. Asked about such a switch, the terminal should say it is off and cannot be turned on, rather than just "off", so a program knows there is no point trying. The VT320 answers this way for switch number 10, which would change the direction in which inserted characters push the rest of the line.

**What you should see:** The terminal was asked about standard switch 10, then told to turn it on and asked again. Both "Terminal answered:" lines must match the lines above them, ending in "permanently reset (4)". "reset (2)" means the terminal does not say the switch is fixed; "set (1)" means it claims to have turned on a feature the VT320 does not have; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![A switch the terminal cannot turn on says it is fixed off on Genuine VT100 firmware (emulated) (test demo)](../media/e0/e01bc5136c8916c9c51c3449c4f2971bbbc69219ee3ee1a58217b3008a8f209b.png)

**What went wrong**

- Test *asked*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *after-set*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-hem-answers-permanently-reset/README.md)

<sub>`dec-vt320/reports/decrqm-hem-answers-permanently-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-hem-answers-permanently-reset#asked` 🚫, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#after-set` 🚫, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153101Z-cdbd`, single session with resets between cases, recorded 2026-12-19T15:31:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#asked`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#after-set`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Note from test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 mode report (DECRQM). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-top-and-bottom-margins"></a>

## 🚫 Asking where the scrolling area is

A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. It can also ask the terminal where that area currently is, which lets it borrow the screen, change the area, and put it back afterwards.

**What you should see:** The scrolling area was set to rows 6 to 12, shown by the bracket on the right, and the terminal was asked where it is: the line "Terminal answered:" must start with "DECRQSS "r" answered "6;12r"", like the correct answer above it (a "(flag …)" number after it is not part of this check). Other numbers mean the terminal reports the wrong area; "answered nothing" or "(no answer)" means it did not report it.

![Asking where the scrolling area is on Genuine VT100 firmware (emulated) (test demo)](../media/9e/9ec19fde3ffc389c402a4d01d34e97b4cf840bc8b2f92bc7b2625d718546276a.png)

**What went wrong**

- Test *three-to-ten*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *five-to-twenty*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-top-and-bottom-margins/README.md)

<sub>`dec-vt320/reports/decrqss-reports-top-and-bottom-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#three-to-ten` 🚫, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#five-to-twenty` 🚫, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T190257Z-fe0b`, single cold capture, recorded 2026-12-19T19:02:57Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 6060471867d4b06b65b8725d434b01316f24b9305c0bbd2ec7f812847f75f86f.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#three-to-ten`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#five-to-twenty`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-graphic-rendition"></a>

## 🚫 Asking which text style is switched on

Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. A program can ask which styles are on at the moment, so that it can write something in its own style and then return to the one that was in use.

**What you should see:** The word "Sample" is written bold, underlined and in reverse colours, and the terminal was asked which styles were on while it was written. The line "Terminal answered:" must name the same numbers as the correct answer above it, 0, 1, 4 and 7, in any order (a "(flag …)" number after it is not part of this check). Missing or extra numbers mean the terminal reports styles wrongly; "answered nothing" or "(no answer)" means it did not report them.

![Asking which text style is switched on on Genuine VT100 firmware (emulated) (test demo)](../media/a9/a9495f198b90e755b7697c9b537927cd15202d1157188bda7e966dcb181fe8f3.png)

**What went wrong**

- Test *bold-underline-reverse*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *blink*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *normal*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/decrqss-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-graphic-rendition#bold-underline-reverse` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#blink` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#normal` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T190257Z-fe0b`, single cold capture, recorded 2026-12-19T19:02:57Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 6060471867d4b06b65b8725d434b01316f24b9305c0bbd2ec7f812847f75f86f.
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

![Asking which terminal generation the terminal is imitating on Genuine VT100 firmware (emulated) (test demo)](../media/19/19520e4aea94d206236b0701e23cecc4a40a91c59c836ec2fbc3d6fdb3121fb9.png)

**What went wrong**

- Test *level-three-seven-bit*: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Test *demo*: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-conformance-level/README.md)

<sub>`dec-vt320/reports/decrqss-reports-conformance-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit` 🚫, `dec-vt320/reports/decrqss-reports-conformance-level#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T073040Z-55fe`, primary cold run of a paired acquisition, recorded 2026-12-23T07:30:40Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit`: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#demo`: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-character-protection"></a>

## 🚫 Asking whether new text is protected from erasing

A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. The program can ask whether that protection is switched on for the text it writes next.

**What you should see:** Protection was switched on and the terminal was asked about it: the line "Terminal answered:" must start with "DECRQSS "\\"q" answered "1\\"q"". Protection was then switched off and the second answer must start with "0\\"q" (or "2\\"q", which means the same). A "(flag …)" number after either is not part of this check. Swapped numbers mean the terminal reports protection wrongly; "answered nothing" or "(no answer)" means it did not report it. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether new text is protected from erasing on Genuine VT100 firmware (emulated) (test demo)](../media/6c/6cf3fdaff9f84c579c73569307b941fc5427933aec3eac947d32b4f04a3a8a34.png)

**What went wrong**

- Test *on*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *off*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-character-protection/README.md)

<sub>`dec-vt320/reports/decrqss-reports-character-protection` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-character-protection#on` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#off` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T190257Z-fe0b`, single cold capture, recorded 2026-12-19T19:02:57Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 6060471867d4b06b65b8725d434b01316f24b9305c0bbd2ec7f812847f75f86f.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#on`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#off`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-unknown-request-has-no-data"></a>

## 🚫 Asking about a setting the terminal cannot report

When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. Programs rely on that to tell "not supported" apart from a real value, and to avoid waiting for an answer that never comes.

**What you should see:** The terminal was asked for a setting named "z", which no DEC terminal has. The line "Terminal answered:" must read "DECRQSS "z" answered nothing", like the correct answer above it; the "(flag …)" number after it is not part of this check. Any quoted text after "answered" means the terminal invented a value; "(no answer)" means it did not reply at all.

![Asking about a setting the terminal cannot report on Genuine VT100 firmware (emulated) (test demo)](../media/c0/c068d4ff230468335b4efcdd2ee68def85583e1918c6351b6c1a5a7109d9ca47.png)

**What went wrong**

- Test *unknown-final*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-unknown-request-has-no-data/README.md)

<sub>`dec-vt320/reports/decrqss-unknown-request-has-no-data` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final` 🚫, `dec-vt320/reports/decrqss-unknown-request-has-no-data#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T190257Z-fe0b`, single cold capture, recorded 2026-12-19T19:02:57Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 6060471867d4b06b65b8725d434b01316f24b9305c0bbd2ec7f812847f75f86f.
- Note from test `dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-unknown-request-has-no-data#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrpss-valid-flag-is-zero"></a>

## 🚫 The first digit of a settings report says whether the question made sense

Every answer to a settings question starts with a digit saying whether the question was understood. The VT320's manuals say 0 means understood and 1 means not; later DEC documents, the VT420 and xterm use the opposite. A program that reads the digit has to know which convention the terminal follows.

**What you should see:** The terminal was asked for the text style, a setting it knows, and then for a setting named "z", which it does not know. Following the VT320 manuals, the first answer must start ESC P 0 $ r and the second must be exactly ESC P 1 $ r ESC \\, matching the correct answers above them. A terminal that follows DEC's later documents and xterm shows 1 in the first answer; its second line then reads "(not checked: an earlier step failed)", because checking stops at the first wrong answer. "(no answer)" means the terminal did not reply.

![The first digit of a settings report says whether the question made sense on Genuine VT100 firmware (emulated) (test demo)](../media/84/8492ea8f933a3ad2690d0c9d912d218c5a11bf8dec315f36d1ce247ab6ac9d4b.png)

**What went wrong**

- Test *valid*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *invalid*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrpss-valid-flag-is-zero/README.md)

<sub>`dec-vt320/reports/decrpss-valid-flag-is-zero` · status disputed · tests `dec-vt320/reports/decrpss-valid-flag-is-zero#valid` 🚫, `dec-vt320/reports/decrpss-valid-flag-is-zero#invalid` 🚫, `dec-vt320/reports/decrpss-valid-flag-is-zero#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153101Z-cdbd`, single session with resets between cases, recorded 2026-12-19T15:31:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#valid`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#invalid`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-cursor-position"></a>

## 🚫 Asking for the saved-cursor details: the position

Besides the ordinary "where is the cursor" question, a VT320 can send a fuller report of everything that saving the cursor would remember: its position, the text style, the character sets in use and a few flags. A program uses it to save that state and restore it later. This behaviour checks the position part of the report.

**What you should see:** The cursor was put in the gap of the brackets on row 8, column 31, and the terminal was asked for the fuller report. The line "Terminal answered:" must match "Correct answer: DECCIR reports row 8, col 31, page 1" above it. Other numbers mean the report gives the wrong place; "(no answer)" means the terminal does not send this report.

![Asking for the saved-cursor details: the position on Genuine VT100 firmware (emulated) (test demo)](../media/2b/2b96a33bc4fc576aa41bee1b3acf8fab4901cba3103d564c1ed8fc366302386a.png)

**What went wrong**

- Test *mid-screen*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *bottom-right*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-cursor-position/README.md)

<sub>`dec-vt320/reports/deccir-reports-cursor-position` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-cursor-position#mid-screen` 🚫, `dec-vt320/reports/deccir-reports-cursor-position#bottom-right` 🚫, `dec-vt320/reports/deccir-reports-cursor-position#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T020434Z-0c9b`, single cold capture, recorded 2026-12-20T02:04:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#mid-screen`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#bottom-right`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-cursor-position#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-origin-and-wrap-flags"></a>

## 🚫 Asking for the saved-cursor details: origin mode and the waiting wrap

The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. A program that saves and restores the cursor through this report loses those details if the flags are wrong.

**What you should see:** X was written in the last column of row 5 and the terminal was asked for the report at once: the first "Terminal answered:" line must match "DECCIR reports pending-wrap T" (T means yes). Then origin mode was switched on and the report requested again: the second line must match "DECCIR reports origin T". NIL instead of T means the flag is missing from the report; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: origin mode and the waiting wrap on Genuine VT100 firmware (emulated) (test demo)](../media/c9/c9e9db33adaebc6c83a0c3bca6635b79b2cbe5a9914aa1e17f952ea46cc71022.png)

**What went wrong**

- Test *pending-ss2*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *pending-ss3*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *pending-wrap*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *origin*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-origin-and-wrap-flags/README.md)

<sub>`dec-vt320/reports/deccir-reports-origin-and-wrap-flags` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss2` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss3` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-wrap` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#origin` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153734Z-2d2b`, single session with resets between cases, recorded 2026-12-19T15:37:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss2`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss3`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-wrap`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#origin`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-graphic-rendition"></a>

## 🚫 Asking for the saved-cursor details: the text style

The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. A program that saves the cursor through this report and later restores it needs these styles reported correctly, or the text it writes afterwards changes appearance.

**What you should see:** Bold and underline were switched on and the report requested: the first "Terminal answered:" line must match "DECCIR reports attrs (:BOLD :UNDERLINE)". Then blinking and reverse colours alone were switched on: the second line must match "DECCIR reports attrs (:BLINK :REVERSE)". A missing or extra name means the report gets the styles wrong; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: the text style on Genuine VT100 firmware (emulated) (test demo)](../media/94/94faaae3fcf08ebe8106fbd459952c7f65cf71a9b0dc4d17913b42c90bc24c69.png)

**What went wrong**

- Test *bold-underline*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *blink-reverse*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *normal*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/deccir-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-graphic-rendition#bold-underline` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#blink-reverse` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#normal` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153101Z-cdbd`, single session with resets between cases, recorded 2026-12-19T15:31:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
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

![Asking for the saved-cursor details: the character sets on Genuine VT100 firmware (emulated) (test demo)](../media/bc/bcf8a323d6167822c7858f28f63dc64476a7e859a44eb172104cca803de022aa.png)

**What went wrong**

- Test *g1-line-drawing*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-sets/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-sets` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing` 🚫, `dec-vt320/reports/deccir-reports-character-sets#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153101Z-cdbd`, single session with resets between cases, recorded 2026-12-19T15:31:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
- Note from test `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-character-sets#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-dectabsr-lists-tab-stops"></a>

## 🚫 Asking where the tab stops are

The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. It can also ask the terminal for the list of stops, so it can set its own for a table and put the original ones back afterwards.

**What you should see:** All tab stops were cleared and new ones set at columns 5, 12 and 30, marked by dots on row 6. On row 7 the letters A, B and C were written after tabs and sit under the dots. The line "Terminal answered:" must match "Correct answer: tab stops at 5, 12, 30" above it. Other numbers mean the report lists the wrong stops; "(no answer)" means the terminal does not send this report.

![Asking where the tab stops are on Genuine VT100 firmware (emulated) (test demo)](../media/38/38da34e03bd0f9f1b726e9f9e9b3dfbf41f0021dcf569036c5c5ad41cfffd2bf.png)

**What went wrong**

- Test *three-stops*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Test *none*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/dectabsr-lists-tab-stops/README.md)

<sub>`dec-vt320/reports/dectabsr-lists-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/dectabsr-lists-tab-stops#three-stops` 🚫, `dec-vt320/reports/dectabsr-lists-tab-stops#none` 🚫, `dec-vt320/reports/dectabsr-lists-tab-stops#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T020434Z-0c9b`, single cold capture, recorded 2026-12-20T02:04:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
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

![Putting back a saved list of tab stops on Genuine VT100 firmware (emulated) (test demo)](../media/30/30264de41921fcf327a86897d1056514714a2a9d61e6bdf0eebe1b4fe46ede82.png)

**What went wrong**

- Test *reported*: expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80
- Test *tab-walk*: expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80
- Test *demo*: expected the terminal to report the cursor at row 8, column 30; it reported row 8, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrsps-restores-tab-stops/README.md)

<sub>`dec-vt320/reports/decrsps-restores-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrsps-restores-tab-stops#reported` ❌, `dec-vt320/reports/decrsps-restores-tab-stops#tab-walk` ❌, `dec-vt320/reports/decrsps-restores-tab-stops#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T152133Z-5c59`, primary cold run of a paired acquisition, recorded 2026-12-22T15:21:33Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 953c759776814bfc0d44b133c6c698658f4f5f9b74e88a9578725a4dddefdf8b.
- Note from test `dec-vt320/reports/decrsps-restores-tab-stops#reported`: After restoring the stops, Tab reached column 80. After explicitly setting a stop at column 5, the same Tab reached column 5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqupss-reports-supplemental-set"></a>

## 🚫 Asking which set of accented letters the user prefers

A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. A program can ask which one is picked, so that it sends accented letters in the codes the terminal will show correctly.

**What you should see:** The terminal, with its factory settings, was asked which extra character set the user prefers. The line "Terminal answered:" must match the correct answer above it, ESC P 0 ! u % 5 ESC \\, which names DEC's own set. ESC P 1 ! u A ESC \\ names the equally valid Latin-1 preference; any other letters after the u name a set that is not a supplemental set at all; "(no answer)" means the terminal does not answer the question.

![Asking which set of accented letters the user prefers on Genuine VT100 firmware (emulated) (test demo)](../media/f1/f11d8b46218c0df25214777d70da1bdc6f10357b3c00560ce171a48660216d5d.png)

**What went wrong**

- Test *factory-default*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqupss-reports-supplemental-set/README.md)

<sub>`dec-vt320/reports/decrqupss-reports-supplemental-set` · status draft · tests `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default` 🚫, `dec-vt320/reports/decrqupss-reports-supplemental-set#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T020434Z-0c9b`, single cold capture, recorded 2026-12-20T02:04:34Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrqupss-reports-supplemental-set#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-protection"></a>

## 🚫 Asking whether saved-cursor text is protected from erasing

The full cursor report includes whether newly written text is protected from selective erasing. A program saving this report needs that flag to restore the protection correctly.

**What you should see:** Protection is switched on and then off. The two answers should say protected T and protected NIL respectively. A second T means the report kept protection switched on after it was cleared.

![Asking whether saved-cursor text is protected from erasing on Genuine VT100 firmware (emulated) (test demo)](../media/df/df1efc6ea03968b77a72602828b5d3f50618ad3b4f4de78fe30ef62d73f25ccc.png)

**What went wrong**

- Test *on-and-off*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-protection/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-protection` · status draft · tests `dec-vt320/reports/deccir-reports-character-protection#on-and-off` 🚫, `dec-vt320/reports/deccir-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153101Z-cdbd`, single session with resets between cases, recorded 2026-12-19T15:31:01Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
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
| dec-vt320 | 32.1% (9/28) | 96.6% (28/29) | 29 | 9 | 3 | 0 | 16 | 1 | 0 | 0 |
| dec-vt320 (own) | 0% (0/18) | 94.7% (18/19) | 19 | 0 | 2 | 0 | 16 | 1 | 0 | 0 |
| dec-vt220 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (9/9, n<10) | 100% (9/9) | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | 0% (0/18) | 94.7% (18/19) | 19 | 0 | 2 | 0 | 16 | 1 | 0 | 0 |
| cumulative L1–L3 | 32.1% (9/28) | 96.6% (28/29) | 29 | 9 | 3 | 0 | 16 | 1 | 0 | 0 |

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

- Run `2026-12-23T073040Z-55fe`: primary cold run of a paired acquisition · no level limit · 5 behaviours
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
- Run `2026-12-22T152133Z-5c59`: primary cold run of a paired acquisition · no level limit · 4 behaviours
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
- Run `2026-12-21T021417Z-3f3e`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-12-20T020434Z-0c9b`: single cold capture · no level limit · 7 behaviours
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
- Run `2026-12-19T190257Z-fe0b`: single cold capture · no level limit · 5 behaviours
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
- Run `2026-12-19T153734Z-2d2b`: single session with resets between cases · no level limit · 2 behaviours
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
- Run `2026-12-19T153101Z-cdbd`: single session with resets between cases · no level limit · 7 behaviours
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

</details>
