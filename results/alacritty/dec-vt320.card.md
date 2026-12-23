# How Alacritty in an isolated X11 window did against DEC VT320 (DEC Level 3)

Alacritty running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 31 behaviours: 11 pass, 6 fail, 11 unsupported, 3 unobservable. 1 more rests on a rule that is disputed or unsettled and is not counted. Of the unobservable ones: 2 blocked by another check, 1 not checked yet.

<sub>Verification of the rules themselves: 5 verified; 22 awaiting re-verification; 4 draft; 1 disputed.</sub>

<sub>ttest scorecard · terminal `alacritty` 0.17.0 · standard `dec-vt320`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 31 of the 184 behaviours in [DEC VT320 (DEC Level 3)](../../library/README.md#dec-vt320) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 153 have not been run on Alacritty in an isolated X11 window for this card.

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

![Jumping the cursor to a row and column on Alacritty in an isolated X11 window (test demo)](../media/ec/ec09d10d0b4dd28b27773408698d38e6578c24b2037ad9ee832bfb3ff7d95dce.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T144850Z-82b1`, primary cold run of a paired acquisition, recorded 2026-12-22T14:48:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c3e8ecd5c5f4a229e48e8f865f608ad44e30fd36e15da11d002e8fe6bbe83eec.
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

- Run `2026-12-23T070218Z-9405`, primary cold run of a paired acquisition, recorded 2026-12-23T07:02:18Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f1acdf172ca7b38ecd6e1c33bfc4a8f1067bf4d5dc75bfadb8328a1dc06de2e.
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

- Run `2026-12-22T144850Z-82b1`, primary cold run of a paired acquisition, recorded 2026-12-22T14:48:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c3e8ecd5c5f4a229e48e8f865f608ad44e30fd36e15da11d002e8fe6bbe83eec.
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

- Run `2026-12-22T144850Z-82b1`, primary cold run of a paired acquisition, recorded 2026-12-22T14:48:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c3e8ecd5c5f4a229e48e8f865f608ad44e30fd36e15da11d002e8fe6bbe83eec.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Alacritty in an isolated X11 window (test demo)](../media/3e/3e087427515719fb6f148ab68eb88d01842ecb368a90ca0db10b00146415a561.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T220221Z-9e03`, single cold capture, recorded 2026-12-20T22:02:21Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment e5cba42b9e52c48aae0db095439e9c1610b5f955129e89627acffdec08fcd072.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Alacritty in an isolated X11 window (test demo)](../media/94/949667f84d6415ea8c9758a28641be9fa89345f40b34bf5c3a915d0cf2f51ed1.png)

Screen measurements for test relative-line <img src="../media/c8/c8e390914c7de0fcebca45a0a12c85396aca729aa5829cb2d3a8d91014e4f0bb.png" alt="cursor on a space" width="240"> <img src="../media/d7/d73c5eadf495ce98b2aefa9339791fa0dedd5ac955e03d23937ab18f5c23ed3c.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/44/443341d1fb57c17b7eb41a953b3a03a9de8c8ee615b20abe07d4392ce8927c1c.png" alt="cursor on a space" width="240"> <img src="../media/07/070a035da82ff0a7285a625ca596d22b7ef07e669b0051efe4064b3e431cd547.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="before reading the screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="after reading the screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="before reading the screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/68/683fdbe6464f59d1092a42a380939b9d1a0d90a51693ed42db7fcd6714066700.png" alt="cursor on a space" width="240"> <img src="../media/c5/c5fc07311fb9b87f49372176f68f633f621e6244193f556778cb4d1dae94d422.png" alt="cursor on A" width="240"> <img src="../media/d8/d884aa0549bf78deae6752ac69f11463c5d9803dbbab70e44da72ea4b4733b86.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="before reading the screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="after reading the screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="before reading the screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070218Z-9405`, primary cold run of a paired acquisition, recorded 2026-12-23T07:02:18Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f1acdf172ca7b38ecd6e1c33bfc4a8f1067bf4d5dc75bfadb8328a1dc06de2e.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ❌ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Alacritty in an isolated X11 window (test demo)](../media/ed/ed3b162ed158ef58f32d3cb90a46fe53ecfa2647af259187ded9497b1af799f3.png)

Screen measurements for test home-of-region <img src="../media/63/63abe5f627bc6ae1bf2aa43bffd6a528c9bd25b29ee2f864aa1439f78c4b64fc.png" alt="cursor on a space" width="240"> <img src="../media/8c/8ca998526ab9983feff9bb12d314e68f6918d1165e4399893a2b846d08b4ab4d.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/2d/2df79ef2b2f0c09459f681797de30fd41c1cc32237169f51e7fa9ea2bc0e8d15.png" alt="cursor on a space" width="240"> <img src="../media/26/264a0133d393d2cc4c8e29345de66899216c53bf7f9497949d858c002f1e07ae.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/a4/a406caa4faa2c6613a0ef68ce29c690c333c4d4ac9013429a47f10efad6365a1.png" alt="cursor on a space" width="240"> <img src="../media/17/174c435190d4a116918c6bd6b034fa703e4f40a42fe4e34b74e70db610b330e6.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="before reading the screen" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/47/4754d4513f6e824d6e9d3629d058e4938dc12eb76f4bb1c2cc6b439517b13a71.png" alt="cursor on a space" width="240"> <img src="../media/f3/f3131d51f7c027c74f97718d918821decb27143012cb013e7cde613130487b6c.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/58/58ad4ba6a82ea68ff7ee2b37761f07a00d325ea4ab72f40f80f4cf6789ccffd1.png" alt="before reading the screen" width="240"> <img src="../media/58/58ad4ba6a82ea68ff7ee2b37761f07a00d325ea4ab72f40f80f4cf6789ccffd1.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *home-of-region*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 1
- Test *after-relative-motion*: expected the terminal to report the cursor at row 3, column 4; it reported row 10, column 4
- Test *after-margin-clamp*: expected the cursor at row 5, column 1; the cursor was at row 1, column 1
- Test *demo*: expected the cursor at row 7, column 4; the cursor was at row 10, column 4

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ❌, `dec-vt100/reports/cpr-honours-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070218Z-9405`, primary cold run of a paired acquisition, recorded 2026-12-23T07:02:18Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f1acdf172ca7b38ecd6e1c33bfc4a8f1067bf4d5dc75bfadb8328a1dc06de2e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT300-series terminal

Asked what kind of device it is, a VT320 answers 63, the code for a Level 3 (VT300-series) terminal, followed by numbers for its optional features. Programs use the first number to decide whether they can rely on the VT300 series' features, such as the reports that let them save and restore the terminal's settings.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" must start ESC \[ ? 6 3, like the correct answer above it; the numbers after 63 list optional features (for example 1 for 132 columns, 2 for a printer port) and may differ. A first number other than 63, such as 62 for a VT220-class terminal or 1 for a VT100, means the terminal is not identifying as a VT300-series terminal; "(no answer)" means it did not reply.

![Identifying as a VT300-series terminal on Alacritty in an isolated X11 window (test demo)](../media/e3/e3650e729a75d7400f00241eb7ef27c88311e91412234b4b5e382d7eba92bd83.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 3 ; … c`; it answered `ESC [ ? 6 c`
- Test *demo*: expected an answer like `ESC [ ? 6 3 ; … c`; it answered `ESC [ ? 6 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt320)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt320 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105636Z-4403`, single session with resets between cases, recorded 2026-12-19T10:56:36Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on Alacritty in an isolated X11 window (test demo)](../media/88/880628f0e7c5c9eba31bc35917b92d01957c0d321a674d4a65dd39fd4617d7ae.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status verified · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145647Z-8c61`, single session with resets between cases, recorded 2026-12-19T14:56:47Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on Alacritty in an isolated X11 window (test demo)](../media/94/94046b7d5d4a10f508d0524740e921bbf2434229e3d4c770bca25f299164479d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T220221Z-9e03`, single cold capture, recorded 2026-12-20T22:02:21Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment e5cba42b9e52c48aae0db095439e9c1610b5f955129e89627acffdec08fcd072.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ❌ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on Alacritty in an isolated X11 window (test demo)](../media/37/37216dcb68eaaa13e5afb7944453eefbfa6e77d19a3be83f4173b5c5a1a6b8c6.png)

**What went wrong**

- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 10, column 1
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 10, column 2

2 behaviours on this card rely on this one and were not scored: [Imitating a VT100 does not change what the terminal says it is](#dec-vt320-level-da1-keeps-level-three-after-decscl), [In VT100 mode the newer questions go unanswered](#dec-vt320-level-decscl-sixty-one-drops-vt300-reports).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070218Z-9405`, primary cold run of a paired acquisition, recorded 2026-12-23T07:02:18Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f1acdf172ca7b38ecd6e1c33bfc4a8f1067bf4d5dc75bfadb8328a1dc06de2e.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-keyboard-decnkm-selects-keypad-encoding"></a>

## ❌ Two ways to switch the keypad

The numeric-keypad mode selects the same application and numeric reports as the older keypad commands. Four trials compare the mode commands and the older commands using actual keypad keys.

**What you should see:** The page names each injected Gesture and places Expected escaped bytes above Observed escaped bytes. Each observed line should match the expected line immediately above it. ESC is byte 27; 0x0D is carriage return. These are captured input bytes, not a PASS label.

![Two ways to switch the keypad on Alacritty in an isolated X11 window (test demo)](../media/f7/f76200b7fc4d56bcf673f170c4b9daf464199fcaa5ea497c6ee525ef2f72d9a1.png)

**What went wrong**

- Test *scored*: expected the terminal to send `ESC O q`; it sent `ESC [ F`
- Test *demo*: expected the terminal to send `ESC O q`; it sent `ESC [ F`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/keyboard/decnkm-selects-keypad-encoding/README.md)

<sub>`dec-vt320/keyboard/decnkm-selects-keypad-encoding` · status draft · tests `dec-vt320/keyboard/decnkm-selects-keypad-encoding#scored` ❌, `dec-vt320/keyboard/decnkm-selects-keypad-encoding#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105636Z-4403`, single session with resets between cases, recorded 2026-12-19T10:56:36Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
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

- Run `2026-12-19T193642Z-26ea`, single cold capture, recorded 2026-12-19T19:36:42Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment f02f120e25c42608020780cc700c19091d7d26392de38bddf093115114c89b92.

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

- Run `2026-12-19T193642Z-26ea`, single cold capture, recorded 2026-12-19T19:36:42Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment f02f120e25c42608020780cc700c19091d7d26392de38bddf093115114c89b92.

</details>

<a id="dec-vt320-reports-decrqm-ansi-mode-reports-set-or-reset"></a>

## ✅ Asking whether a standard switch is on or off

Terminals have on/off switches called modes; insert mode, for example, makes new text push the rest of the line to the right instead of writing over it. A program can ask whether such a switch is on, so that it can change it for a while and afterwards put it back exactly as it found it.

**What you should see:** Insert mode (switch number 4) was switched on and the terminal was asked about it: the line "Terminal answered:" must match the line above it, "Correct answer: DECRQM says 4 is set (1)". Then it was switched off and asked about again, and the second pair of lines must match too, ending in "reset (2)". A terminal that reports the wrong state shows the other word and number; "(no answer)" means it did not answer the question at all. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether a standard switch is on or off on Alacritty in an isolated X11 window (test demo)](../media/16/16540792dfddd513ac3dd2363abce42d3007c690303da2c0934da4fc673cfe18.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#irm` ✅, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#lnm` ✅, `dec-vt320/reports/decrqm-ansi-mode-reports-set-or-reset#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T193642Z-26ea`, single cold capture, recorded 2026-12-19T19:36:42Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment f02f120e25c42608020780cc700c19091d7d26392de38bddf093115114c89b92.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-dec-mode-reports-set-or-reset"></a>

## ✅ Asking whether one of DEC's own switches is on or off

Besides the standard switches, DEC terminals have switches of their own, such as automatic wrapping at the end of a line and origin mode, which makes cursor positions count from the top of a scrolling area. A program can ask whether each is on, so that it can restore the terminal exactly as it found it when it finishes.

**What you should see:** Automatic wrapping (DEC switch number 7) was switched off and the terminal was asked about it: the line "Terminal answered:" must match "Correct answer: DECRQM says ?7 is reset (2)" above it. Then wrapping was switched back on and the second pair of lines must match, ending in "set (1)". The wrong word or number means the terminal reports the switch wrongly; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether one of DEC's own switches is on or off on Alacritty in an isolated X11 window (test demo)](../media/88/886841bcbff99789110c0129d5e0e5afb473bf6ada4dcfc017d5ceefde220a63.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset/README.md)

<sub>`dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decom` ✅, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#decawm` ✅, `dec-vt320/reports/decrqm-dec-mode-reports-set-or-reset#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T193642Z-26ea`, single cold capture, recorded 2026-12-19T19:36:42Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment f02f120e25c42608020780cc700c19091d7d26392de38bddf093115114c89b92.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-unknown-mode-answers-zero"></a>

## ✅ Asking about a switch the terminal does not have

When a program asks about a switch the terminal has never heard of, the terminal should still answer, saying it does not know that switch. Programs use this to find out which switches exist, and a terminal that stays silent leaves them waiting for an answer that never comes.

**What you should see:** The terminal was asked about standard switch number 99 and DEC switch number 9999, neither of which exists. Each "Terminal answered:" line must match the line above it, ending in "not recognised (0)". "(no answer)" means the terminal ignored the question; any other word means it claimed to know a switch that does not exist. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking about a switch the terminal does not have on Alacritty in an isolated X11 window (test demo)](../media/29/29f4efe3dbd244597898a89f785d7bda1eb72306cafff2afad215df9cd3c13f0.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/decrqm-unknown-mode-answers-zero/README.md)

<sub>`dec-vt320/reports/decrqm-unknown-mode-answers-zero` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-unknown-mode-answers-zero#ansi` ✅, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#dec` ✅, `dec-vt320/reports/decrqm-unknown-mode-answers-zero#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105636Z-4403`, single session with resets between cases, recorded 2026-12-19T10:56:36Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqm-hem-answers-permanently-reset"></a>

## ❌ A switch the terminal cannot turn on says it is fixed off

Some standard switches describe features a terminal does not have. Asked about such a switch, the terminal should say it is off and cannot be turned on, rather than just "off", so a program knows there is no point trying. The VT320 answers this way for switch number 10, which would change the direction in which inserted characters push the rest of the line.

**What you should see:** The terminal was asked about standard switch 10, then told to turn it on and asked again. Both "Terminal answered:" lines must match the lines above them, ending in "permanently reset (4)". "reset (2)" means the terminal does not say the switch is fixed; "set (1)" means it claims to have turned on a feature the VT320 does not have; "(no answer)" means it did not answer. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![A switch the terminal cannot turn on says it is fixed off on Alacritty in an isolated X11 window (test demo)](../media/05/05a769619a9c3e9dbfe2db1d6d02885c5deaaf37e52cc67935f09608b16d3791.png)

**What went wrong**

- Test *asked*: expected the terminal to report mode `10` as permanently reset; it said it does not recognise that mode
- Test *after-set*: expected the terminal to report mode `10` as permanently reset; it said it does not recognise that mode
- Test *demo*: expected the terminal to report mode `10` as permanently reset; it said it does not recognise that mode

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqm-hem-answers-permanently-reset/README.md)

<sub>`dec-vt320/reports/decrqm-hem-answers-permanently-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqm-hem-answers-permanently-reset#asked` ❌, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#after-set` ❌, `dec-vt320/reports/decrqm-hem-answers-permanently-reset#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105636Z-4403`, single session with resets between cases, recorded 2026-12-19T10:56:36Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
- Exact check for test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#asked`: expected `(:MODE (:ANSI 10) :PERMANENTLY-RESET)`; observed `(:MODE (:ANSI 10) :NOT-RECOGNISED 0)`
- Exact check for test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#after-set`: expected `(:MODE (:ANSI 10) :PERMANENTLY-RESET)`; observed `(:MODE (:ANSI 10) :NOT-RECOGNISED 0)`
- Exact check for test `dec-vt320/reports/decrqm-hem-answers-permanently-reset#demo`: expected `(:MODE (:ANSI 10) :PERMANENTLY-RESET)`; observed `(:MODE (:ANSI 10) :NOT-RECOGNISED 0)`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-top-and-bottom-margins"></a>

## 🚫 Asking where the scrolling area is

A program can fence off part of the screen as a scrolling area, so that text scrolls inside it while the lines above and below stay put. It can also ask the terminal where that area currently is, which lets it borrow the screen, change the area, and put it back afterwards.

**What you should see:** The scrolling area was set to rows 6 to 12, shown by the bracket on the right, and the terminal was asked where it is: the line "Terminal answered:" must start with "DECRQSS "r" answered "6;12r"", like the correct answer above it (a "(flag …)" number after it is not part of this check). Other numbers mean the terminal reports the wrong area; "answered nothing" or "(no answer)" means it did not report it.

![Asking where the scrolling area is on Alacritty in an isolated X11 window (test demo)](../media/a9/a962ffad0246345d410b940731c6770e5759248e9213211c0a5504be7e80bd9b.png)

**What went wrong**

- Test *three-to-ten*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *five-to-twenty*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-top-and-bottom-margins/README.md)

<sub>`dec-vt320/reports/decrqss-reports-top-and-bottom-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#three-to-ten` 🚫, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#five-to-twenty` 🚫, `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145647Z-8c61`, single session with resets between cases, recorded 2026-12-19T14:56:47Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#three-to-ten`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#five-to-twenty`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-top-and-bottom-margins#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-graphic-rendition"></a>

## 🚫 Asking which text style is switched on

Text can be written bold, underlined, blinking or in reverse colours, and these styles stay on until switched off. A program can ask which styles are on at the moment, so that it can write something in its own style and then return to the one that was in use.

**What you should see:** The word "Sample" is written bold, underlined and in reverse colours, and the terminal was asked which styles were on while it was written. The line "Terminal answered:" must name the same numbers as the correct answer above it, 0, 1, 4 and 7, in any order (a "(flag …)" number after it is not part of this check). Missing or extra numbers mean the terminal reports styles wrongly; "answered nothing" or "(no answer)" means it did not report them.

![Asking which text style is switched on on Alacritty in an isolated X11 window (test demo)](../media/c6/c669b23d8e790ca045972328b7503879e7e5f672c8f0e4cc7f22c0a0ca474327.png)

**What went wrong**

- Test *bold-underline-reverse*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *blink*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *normal*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/decrqss-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-graphic-rendition#bold-underline-reverse` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#blink` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#normal` 🚫, `dec-vt320/reports/decrqss-reports-graphic-rendition#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145647Z-8c61`, single session with resets between cases, recorded 2026-12-19T14:56:47Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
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

![Asking which terminal generation the terminal is imitating on Alacritty in an isolated X11 window (test demo)](../media/5b/5b804340cf8eece68f2a4efd9abe79ca2f1bdc3626ff05e6571e06a704ff30c8.png)

**What went wrong**

- Test *level-three-seven-bit*: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Test *demo*: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-conformance-level/README.md)

<sub>`dec-vt320/reports/decrqss-reports-conformance-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit` 🚫, `dec-vt320/reports/decrqss-reports-conformance-level#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T070218Z-9405`, primary cold run of a paired acquisition, recorded 2026-12-23T07:02:18Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `77bc17d84341d2f734878162ac08fee785878dd2`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 8f1acdf172ca7b38ecd6e1c33bfc4a8f1067bf4d5dc75bfadb8328a1dc06de2e.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit`: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#demo`: The terminal identified below VT320 level. It answered the delivery and reset checks without sending the requested conformance level report. The selected level remains unknown.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-character-protection"></a>

## 🚫 Asking whether new text is protected from erasing

A program can mark the text it writes as protected, so that a special kind of erase leaves it alone; forms use this to keep their labels while the filled-in fields are cleared. The program can ask whether that protection is switched on for the text it writes next.

**What you should see:** Protection was switched on and the terminal was asked about it: the line "Terminal answered:" must start with "DECRQSS "\\"q" answered "1\\"q"". Protection was then switched off and the second answer must start with "0\\"q" (or "2\\"q", which means the same). A "(flag …)" number after either is not part of this check. Swapped numbers mean the terminal reports protection wrongly; "answered nothing" or "(no answer)" means it did not report it. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking whether new text is protected from erasing on Alacritty in an isolated X11 window (test demo)](../media/49/49dae92c8f912e5eba9136f1112f4ef156c865240bf59b9e2b7b78af8731d06a.png)

**What went wrong**

- Test *on*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *off*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-character-protection/README.md)

<sub>`dec-vt320/reports/decrqss-reports-character-protection` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-character-protection#on` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#off` 🚫, `dec-vt320/reports/decrqss-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145647Z-8c61`, single session with resets between cases, recorded 2026-12-19T14:56:47Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#on`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#off`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-reports-character-protection#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-unknown-request-has-no-data"></a>

## 🚫 Asking about a setting the terminal cannot report

When a program asks for a setting the terminal does not know, the terminal should answer with an empty report instead of staying silent or inventing a value. Programs rely on that to tell "not supported" apart from a real value, and to avoid waiting for an answer that never comes.

**What you should see:** The terminal was asked for a setting named "z", which no DEC terminal has. The line "Terminal answered:" must read "DECRQSS "z" answered nothing", like the correct answer above it; the "(flag …)" number after it is not part of this check. Any quoted text after "answered" means the terminal invented a value; "(no answer)" means it did not reply at all.

![Asking about a setting the terminal cannot report on Alacritty in an isolated X11 window (test demo)](../media/94/942dc850bb05a97b6ba89945d293112fc8d8a13fd859ca5f3f1e6e2fa992e840.png)

**What went wrong**

- Test *unknown-final*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-unknown-request-has-no-data/README.md)

<sub>`dec-vt320/reports/decrqss-unknown-request-has-no-data` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final` 🚫, `dec-vt320/reports/decrqss-unknown-request-has-no-data#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145647Z-8c61`, single session with resets between cases, recorded 2026-12-19T14:56:47Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment acff8d35e4d0673e1dfcb88cbacdd85f606e4f06025d21ffebce59127fe0c6f6.
- Note from test `dec-vt320/reports/decrqss-unknown-request-has-no-data#unknown-final`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Note from test `dec-vt320/reports/decrqss-unknown-request-has-no-data#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 setting report (DECRQSS). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrpss-valid-flag-is-zero"></a>

## 🚫 The first digit of a settings report says whether the question made sense

Every answer to a settings question starts with a digit saying whether the question was understood. The VT320's manuals say 0 means understood and 1 means not; later DEC documents, the VT420 and xterm use the opposite. A program that reads the digit has to know which convention the terminal follows.

**What you should see:** The terminal was asked for the text style, a setting it knows, and then for a setting named "z", which it does not know. Following the VT320 manuals, the first answer must start ESC P 0 $ r and the second must be exactly ESC P 1 $ r ESC \\, matching the correct answers above them. A terminal that follows DEC's later documents and xterm shows 1 in the first answer; its second line then reads "(not checked: an earlier step failed)", because checking stops at the first wrong answer. "(no answer)" means the terminal did not reply.

![The first digit of a settings report says whether the question made sense on Alacritty in an isolated X11 window (test demo)](../media/76/76c82dd052e3e3124a6df01d64b42e899e17a6cbd3e912d8898a31494ae7a13e.png)

**What went wrong**

- Test *valid*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *invalid*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrpss-valid-flag-is-zero/README.md)

<sub>`dec-vt320/reports/decrpss-valid-flag-is-zero` · status disputed · tests `dec-vt320/reports/decrpss-valid-flag-is-zero#valid` 🚫, `dec-vt320/reports/decrpss-valid-flag-is-zero#invalid` 🚫, `dec-vt320/reports/decrpss-valid-flag-is-zero#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T105636Z-4403`, single session with resets between cases, recorded 2026-12-19T10:56:36Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#valid`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#invalid`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrpss-valid-flag-is-zero#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-cursor-position"></a>

## 🚫 Asking for the saved-cursor details: the position

Besides the ordinary "where is the cursor" question, a VT320 can send a fuller report of everything that saving the cursor would remember: its position, the text style, the character sets in use and a few flags. A program uses it to save that state and restore it later. This behaviour checks the position part of the report.

**What you should see:** The cursor was put in the gap of the brackets on row 8, column 31, and the terminal was asked for the fuller report. The line "Terminal answered:" must match "Correct answer: DECCIR reports row 8, col 31, page 1" above it. Other numbers mean the report gives the wrong place; "(no answer)" means the terminal does not send this report.

![Asking for the saved-cursor details: the position on Alacritty in an isolated X11 window (test demo)](../media/0c/0c1417344e48bb9f6e2fe25d649bb8ffa0379d03440c69157a3a7215a6b6b74e.png)

**What went wrong**

- Test *mid-screen*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *bottom-right*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-cursor-position/README.md)

<sub>`dec-vt320/reports/deccir-reports-cursor-position` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-cursor-position#mid-screen` 🚫, `dec-vt320/reports/deccir-reports-cursor-position#bottom-right` 🚫, `dec-vt320/reports/deccir-reports-cursor-position#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T193642Z-26ea`, single cold capture, recorded 2026-12-19T19:36:42Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment f02f120e25c42608020780cc700c19091d7d26392de38bddf093115114c89b92.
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

- Run `2026-12-19T105636Z-4403`, single session with resets between cases, recorded 2026-12-19T10:56:36Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment d8faa2ec41aff6c169c1a6c379429b3ccf2bd48ad0a6c6f2e95bedf35444c207.

</details>

<a id="dec-vt320-reports-deccir-reports-graphic-rendition"></a>

## 🚫 Asking for the saved-cursor details: the text style

The fuller cursor report also says which text styles are switched on for writing: bold, underline, blinking and reverse colours. A program that saves the cursor through this report and later restores it needs these styles reported correctly, or the text it writes afterwards changes appearance.

**What you should see:** Bold and underline were switched on and the report requested: the first "Terminal answered:" line must match "DECCIR reports attrs (:BOLD :UNDERLINE)". Then blinking and reverse colours alone were switched on: the second line must match "DECCIR reports attrs (:BLINK :REVERSE)". A missing or extra name means the report gets the styles wrong; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: the text style on Alacritty in an isolated X11 window (test demo)](../media/8b/8b47a1b23059fcfeddfaedc44c0bbba952b63e925ac2c3a733f34c9b761daca4.png)

**What went wrong**

- Test *bold-underline*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *blink-reverse*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *normal*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-graphic-rendition/README.md)

<sub>`dec-vt320/reports/deccir-reports-graphic-rendition` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-graphic-rendition#bold-underline` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#blink-reverse` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#normal` 🚫, `dec-vt320/reports/deccir-reports-graphic-rendition#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141244Z-d8d4`, single session with resets between cases, recorded 2026-12-19T14:12:44Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a144c8acee9655a05e92fa28e2b728eb70ee72b6773227ed08ee62ea83e1af1b.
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

![Asking for the saved-cursor details: the character sets on Alacritty in an isolated X11 window (test demo)](../media/19/1948cbc167fcc2e1412320b595114b4f4f3e0686e6253271810b9575bde1d206.png)

**What went wrong**

- Test *g1-line-drawing*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-sets/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-sets` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing` 🚫, `dec-vt320/reports/deccir-reports-character-sets#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141244Z-d8d4`, single session with resets between cases, recorded 2026-12-19T14:12:44Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a144c8acee9655a05e92fa28e2b728eb70ee72b6773227ed08ee62ea83e1af1b.
- Note from test `dec-vt320/reports/deccir-reports-character-sets#g1-line-drawing`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-character-sets#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-dectabsr-lists-tab-stops"></a>

## 🚫 Asking where the tab stops are

The tab key moves the cursor to the next tab stop, and a program can set and clear those stops. It can also ask the terminal for the list of stops, so it can set its own for a table and put the original ones back afterwards.

**What you should see:** All tab stops were cleared and new ones set at columns 5, 12 and 30, marked by dots on row 6. On row 7 the letters A, B and C were written after tabs and sit under the dots. The line "Terminal answered:" must match "Correct answer: tab stops at 5, 12, 30" above it. Other numbers mean the report lists the wrong stops; "(no answer)" means the terminal does not send this report.

![Asking where the tab stops are on Alacritty in an isolated X11 window (test demo)](../media/db/db42fbc8214c0fa766764753073280e8a802e4cc5b996fb8bbb74ff24365d95c.png)

**What went wrong**

- Test *three-stops*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Test *none*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 tab stop report (DECTABSR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/dectabsr-lists-tab-stops/README.md)

<sub>`dec-vt320/reports/dectabsr-lists-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/dectabsr-lists-tab-stops#three-stops` 🚫, `dec-vt320/reports/dectabsr-lists-tab-stops#none` 🚫, `dec-vt320/reports/dectabsr-lists-tab-stops#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T193642Z-26ea`, single cold capture, recorded 2026-12-19T19:36:42Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment f02f120e25c42608020780cc700c19091d7d26392de38bddf093115114c89b92.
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

![Putting back a saved list of tab stops on Alacritty in an isolated X11 window (test demo)](../media/60/609fc06bf444fa48552017ddda344eeb449c2bb0b770b3bca349b9e265d26156.png)

**What went wrong**

- Test *reported*: expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80
- Test *tab-walk*: expected the terminal to report the cursor at row 3, column 5; it reported row 3, column 80
- Test *demo*: expected the terminal to report the cursor at row 8, column 30; it reported row 8, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrsps-restores-tab-stops/README.md)

<sub>`dec-vt320/reports/decrsps-restores-tab-stops` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrsps-restores-tab-stops#reported` ❌, `dec-vt320/reports/decrsps-restores-tab-stops#tab-walk` ❌, `dec-vt320/reports/decrsps-restores-tab-stops#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T144850Z-82b1`, primary cold run of a paired acquisition, recorded 2026-12-22T14:48:50Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment c3e8ecd5c5f4a229e48e8f865f608ad44e30fd36e15da11d002e8fe6bbe83eec.
- Note from test `dec-vt320/reports/decrsps-restores-tab-stops#reported`: After restoring the stops, Tab reached column 80. After explicitly setting a stop at column 5, the same Tab reached column 5.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqupss-reports-supplemental-set"></a>

## 🚫 Asking which set of accented letters the user prefers

A VT320 has two extra character sets for accented letters and symbols, DEC's own and the international Latin-1 set; the user picks one in the terminal's settings, and DEC's is the factory choice. A program can ask which one is picked, so that it sends accented letters in the codes the terminal will show correctly.

**What you should see:** The terminal, with its factory settings, was asked which extra character set the user prefers. The line "Terminal answered:" must match the correct answer above it, ESC P 0 ! u % 5 ESC \\, which names DEC's own set. ESC P 1 ! u A ESC \\ names the equally valid Latin-1 preference; any other letters after the u name a set that is not a supplemental set at all; "(no answer)" means the terminal does not answer the question.

![Asking which set of accented letters the user prefers on Alacritty in an isolated X11 window (test demo)](../media/04/04b37c32fe602fedf0deefbebee93e0354c82ba08d1956279d0c3801cbbefc10.png)

**What went wrong**

- Test *factory-default*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqupss-reports-supplemental-set/README.md)

<sub>`dec-vt320/reports/decrqupss-reports-supplemental-set` · status draft · tests `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default` 🚫, `dec-vt320/reports/decrqupss-reports-supplemental-set#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T193642Z-26ea`, single cold capture, recorded 2026-12-19T19:36:42Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment f02f120e25c42608020780cc700c19091d7d26392de38bddf093115114c89b92.
- Note from test `dec-vt320/reports/decrqupss-reports-supplemental-set#factory-default`: no reply before the sentinel
- Note from test `dec-vt320/reports/decrqupss-reports-supplemental-set#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-character-protection"></a>

## 🚫 Asking whether saved-cursor text is protected from erasing

The full cursor report includes whether newly written text is protected from selective erasing. A program saving this report needs that flag to restore the protection correctly.

**What you should see:** Protection is switched on and then off. The two answers should say protected T and protected NIL respectively. A second T means the report kept protection switched on after it was cleared.

![Asking whether saved-cursor text is protected from erasing on Alacritty in an isolated X11 window (test demo)](../media/29/2963677eb7318f4ae031ef892fa867559612560ee46b8f85ef6c129dcc46535e.png)

**What went wrong**

- Test *on-and-off*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-character-protection/README.md)

<sub>`dec-vt320/reports/deccir-reports-character-protection` · status draft · tests `dec-vt320/reports/deccir-reports-character-protection#on-and-off` 🚫, `dec-vt320/reports/deccir-reports-character-protection#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T141244Z-d8d4`, single session with resets between cases, recorded 2026-12-19T14:12:44Z.
- Terminal `alacritty 0.17.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: ALACRITTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment a144c8acee9655a05e92fa28e2b728eb70ee72b6773227ed08ee62ea83e1af1b.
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
| dec-vt320 | 39.3% (11/28) | 90.3% (28/31) | 31 | 11 | 6 | 0 | 11 | 3 | 0 | 0 |
| dec-vt320 (own) | 16.7% (3/18) | 85.7% (18/21) | 21 | 3 | 4 | 0 | 11 | 3 | 0 | 0 |
| dec-vt220 (own) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (4/5, n<10) | 100% (5/5) | 5 | 4 | 1 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | 80% (8/10) | 100% (10/10) | 10 | 8 | 2 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | — (0/1, n<10) | 100% (1/1) | 1 | 0 | 1 | 0 | 0 | 0 | 0 | 0 |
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
| L2 dec-vt220 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L3 | — (5/5, n<10) | 100% (5/5) | 5 | 5 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T070218Z-9405`: primary cold run of a paired acquisition · no level limit · 5 behaviours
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
- Run `2026-12-22T144850Z-82b1`: primary cold run of a paired acquisition · no level limit · 4 behaviours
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
- Run `2026-12-20T220221Z-9e03`: single cold capture · no level limit · 2 behaviours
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
- Run `2026-12-19T193642Z-26ea`: single cold capture · no level limit · 8 behaviours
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
- Run `2026-12-19T145647Z-8c61`: single session with resets between cases · no level limit · 5 behaviours
- device attributes (DA1): `?6c`
- secondary device attributes (DA2): `>0;2600;1c`
- version (XTVERSION): —
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 1
- terminal's own plain text copy: `:alacritty`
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
- Run `2026-12-19T141244Z-d8d4`: single session with resets between cases · no level limit · 3 behaviours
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
- Run `2026-12-19T105636Z-4403`: single session with resets between cases · no level limit · 6 behaviours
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
