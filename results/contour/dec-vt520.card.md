# How Contour in an isolated X11 window did against DEC VT520 / VT525 (DEC Level 5)

Contour running on a private display with a fixed font and a fresh configuration, with its tab bar, status line, scrollbar and animations turned off. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results counted 30 behaviours: 16 pass, 10 fail, 1 unsupported, 3 unobservable. 1 more was measured only in part and is not counted. Of the unobservable ones: 1 blocked by another check, 2 not checked yet.

<sub>Verification of the rules themselves: 2 verified; 26 awaiting re-verification; 3 draft.</sub>

<sub>ttest scorecard · terminal `contour` 0.8.0.9335 · standard `dec-vt520`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 30 of the 241 behaviours in [DEC VT520 / VT525 (DEC Level 5)](../../library/README.md#dec-vt520) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. 1 more was measured only in part and is not counted. The remaining 210 have not been run on Contour in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ❌ fail | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ❔ not checked yet<sub> · not counted: the runs did not measure every required step</sub> | [Saving and restoring origin mode](#dec-vt100-cursor-decsc-saves-origin-mode) | When origin mode is on, cursor jumps count from the top of the scrolling region.<br>*Not all required rows were checked.* |
| ❌ fail | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ✅ pass | [Identifying as a VT520](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT520 answers with 65, the code for a level 5 DEC terminal, followed by a list of numbers naming its optional features, such as 132 columns or a printer port. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ✅ pass | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ❌ fail | [Asking for a compatibility level that does not exist changes nothing](#dec-vt220-level-decscl-ignores-unsupported-level) | If a program asks a terminal for a compatibility level it does not have, the request must be ignored, not half-obeyed: in particular the terminal must not reset its settings. |
| ❌ fail | [In VT100 mode the soft reset is ignored](#dec-vt220-level-decstr-ignored-at-level-one) | When a VT220 is told to behave like a VT100, it must also ignore the VT220's own commands, because a real VT100 does not know them. |
| ✅ pass | [Asking the terminal for its model number and version](#dec-vt220-reports-da2-reply-shape) | Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. |
| ✅ pass | [A soft reset does not move the cursor](#dec-vt220-reset-decstr-keeps-cursor-position) | A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. |
| ✅ pass | [A soft reset undoes a scrolling region and relative addressing](#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. |
| ✅ pass | [Still identifying as a VT520 after switching to an older mode](#dec-vt320-level-da1-keeps-level-three-after-decscl) | When a VT520 is told to behave like an older terminal, it still tells programs that ask what it is that it is a level 5 terminal. |
| 🚫 unsupported | [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level) | A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. |
| ⏸️ blocked by another check | [Choosing to work as a VT420](#dec-vt420-level-decscl-sixty-four-selects-level-four) | Not scored: it relies on [“Asking which terminal generation the terminal is imitating”](#dec-vt320-reports-decrqss-reports-conformance-level), which came out unsupported on this terminal. |
| ✅ pass | [Asking for the saved-cursor details: origin mode and the waiting wrap](#dec-vt320-reports-deccir-reports-origin-and-wrap-flags) | The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. |
| ❌ fail | [Setting the left and right margins](#dec-vt420-margins-decslrm-sets-left-and-right-margins) | Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. |
| ❌ fail | [With origin mode, rows and columns count from the margins](#dec-vt420-margins-cup-honours-left-right-margins) | In origin mode a program gives positions relative to the top-left corner of its margin area instead of the whole screen, and the cursor cannot leave that area. |
| ❔ not checked yet | [Changing the colours of ordinary text (VT525)](#dec-vt520-colour-decac-assigns-normal-text-colours) | The colour VT525 lets a program choose which two colours ordinary text uses, the letters and the background behind them, out of its sixteen colours.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ❔ not checked yet | [Colours for bold, underlined or reverse text (VT525)](#dec-vt520-colour-decatc-assigns-attribute-colours) | Older terminals showed bold, underlined, blinking or reverse text in one colour.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ❌ fail | [Asking for the standard cursor shape](#dec-vt520-cursor-decscusr-zero-selects-blinking-block) | A program can choose how the cursor looks: a block or an underline, blinking or steady. |
| ✅ pass (animation not verified) | [Choosing a block cursor, blinking or steady](#dec-vt520-cursor-decscusr-selects-block-styles) | A program can ask for the cursor to be a solid block that either blinks or stays lit. |
| ✅ pass (animation not verified) | [Choosing an underline cursor, blinking or steady](#dec-vt520-cursor-decscusr-selects-underline-styles) | Instead of a solid block, a program can ask for the cursor to be a thin line under the character position, blinking or steady. |
| ✅ pass | [Switching the terminal into its VT520 (level 5) mode](#dec-vt520-level-decscl-sixty-five-selects-level-five) | DEC terminals can be told to behave like an older, simpler model, which DEC calls a conformance level; the VT520 adds level 5, its own full feature set. |
| ❌ fail | [Keeping the screen when switching between 80 and 132 columns](#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC terminals can switch between 80 and 132 characters per line, and normally wipe the screen when they do. |
| ✅ pass | [A block cursor and an underline cursor](#dec-vt520-rendering-decscusr-selects-visible-shape) | Two pictures show the same cursor position between brackets. |
| ❌ fail | [Choosing which terminal model to identify as](#dec-vt520-reports-dectid-selects-primary-da-answer) | A VT520 can be told to identify itself as an older DEC model, so that old programs which only recognise, say, a VT102 accept it. |
| ✅ pass | [Telling programs it is a VT520 when asked for model details](#dec-vt520-reports-da2-identifies-vt520) | Besides the basic identification, a program can ask DEC terminals for a second, more detailed one: the exact model, its firmware version and the keyboard attached. |
| ❌ fail | [Resetting tab stops to every 8 columns in one step](#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns) | Tab stops are the columns the cursor jumps to when a tab character arrives. |

<a id="ecma-48-cursor-cup"></a>

## ✅ Jumping the cursor to a row and column

A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. Full-screen programs such as text editors, file managers and status bars depend on it to put each piece of text exactly where it belongs.

**What you should see:** A rectangular frame with + corners, - along the top and bottom and | down both sides, with the sentence "This line should be inside the box" inside it, and the cursor resting in the gap of the brackets at the end of "The cursor should rest between these brackets: \[ \]". When jumps go to the wrong place the frame comes out broken or scattered, the sentence lands outside it, and the cursor sits somewhere else.

![Jumping the cursor to a row and column on Contour in an isolated X11 window (test demo)](../media/ec/ec09d10d0b4dd28b27773408698d38e6578c24b2037ad9ee832bfb3ff7d95dce.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/cursor/cup/README.md)

<sub>`ecma-48/cursor/cup` · status verified · tests `ecma-48/cursor/cup#positions` ✅, `ecma-48/cursor/cup#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T212555Z-6010`, primary cold run of a paired acquisition, recorded 2026-12-22T21:25:55Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9ccbff2e8f67a4c036ea17ed366fc86c9e680dad`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Contour in an isolated X11 window (test demo)](../media/06/06f8c97ea17a2112e4b520536dce84b3310c7ea7877e9fab6822c1b2460c32b3.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T072632Z-1f8c`, primary cold run of a paired acquisition, recorded 2026-12-23T07:26:32Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 714bcf9334e21bd73bdbd1f053ac55516fa3e52dfc81f3429a509b4d2d3bf104.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on Contour in an isolated X11 window (test demo)](../media/3e/3e087427515719fb6f148ab68eb88d01842ecb368a90ca0db10b00146415a561.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T212555Z-6010`, primary cold run of a paired acquisition, recorded 2026-12-22T21:25:55Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9ccbff2e8f67a4c036ea17ed366fc86c9e680dad`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ❌ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Contour in an isolated X11 window (test demo)](../media/61/61fc232e6c87fa005aa67c3cad5e8373cf89259aa989060a5af5cf2b41a0c72e.png)

Screen measurements for test relative-line <img src="../media/30/3037d1b28afb25e22694cf8868b17151cb4ae1bf7e386a73a6f80cc6902a53df.png" alt="cursor on a space" width="240"> <img src="../media/be/bea1404743b9d507a980ff504beefd7c12e90744d7eae80e077ce0b66ef48af5.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/e6/e6cfda17832143abdd21f0f02340581eabe0d1d4f3db83df5486e994976d0d36.png" alt="cursor on a space" width="240"> <img src="../media/22/22f84542941845f59fd71c699d43de44c02294469a76b84a76c038825cf3f691.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/cf/cfc823ea5c2bb370e97c29c28832e394b153511e1aadc8720bef7b41da5f8fcc.png" alt="before reading the screen" width="240"> <img src="../media/cf/cfc823ea5c2bb370e97c29c28832e394b153511e1aadc8720bef7b41da5f8fcc.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/56/56d0a5a073ddb912cae049d634fed068b9e508130e21648c3f55432c07f1e23f.png" alt="cursor on a space" width="240"> <img src="../media/89/89113ff75616924ac5dc2e4b47f4ea6df0aadeafc571ab5abcf096902d14d8ac.png" alt="cursor on A" width="240"> <img src="../media/95/95053b7244f53f3057787d84cb34860ccbbd7c52bea4e841b4a8bf18822b60a2.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/f8/f842fbffc5ceaa4e61845437ae8f636613fa7c5e40c772c08560ee6d57c08ff2.png" alt="before reading the screen" width="240"> <img src="../media/f8/f842fbffc5ceaa4e61845437ae8f636613fa7c5e40c772c08560ee6d57c08ff2.png" alt="after reading the screen" width="240"> <img src="../media/f8/f842fbffc5ceaa4e61845437ae8f636613fa7c5e40c772c08560ee6d57c08ff2.png" alt="before reading the screen" width="240"> <img src="../media/f8/f842fbffc5ceaa4e61845437ae8f636613fa7c5e40c772c08560ee6d57c08ff2.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *clamped-to-region*: expected the cursor at row 10, column 1; the cursor was at row 24, column 1
- Test *demo*: expected the cell at row 10, column 1 to hold “B”; the cell at row 10, column 1 held “.”

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ❌, `dec-vt100/cursor/cup-honours-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T072632Z-1f8c`, primary cold run of a paired acquisition, recorded 2026-12-23T07:26:32Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 714bcf9334e21bd73bdbd1f053ac55516fa3e52dfc81f3429a509b4d2d3bf104.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-origin-mode"></a>

## ❔ Saving and restoring origin mode

When origin mode is on, cursor jumps count from the top of the scrolling region. The terminal remembers whether that mode was on when a program saves the cursor and switches it back on restore, so a program that saved its place inside the region can return to it with its counting unchanged.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. The letter A covers the dot on row 10, the region's last row: it was written after restoring a cursor saved with origin mode on (origin mode was switched off in between) and jumping to row 99, which stops at the region's bottom only while origin mode is on. When origin mode is not restored, A lands on the bottom row of the screen and the dot stays visible.

*No screenshot was captured for this behaviour in this run.*

2 required cases still lack a current result. This partial selection cannot establish a pass.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-origin-mode/README.md)

<sub>`dec-vt100/cursor/decsc-saves-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T212555Z-6010`, primary cold run of a paired acquisition, recorded 2026-12-22T21:25:55Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9ccbff2e8f67a4c036ea17ed366fc86c9e680dad`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt100/cursor/decsc-saves-origin-mode#restores-origin-mode-reset`: The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ❌ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Contour in an isolated X11 window (test demo)](../media/ed/ed3b162ed158ef58f32d3cb90a46fe53ecfa2647af259187ded9497b1af799f3.png)

Screen measurements for test home-of-region <img src="../media/4c/4c69e98aa4f5d1d5b6c292a75ba1db9ccb93327bced3ee6c6dfc33ea649b0b64.png" alt="cursor on a space" width="240"> <img src="../media/5b/5b63978681b0409dcff8cf3a34249296fca2110cb396e206ed5967d4a7f59e50.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/30/3093d0286256f1ee8007481dfaeaebf74f0862b072dbefd277da696da2e920c7.png" alt="cursor on a space" width="240"> <img src="../media/cc/cc8b4ad4abd5186fe728b356c545a7c5b972c50c441d8345d9592b6b12253fb2.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/6a/6a72081a4c9ee124d420af8dcc0872264621914a0d3b25bd3cdc39e72e891a7b.png" alt="cursor on a space" width="240"> <img src="../media/59/5945b735147f7dc783218b09864df2e119c1c341e8c2851cf8a3c8667e4f9459.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="before reading the screen" width="240"> <img src="../media/4d/4dc200bfdcf87af78648c741f009ca2e65da1081fbb6f9b1808a8a81036c8e12.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/e6/e66a4b6d56b4aaaec41eb548bad94162d91d160b4e076127e6b10f5fc02b9a65.png" alt="cursor on a space" width="240"> <img src="../media/a4/a49d87e81d23fa931658bacf8583e85fde7e27442c5fdc3c033ba99225ba9417.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/86/8694d5e8d5cf0f0d7ae189fee05dcb4c180cf70f5c9988e8bd370c4537d7b9e1.png" alt="before reading the screen" width="240"> <img src="../media/86/8694d5e8d5cf0f0d7ae189fee05dcb4c180cf70f5c9988e8bd370c4537d7b9e1.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *home-of-region*: expected the terminal to report the cursor at row 1, column 1; it answered `ESC [ - 3 ; 1 R`
- Test *after-relative-motion*: expected the terminal to report the cursor at row 3, column 4; it answered `ESC [ - 1 ; 4 R`
- Test *demo*: expected the cursor at row 7, column 4; the cursor was at row 3, column 4

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T072632Z-1f8c`, primary cold run of a paired acquisition, recorded 2026-12-23T07:26:32Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 714bcf9334e21bd73bdbd1f053ac55516fa3e52dfc81f3429a509b4d2d3bf104.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#home-of-region`: A cursor report cannot have a negative row.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion`: A cursor report cannot have a negative row.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ✅ Identifying as a VT520

Asked what kind of device it is, a VT520 answers with 65, the code for a level 5 DEC terminal, followed by a list of numbers naming its optional features, such as 132 columns or a printer port. Programs read the first number to learn which generation of DEC functions they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" must start with ESC \[ ? 6 5, as the "Correct answer:" line above it does; the numbers after 65 list optional features and may differ from terminal to terminal, and a long answer continues on the next line. A VT100-style answer such as ESC \[ ? 1 ; 2 c, or 6 4 (a VT420 or VT510) in place of 6 5, means the terminal is not identifying as a VT520.

![Identifying as a VT520 on Contour in an isolated X11 window (test demo)](../media/fe/fe8c83347452ad8809f58516ada1eb88487d07cf845281f4ac0f65fa3da9c95d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt520)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt520 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ✅, `dec-vt100/reports/da1-vt100-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110214Z-1fc8`, single session with resets between cases, recorded 2026-12-19T11:02:14Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on Contour in an isolated X11 window (test demo)](../media/94/94046b7d5d4a10f508d0524740e921bbf2434229e3d4c770bca25f299164479d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T212555Z-6010`, primary cold run of a paired acquisition, recorded 2026-12-22T21:25:55Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9ccbff2e8f67a4c036ea17ed366fc86c9e680dad`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt100/wrap/decawm-pending-wrap#advance`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/wrap/decawm-pending-wrap#mid-screen`: Readback: screen checksum (DECRQCRA)
- Note from test `dec-vt100/wrap/decawm-pending-wrap#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ✅ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on Contour in an isolated X11 window (test demo)](../media/d8/d8fdfd3522df93b4723cdcecff16eca219a3b737bb657fe99c331ca731ae9d3b.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ✅, `dec-vt220/level/decscl-performs-soft-reset#margins` ✅, `dec-vt220/level/decscl-performs-soft-reset#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T072632Z-1f8c`, primary cold run of a paired acquisition, recorded 2026-12-23T07:26:32Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 714bcf9334e21bd73bdbd1f053ac55516fa3e52dfc81f3429a509b4d2d3bf104.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 5; The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 5; The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: Readback: screen checksum (DECRQCRA); reprobed after DECSCL: level 5; The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-ignores-unsupported-level"></a>

## ❌ Asking for a compatibility level that does not exist changes nothing

If a program asks a terminal for a compatibility level it does not have, the request must be ignored, not half-obeyed: in particular the terminal must not reset its settings. Programs written for newer terminals can then ask for their level without upsetting older ones.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, and the terminal was then asked for compatibility level 69, which no terminal has. Nothing should change: the cursor was then sent to "row 24", which inside the region means its last row, row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2", the position after A counted from the top of the region. A terminal that reset itself puts the A on row 24 instead and answers row 24.

![Asking for a compatibility level that does not exist changes nothing on Contour in an isolated X11 window (test demo)](../media/be/bef696cd1e0b00d1a9b9185ed26ccec8a48c605003f6f0ec375d2a0500311b5f.png)

Screen measurements for test demo <img src="../media/94/9486c412f70d200dd423bb6790fcf8fc718905408121be437de4cfaa71eaca48.png" alt="cursor on a space" width="240"> <img src="../media/76/76889b15a7cad14d00d4f99ff60b64dba3bc4297aeaddb2001b3a1ba9e798d67.png" alt="cursor on A" width="240"> <img src="../media/9d/9d03dfe1bf6e59bce0931d69dcb7dae9b7e0ae638bfe8f75ecb9032adeb3c708.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/c4/c4559aaaf764dc018fa115f615adf04dc900852261c8c709ef04be05d095c5c7.png" alt="before reading the screen" width="240"> <img src="../media/c4/c4559aaaf764dc018fa115f615adf04dc900852261c8c709ef04be05d095c5c7.png" alt="after reading the screen" width="240">

Screen measurements for test keeps-origin-mode <img src="../media/78/78e89d0100686f7b7a7b14a7d6f40c063bc70b0b492a91e78f96395f7ade58d1.png" alt="cursor on a space" width="240"> <img src="../media/2c/2c8a6a5910638bc3819cf3a6f362e046f5fccdd0cf7d90b34f6fdfad1c3b5197.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/cf/cfc823ea5c2bb370e97c29c28832e394b153511e1aadc8720bef7b41da5f8fcc.png" alt="before reading the screen" width="240"> <img src="../media/cf/cfc823ea5c2bb370e97c29c28832e394b153511e1aadc8720bef7b41da5f8fcc.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *demo*: expected the cursor at row 10, column 2; the cursor was at row 24, column 2
- Test *keeps-origin-mode*: expected the cursor at row 10, column 1; the cursor was at row 24, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-ignores-unsupported-level/README.md)

<sub>`dec-vt220/level/decscl-ignores-unsupported-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-ignores-unsupported-level#demo` ❌, `dec-vt220/level/decscl-ignores-unsupported-level#keeps-origin-mode` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T212555Z-6010`, primary cold run of a paired acquisition, recorded 2026-12-22T21:25:55Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9ccbff2e8f67a4c036ea17ed366fc86c9e680dad`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt220/level/decscl-ignores-unsupported-level#demo`: The cursor was in a different screen cell; reprobed after DECSCL: level 5; Measured on two matching screen images without a cursor report
- Note from test `dec-vt220/level/decscl-ignores-unsupported-level#keeps-origin-mode`: The cursor was in a different screen cell; reprobed after DECSCL: level 5; Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decstr-ignored-at-level-one"></a>

## ❌ In VT100 mode the soft reset is ignored

When a VT220 is told to behave like a VT100, it must also ignore the VT220's own commands, because a real VT100 does not know them. The soft reset is one of them, so in VT100 mode it must change nothing.

**What you should see:** The terminal was switched to VT100 mode, rows 5 to 10 were made a scrolling region with positions counted from its top, and then a soft reset was sent, which a VT100 does not know. The cursor was then sent to "row 24", which inside the region means row 10, so the A covers the dot on row 10. The line "Terminal answered:" must match "Correct answer: row 6, column 2". A terminal that obeyed the soft reset puts the A on row 24 and answers row 24.

![In VT100 mode the soft reset is ignored on Contour in an isolated X11 window (test demo)](../media/4d/4d8932b9518b6ca0bd7d4f26853c4ed457af1a030dcc8a285b0402f634a963b7.png)

Screen measurements for test demo <img src="../media/e0/e0582b778b3d4bda670ae270871c8f6391901e5e09857e8849e8a9dafd32834a.png" alt="cursor on a space" width="240"> <img src="../media/fd/fdb4d21ba125ba7ee60e4162ffa4e6fc450da8cd6e924926d1562e628b7352a0.png" alt="cursor on A" width="240"> <img src="../media/14/140ccfcbfbd7a3ec72aabf223fbb9609664e0d200b51ecc24434a5e71f05b47e.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/3f/3fb422428ee7e7bc61faae688139822bd9ff8ee4fc2fc3162e124d71c03bb76e.png" alt="before reading the screen" width="240"> <img src="../media/3f/3fb422428ee7e7bc61faae688139822bd9ff8ee4fc2fc3162e124d71c03bb76e.png" alt="after reading the screen" width="240">

Screen measurements for test keeps-origin-mode <img src="../media/c2/c25609063553a42cac8e0ceb0aa8ddd1d7920668a59288acbcabfcea4f3b1f00.png" alt="cursor on a space" width="240"> <img src="../media/71/714ff8f2eaac512fd964a4fe905d38d4444a9663451e2604d4102c378822a246.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/cf/cfc823ea5c2bb370e97c29c28832e394b153511e1aadc8720bef7b41da5f8fcc.png" alt="before reading the screen" width="240"> <img src="../media/cf/cfc823ea5c2bb370e97c29c28832e394b153511e1aadc8720bef7b41da5f8fcc.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *demo*: expected the cursor at row 10, column 2; the cursor was at row 24, column 2
- Test *keeps-origin-mode*: expected the cursor at row 10, column 1; the cursor was at row 24, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decstr-ignored-at-level-one/README.md)

<sub>`dec-vt220/level/decstr-ignored-at-level-one` · status draft · tests `dec-vt220/level/decstr-ignored-at-level-one#demo` ❌, `dec-vt220/level/decstr-ignored-at-level-one#keeps-origin-mode` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T212555Z-6010`, primary cold run of a paired acquisition, recorded 2026-12-22T21:25:55Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9ccbff2e8f67a4c036ea17ed366fc86c9e680dad`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt220/level/decstr-ignored-at-level-one#demo`: The cursor was in a different screen cell; reprobed after DECSCL: level 5; Measured on two matching screen images without a cursor report
- Note from test `dec-vt220/level/decstr-ignored-at-level-one#keeps-origin-mode`: The cursor was in a different screen cell; reprobed after DECSCL: level 5; Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-da2-reply-shape"></a>

## ✅ Asking the terminal for its model number and version

Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. The answer is a short coded reply with a few numbers, which programs use to work around known quirks of particular models.

**What you should see:** The terminal was asked for its model number and version. The line "Terminal answered:" shows its reply character by character: ESC \[ &gt;, at least two numbers separated by ; and a final c, like the example on the line "Correct answer:" (a VT220 sends 1 as its first number and three numbers in all; the version and options vary). "(no answer)", a reply without the &gt;, or one with fewer than two numbers, is a failure.

![Asking the terminal for its model number and version on Contour in an isolated X11 window (test demo)](../media/aa/aa269edcff77ff151a847d99c9d523b47234bae812a1e069102b703e724ed9cc.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reports/da2-reply-shape/README.md)

<sub>`dec-vt220/reports/da2-reply-shape` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/reports/da2-reply-shape#no-parameter` ✅, `dec-vt220/reports/da2-reply-shape#zero-parameter` ✅, `dec-vt220/reports/da2-reply-shape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110214Z-1fc8`, single session with resets between cases, recorded 2026-12-19T11:02:14Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-keeps-cursor-position"></a>

## ✅ A soft reset does not move the cursor

A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. Unlike a full reset, it must leave the cursor where it was, so a program can tidy up the terminal's settings in the middle of drawing and carry on writing at the same place.

**What you should see:** The cursor was put on the dot after "Soft reset here -&gt;" in row 8, and then the terminal got a soft reset. A \* was written straight after the reset, so it should cover that dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 8, column 41", the place just after the \*. A terminal that sends the cursor home on a soft reset puts the \* in the top-left corner over the first letter of the title, and answers row 1, column 2.

![A soft reset does not move the cursor on Contour in an isolated X11 window (test demo)](../media/de/dec4ab292fb3b85e5d6c5c33958ee9bb8387fa0f9018b9f6d4a8a1c6fda2a135.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reset/decstr-keeps-cursor-position/README.md)

<sub>`dec-vt220/reset/decstr-keeps-cursor-position` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-keeps-cursor-position#bottom-right` ✅, `dec-vt220/reset/decstr-keeps-cursor-position#demo` ✅, `dec-vt220/reset/decstr-keeps-cursor-position#mid-screen` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T212555Z-6010`, primary cold run of a paired acquisition, recorded 2026-12-22T21:25:55Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9ccbff2e8f67a4c036ea17ed366fc86c9e680dad`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt220/reset/decstr-keeps-cursor-position#demo`: Readback: screen checksum (DECRQCRA)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-origin-mode-and-margins"></a>

## ✅ A soft reset undoes a scrolling region and relative addressing

Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. A soft reset must undo both, so the next program finds the whole screen scrolling and row numbers counted from the top of the screen.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal got a soft reset. The A covers the dot at the start of row 12 (counted from the top of the screen), and the B covers the dot at the start of row 11, because a line feed from row 10 simply moved down. The sentence on row 6 has not moved. If origin mode survived, the A lands on row 10 instead; if the scrolling region survived, the line feed scrolls rows 5 to 10 up, the sentence moves to row 5 and the B ends up on row 10.

![A soft reset undoes a scrolling region and relative addressing on Contour in an isolated X11 window (test demo)](../media/81/810e1406379f6a11019169bcbb2f5a6ae0c6b1dbe57060921f01f0b95e91f942.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-origin-mode-and-margins/README.md)

<sub>`dec-vt220/reset/decstr-resets-origin-mode-and-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-resets-origin-mode-and-margins#origin-mode` ✅, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#margins` ✅, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T212555Z-6010`, primary cold run of a paired acquisition, recorded 2026-12-22T21:25:55Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9ccbff2e8f67a4c036ea17ed366fc86c9e680dad`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt220/reset/decstr-resets-origin-mode-and-margins#origin-mode`: The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.
- Note from test `dec-vt220/reset/decstr-resets-origin-mode-and-margins#margins`: The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.
- Note from test `dec-vt220/reset/decstr-resets-origin-mode-and-margins#demo`: Readback: screen checksum (DECRQCRA); The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-level-da1-keeps-level-three-after-decscl"></a>

## ✅ Still identifying as a VT520 after switching to an older mode

When a VT520 is told to behave like an older terminal, it still tells programs that ask what it is that it is a level 5 terminal. A program can therefore find out what the terminal really is, even after some other program has switched it into a compatibility mode.

**What you should see:** The terminal was switched to its level 1 (VT100) mode and then asked what kind of device it is. The line "Terminal answered:" must start with ESC \[ ? 6 5, as the "Correct answer:" line above it does; the numbers after 65 list optional features and may differ, and a long answer continues on the next line. A terminal that changes its identity with the level answers something else, for example ESC \[ ? 1 ; 2 c, the answer of a VT100.

![Still identifying as a VT520 after switching to an older mode on Contour in an isolated X11 window (test demo)](../media/00/00b15e1d750d60d9c2d68f193648f0b2391a9db114c40b687d370ab26649a7b5.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/level/da1-keeps-level-three-after-decscl/README.md#in-dec-vt520)

<sub>`dec-vt320/level/da1-keeps-level-three-after-decscl` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt520 · tests `dec-vt320/level/da1-keeps-level-three-after-decscl#demo` ✅, `dec-vt320/level/da1-keeps-level-three-after-decscl#level-four` ✅, `dec-vt320/level/da1-keeps-level-three-after-decscl#vt100-mode` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T212555Z-6010`, primary cold run of a paired acquisition, recorded 2026-12-22T21:25:55Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9ccbff2e8f67a4c036ea17ed366fc86c9e680dad`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt320/level/da1-keeps-level-three-after-decscl#demo`: reprobed after DECSCL: level 5
- Note from test `dec-vt320/level/da1-keeps-level-three-after-decscl#level-four`: reprobed after DECSCL: level 5
- Note from test `dec-vt320/level/da1-keeps-level-three-after-decscl#vt100-mode`: reprobed after DECSCL: level 5
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-conformance-level"></a>

## 🚫 Asking which terminal generation the terminal is imitating

A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. Asking which one is in force tells the program which features it can use right now, because the answer to "what kind of terminal are you" names only the newest generation the terminal is capable of.

**What you should see:** The terminal was switched to VT300 behaviour with 7-bit replies, then asked which level is in force. The line "Terminal answered:" must start with "DECRQSS "\\"p" answered "63;1\\"p"", like the correct answer above it: 63 is Level 3 and 1 means 7-bit replies (a "(flag …)" number after it is not part of this check). A different first number means the terminal reports another level; "answered nothing" or "(no answer)" means it did not report it.

![Asking which terminal generation the terminal is imitating on Contour in an isolated X11 window (test demo)](../media/5b/5b804340cf8eece68f2a4efd9abe79ca2f1bdc3626ff05e6571e06a704ff30c8.png)

**What went wrong**

- Test *level-three-seven-bit*: Contour answered the identity checks after DECSCL 63 but sent no level report. This build enables DECRQSS from level 4. The selected level remains unknown.
- Test *demo*: Contour answered the identity checks after DECSCL 63 but sent no level report. This build enables DECRQSS from level 4. The selected level remains unknown.

One behaviour on this card relies on this one and was not scored: [Choosing to work as a VT420](#dec-vt420-level-decscl-sixty-four-selects-level-four).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-conformance-level/README.md)

<sub>`dec-vt320/reports/decrqss-reports-conformance-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit` 🚫, `dec-vt320/reports/decrqss-reports-conformance-level#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T072632Z-1f8c`, primary cold run of a paired acquisition, recorded 2026-12-23T07:26:32Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 714bcf9334e21bd73bdbd1f053ac55516fa3e52dfc81f3429a509b4d2d3bf104.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit`: Contour answered the identity checks after DECSCL 63 but sent no level report. This build enables DECRQSS from level 4. The selected level remains unknown.
- Note from test `dec-vt320/reports/decrqss-reports-conformance-level#demo`: Contour answered the identity checks after DECSCL 63 but sent no level report. This build enables DECRQSS from level 4. The selected level remains unknown.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-deccir-reports-origin-and-wrap-flags"></a>

## ✅ Asking for the saved-cursor details: origin mode and the waiting wrap

The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. A program that saves and restores the cursor through this report loses those details if the flags are wrong.

**What you should see:** X was written in the last column of row 5 and the terminal was asked for the report at once: the first "Terminal answered:" line must match "DECCIR reports pending-wrap T" (T means yes). Then origin mode was switched on and the report requested again: the second line must match "DECCIR reports origin T". NIL instead of T means the flag is missing from the report; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: origin mode and the waiting wrap on Contour in an isolated X11 window (test demo)](../media/5e/5e1b871b21dce40a51bd32c7cba0f7f23a82630aa0eaa9a02fb8a8239a201189.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-origin-and-wrap-flags/README.md)

<sub>`dec-vt320/reports/deccir-reports-origin-and-wrap-flags` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#demo` ✅, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#origin` ✅, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss2` ✅, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss3` ✅, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-wrap` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T212555Z-6010`, primary cold run of a paired acquisition, recorded 2026-12-22T21:25:55Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9ccbff2e8f67a4c036ea17ed366fc86c9e680dad`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#demo`: The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#origin`: The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss2`: The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss3`: The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-wrap`: The terminal reported origin mode and the scrolling margins directly in this window. The separate test of limiting a cursor jump to the region failed.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-level-decscl-sixty-four-selects-level-four"></a>

## ⏸️ Choosing to work as a VT420

A VT420 can imitate older DEC terminals. A program chooses the level it wants; asking for level 4 turns on everything a VT420 can do. The terminal can then be asked which level it is working at, and must name level 4.

**What you should see:** The terminal was told to work at level 4, as a VT420, sending 7-bit replies, and was then asked which level it is working at. The line "Terminal answered:" must match the line "Correct answer:" above it, apart from a flag the terminal may add at the end: the important part is 64;1, meaning level 4 (the VT420 level) with 7-bit replies. A different first number means another level; "answered nothing" or "(no answer)" means the terminal does not report its level.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Asking which terminal generation the terminal is imitating”](#dec-vt320-reports-decrqss-reports-conformance-level), which came out unobservable on this terminal when this check ran (its newest result is unsupported), so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt420/level/decscl-sixty-four-selects-level-four/README.md)

<sub>`dec-vt420/level/decscl-sixty-four-selects-level-four` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/level/decscl-sixty-four-selects-level-four#demo` ⏸️, `dec-vt420/level/decscl-sixty-four-selects-level-four#level-four` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T212555Z-6010`, primary cold run of a paired acquisition, recorded 2026-12-22T21:25:55Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `9ccbff2e8f67a4c036ea17ed366fc86c9e680dad`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 2e9dd1e6057de5534135c5cfac57e7c202f18d07fbed4c4d46d406ab4ae1f358.

</details>

<a id="dec-vt420-margins-decslrm-sets-left-and-right-margins"></a>

## ❌ Setting the left and right margins

Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. Split-screen programs use this to keep a side panel still while the text in the rest of the screen moves.

**What you should see:** Row 8 shows a row of dots between two square brackets, at columns 9 and 21. With margins set to columns 10 and 20 and origin mode on, L was sent to the first column of the margin area and R to column 99; R must stop at the right margin. So L and R sit just inside the brackets, covering the first and the last dot. If the margins were not set, L lands at the left edge of the screen and R at the far right edge, and both dots stay visible.

![Setting the left and right margins on Contour in an isolated X11 window (test demo)](../media/5d/5d2b3f6bd2c58a5054d5430a3aa78d220eb20d4f2b8a849b9c1c15596a66c2c7.png)

Screen measurements for test clamped-by-right-margin <img src="../media/7e/7e879adf4fe6424b4eebd9fa5fb1da86ec50274fb85c4160b7482f4b6598ed9f.png" alt="cursor on a space" width="240"> <img src="../media/44/44f7e0b359d9245b3f12398c4c168b1068d79fee1d5f0e8bffca2f6adbfda401.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/52/52d12994d9ae41f6084c5d1af7897a5322204183013919e48a051f7f9f93cad2.png" alt="before reading the screen" width="240"> <img src="../media/52/52d12994d9ae41f6084c5d1af7897a5322204183013919e48a051f7f9f93cad2.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/e1/e1db848570df0fa20e444e4787a4a11ef50f2cfafee7a662ff074c987cd7d066.png" alt="cursor on a space" width="240"> <img src="../media/b6/b638f20a365fa11b5741fb3b218e93c627e72b6250328d5c9586b7f1837c93b4.png" alt="cursor on A" width="240"> <img src="../media/95/9599d95e8366b044a03b858d90992cdb21a87ee7ed3854ccdd368a25d9399597.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/ae/ae38828639dd0e6172b1ae68367e71109f633b6015857628dde72e74ae688d84.png" alt="before reading the screen" width="240"> <img src="../media/ae/ae38828639dd0e6172b1ae68367e71109f633b6015857628dde72e74ae688d84.png" alt="after reading the screen" width="240">

1 required case still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *clamped-by-right-margin*: expected the cursor at row 1, column 20; the cursor was at row 1, column 80
- Test *demo*: expected the cursor at row 8, column 20; the cursor was at row 8, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decslrm-sets-left-and-right-margins/README.md)

<sub>`dec-vt420/margins/decslrm-sets-left-and-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decslrm-sets-left-and-right-margins#clamped-by-right-margin` ❌, `dec-vt420/margins/decslrm-sets-left-and-right-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T154707Z-7008`, primary cold run of a paired acquisition, recorded 2026-12-22T15:47:07Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e48ca4b167c7040fc05d0cb919f53b1f9be5ffa4cd539946e63490bde7b7a87d.
- Note from test `dec-vt420/margins/decslrm-sets-left-and-right-margins#clamped-by-right-margin`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Note from test `dec-vt420/margins/decslrm-sets-left-and-right-margins#demo`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-cup-honours-left-right-margins"></a>

## ❌ With origin mode, rows and columns count from the margins

In origin mode a program gives positions relative to the top-left corner of its margin area instead of the whole screen, and the cursor cannot leave that area. With side margins, column 1 is the left margin, so a program can draw inside a panel without knowing where the panel sits on the screen.

**What you should see:** A frame of + - and | characters stands in the middle of the screen with the letter A in its top-left inside corner and Z in its bottom-right inside corner. Origin mode was on with the margins just inside the frame; A was sent to row 1, column 1 and Z to row 99, column 99. If positions counted from the screen instead, A lands in the top-left corner of the screen over the title, and Z in the bottom-right corner of the screen.

![With origin mode, rows and columns count from the margins on Contour in an isolated X11 window (test demo)](../media/31/31e15efc97f08ac18478492755bfa2e1307255a064f27bbffc990ebba11edcbf.png)

Screen measurements for test clamped-at-right-margin <img src="../media/40/4084992a12b2eca70ad6d93f3c5bab71d170e8c5352f9995a79b681b5d71b5e5.png" alt="cursor on a space" width="240"> <img src="../media/5a/5aece6e947520d0cf0d089a2ab27b10169136a1938cad96e06c99a4f378909a5.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/52/52d12994d9ae41f6084c5d1af7897a5322204183013919e48a051f7f9f93cad2.png" alt="before reading the screen" width="240"> <img src="../media/52/52d12994d9ae41f6084c5d1af7897a5322204183013919e48a051f7f9f93cad2.png" alt="after reading the screen" width="240">

Screen measurements for test counts-from-margins <img src="../media/8e/8ea0f2712882bf0955cc4db4c9da2ba6166241094d8ddaf306f0e8a5208e5926.png" alt="cursor on a space" width="240"> <img src="../media/28/28abdd83f75a54d2bde0282404e5c7500bcca5a4efadaea7b32037b094dfb10a.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/24/24ab9a1ce419ccefd372df00e2b50ac745bbffc1bb1d0b6818fdf7df2f18d8d7.png" alt="before reading the screen" width="240"> <img src="../media/24/24ab9a1ce419ccefd372df00e2b50ac745bbffc1bb1d0b6818fdf7df2f18d8d7.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/b4/b41c0b63f2cb63a4a0b092783f19fe8aea4353653af5bba66ac601cfa0a719f7.png" alt="cursor on a space" width="240"> <img src="../media/17/177d21de557eee41f2f5fbefcddf2cd65253135bcf45c471665099e32f6e0324.png" alt="cursor on A" width="240"> <img src="../media/47/478ec38088e92b9b00e0bd96ecdd01f9f1c4d09fee200a061dd4d46be9b0fbee.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/9d/9dd0b960316938cbe94e6278649ff2eca108075c11ae179d80b454157f112bca.png" alt="before reading the screen" width="240"> <img src="../media/9d/9dd0b960316938cbe94e6278649ff2eca108075c11ae179d80b454157f112bca.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *clamped-at-right-margin*: expected the cursor at row 1, column 20; the cursor was at row 1, column 80
- Test *demo*: expected the cursor at row 11, column 50; the cursor was at row 24, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/cup-honours-left-right-margins/README.md)

<sub>`dec-vt420/margins/cup-honours-left-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/cup-honours-left-right-margins#clamped-at-right-margin` ❌, `dec-vt420/margins/cup-honours-left-right-margins#counts-from-margins` ✅, `dec-vt420/margins/cup-honours-left-right-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T154707Z-7008`, primary cold run of a paired acquisition, recorded 2026-12-22T15:47:07Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment e48ca4b167c7040fc05d0cb919f53b1f9be5ffa4cd539946e63490bde7b7a87d.
- Note from test `dec-vt420/margins/cup-honours-left-right-margins#clamped-at-right-margin`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Note from test `dec-vt420/margins/cup-honours-left-right-margins#counts-from-margins`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt420/margins/cup-honours-left-right-margins#demo`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-colour-decac-assigns-normal-text-colours"></a>

## ❔ Changing the colours of ordinary text (VT525)

The colour VT525 lets a program choose which two colours ordinary text uses, the letters and the background behind them, out of its sixteen colours. Text written afterwards without any colour of its own comes out in that pair, and a program can ask the terminal which pair is in force.

**What you should see:** Normal text was set to colour 3 (yellow) on colour 4 (blue) and the terminal was then asked for that setting. The line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "1;3;4,|" (a "flag" number after it does not matter), and the last line, written after the change, is yellow on blue. A terminal without the VT525 colour functions shows "answered nothing" and leaves the last line in its usual colours.

![Changing the colours of ordinary text (VT525) on Contour in an isolated X11 window (test demo)](../media/2e/2e9aa41494ec732bf1fdfbea442b0a874cb57ef7bc52477166ef41d156b8dbf9.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *normal-text*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/colour/decac-assigns-normal-text-colours/README.md)

<sub>`dec-vt520/colour/decac-assigns-normal-text-colours` · status draft · tests `dec-vt520/colour/decac-assigns-normal-text-colours#normal-text` ❔, `dec-vt520/colour/decac-assigns-normal-text-colours#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110214Z-1fc8`, single session with resets between cases, recorded 2026-12-19T11:02:14Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Note from test `dec-vt520/colour/decac-assigns-normal-text-colours#normal-text`: DECRQSS not answered
- Note from test `dec-vt520/colour/decac-assigns-normal-text-colours#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-colour-decatc-assigns-attribute-colours"></a>

## ❔ Colours for bold, underlined or reverse text (VT525)

Older terminals showed bold, underlined, blinking or reverse text in one colour. The colour VT525 can instead show each combination of these styles in its own pair of colours, chosen by the program, and can be asked which pair it uses for each one.

**What you should see:** The terminal was told to show reverse text as colour 1 (red) on colour 6 (cyan) in its alternate colour mode and then asked for that setting. The line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "2;1;6,}" (a "flag" number after it does not matter). Nothing else on the screen changes, because the terminal is not in alternate colour mode. A terminal without the VT525 colour functions shows "answered nothing".

![Colours for bold, underlined or reverse text (VT525) on Contour in an isolated X11 window (test demo)](../media/c1/c1f2218c3675f7a22abf32d4d05fe9f13fe31f035eced18a1a7508720d1edbb9.png)

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *reverse*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/colour/decatc-assigns-attribute-colours/README.md)

<sub>`dec-vt520/colour/decatc-assigns-attribute-colours` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/colour/decatc-assigns-attribute-colours#reverse` ❔, `dec-vt520/colour/decatc-assigns-attribute-colours#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110214Z-1fc8`, single session with resets between cases, recorded 2026-12-19T11:02:14Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Note from test `dec-vt520/colour/decatc-assigns-attribute-colours#reverse`: DECRQSS not answered
- Note from test `dec-vt520/colour/decatc-assigns-attribute-colours#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-cursor-decscusr-zero-selects-blinking-block"></a>

## ❌ Asking for the standard cursor shape

A program can choose how the cursor looks: a block or an underline, blinking or steady. Asking for style 0, or leaving the number out, must give the standard look of these terminals, a blinking block, so a program that changed the cursor can put it back the way it was when it exits.

**What you should see:** The cursor style was first set to a steady underline and then reset with the number 0. The terminal was asked which style is now in force: the line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "1 q", where 1 means a blinking block (a "flag" number after it does not matter). The cursor sits as a block on the gap between the brackets at the end of the last text line; it flashes on and off in the animation. A terminal that treats 0 as something else answers another number, such as "2 q" for a steady block, and one that ignores the change still shows "4 q" and an underline cursor.

![Asking for the standard cursor shape on Contour in an isolated X11 window (test demo)](../media/0d/0d4d6e84305d1cec3a9c718265e95c468a4165e899e58498e1d2ce6d53ffd931.gif)

*No change seen during 4.0 seconds (target region).*

**What went wrong**

- Test *zero*: expected the terminal to report its `SP q` setting as `ESC [ 1 SP q`; it reported `ESC [ 2 SP q`
- Test *no-parameter*: expected the terminal to report its `SP q` setting as `ESC [ 1 SP q`; it reported `ESC [ 2 SP q`
- Test *demo*: expected the terminal to report its `SP q` setting as `ESC [ 1 SP q`; it reported `ESC [ 2 SP q`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/cursor/decscusr-zero-selects-blinking-block/README.md)

<sub>`dec-vt520/cursor/decscusr-zero-selects-blinking-block` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/cursor/decscusr-zero-selects-blinking-block#zero` ❌, `dec-vt520/cursor/decscusr-zero-selects-blinking-block#no-parameter` ❌, `dec-vt520/cursor/decscusr-zero-selects-blinking-block#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110214Z-1fc8`, single session with resets between cases, recorded 2026-12-19T11:02:14Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Exact check for test `dec-vt520/cursor/decscusr-zero-selects-blinking-block#zero`: expected `(:STATUS " q" :PARAMS (1))`; observed `(:STATUS " q" "2 q" (:VALIDITY 1))`
- Exact check for test `dec-vt520/cursor/decscusr-zero-selects-blinking-block#no-parameter`: expected `(:STATUS " q" :PARAMS (1))`; observed `(:STATUS " q" "2 q" (:VALIDITY 1))`
- Exact check for test `dec-vt520/cursor/decscusr-zero-selects-blinking-block#demo`: expected `(:STATUS " q" :PARAMS (1))`; observed `(:STATUS " q" "2 q" (:VALIDITY 1))`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-cursor-decscusr-selects-block-styles"></a>

## ✅ (animation not verified) Choosing a block cursor, blinking or steady

A program can ask for the cursor to be a solid block that either blinks or stays lit. Editors use this to show which mode they are in, for example a block while moving around and something thinner while typing, and they rely on the terminal to keep the style they chose.

**What you should see:** The cursor is a block flashing on and off in the gap between the brackets on row 9. The terminal was switched from an underline to a blinking block, and "Terminal answered:" should report "1 q", matching "Correct answer:". A steady block or an underline is not the requested blinking block.

![Choosing a block cursor, blinking or steady on Contour in an isolated X11 window (test demo)](../media/22/22261b58a272e68be3e8ef889648119d55a93c31400b38f7bdda997907ecc73a.gif)

*Change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt520/cursor/decscusr-selects-block-styles/README.md)

<sub>`dec-vt520/cursor/decscusr-selects-block-styles` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/cursor/decscusr-selects-block-styles#blinking-block` ✅, `dec-vt520/cursor/decscusr-selects-block-styles#steady-block` ✅, `dec-vt520/cursor/decscusr-selects-block-styles#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110214Z-1fc8`, single session with resets between cases, recorded 2026-12-19T11:02:14Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-cursor-decscusr-selects-underline-styles"></a>

## ✅ (animation not verified) Choosing an underline cursor, blinking or steady

Instead of a solid block, a program can ask for the cursor to be a thin line under the character position, blinking or steady. Editors commonly switch to it while text is being typed, so a terminal that ignores the request leaves the user unsure which mode they are in.

**What you should see:** The cursor is a thin underline flashing on and off in the gap between the brackets on row 10. The terminal was switched from a block to a blinking underline, and "Terminal answered:" should report "3 q", matching "Correct answer:". A steady line or a block is not the requested blinking underline.

![Choosing an underline cursor, blinking or steady on Contour in an isolated X11 window (test demo)](../media/b3/b3776c12028be24785f9119c2ee9621cb0e01f2b5e58efa906ad7fc56b107f15.gif)

*Change seen during 4.0 seconds (target region).*

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt520/cursor/decscusr-selects-underline-styles/README.md)

<sub>`dec-vt520/cursor/decscusr-selects-underline-styles` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/cursor/decscusr-selects-underline-styles#blinking-underline` ✅, `dec-vt520/cursor/decscusr-selects-underline-styles#steady-underline` ✅, `dec-vt520/cursor/decscusr-selects-underline-styles#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110214Z-1fc8`, single session with resets between cases, recorded 2026-12-19T11:02:14Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-level-decscl-sixty-five-selects-level-five"></a>

## ✅ Switching the terminal into its VT520 (level 5) mode

DEC terminals can be told to behave like an older, simpler model, which DEC calls a conformance level; the VT520 adds level 5, its own full feature set. A program that switches the level, or wants to know which one is in force, needs the terminal to accept level 5 and to say so when asked.

**What you should see:** The terminal was switched to level 5 with 7-bit replies and then asked which level is in force. The line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "65;1\\"p": 65 means level 5 and 1 means 7-bit replies (the backslash only marks the quote mark that belongs to the answer, and a "flag" number after it does not matter). A terminal without level 5 answers a lower number such as 64, or nothing.

![Switching the terminal into its VT520 (level 5) mode on Contour in an isolated X11 window (test demo)](../media/97/970dbcae2ede60f5d133ac7b06bf61b5c5794cc1f2c2d48e9f5c24b068acdc99.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt520/level/decscl-sixty-five-selects-level-five/README.md)

<sub>`dec-vt520/level/decscl-sixty-five-selects-level-five` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/level/decscl-sixty-five-selects-level-five#demo` ✅, `dec-vt520/level/decscl-sixty-five-selects-level-five#report` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T072632Z-1f8c`, primary cold run of a paired acquisition, recorded 2026-12-23T07:26:32Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 714bcf9334e21bd73bdbd1f053ac55516fa3e52dfc81f3429a509b4d2d3bf104.
- Note from test `dec-vt520/level/decscl-sixty-five-selects-level-five#demo`: reprobed after DECSCL: level 5; This window reported levels 5, 4 and 5 in sequence before the test. The level 3 report remains unavailable.
- Note from test `dec-vt520/level/decscl-sixty-five-selects-level-five#report`: reprobed after DECSCL: level 5; This window reported levels 5, 4 and 5 in sequence before the test. The level 3 report remains unavailable.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-modes-decncsm-keeps-screen-on-column-change"></a>

## ❌ Keeping the screen when switching between 80 and 132 columns

DEC terminals can switch between 80 and 132 characters per line, and normally wipe the screen when they do. A program can ask the terminal to keep what is on the screen during the switch, so that widening or narrowing the display does not lose the text the user was looking at.

**What you should see:** The whole top part of the screen, from the title down to the row of digit groups, was drawn before the terminal was switched to 132 columns and back to 80, and is still there. While the terminal was 132 columns wide the cursor was sent to the far right of row 1; the line "Terminal answered:" shows where it went and must match the "Correct answer: row 1, column 132" line above it, which proves the switch really happened. A terminal that wipes the screen on the switch shows only the answer line and the last sentence, drawn afterwards, on an otherwise empty screen.

![Keeping the screen when switching between 80 and 132 columns on Contour in an isolated X11 window (test demo)](../media/bd/bd1dd62afb9d60ba65e8b1ddac644e7f7131544b79166a2f9845a212c530e6d6.png)

**What went wrong**

- Test *keeps-text*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 1, column 132; it reported row 1, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/modes/decncsm-keeps-screen-on-column-change/README.md)

<sub>`dec-vt520/modes/decncsm-keeps-screen-on-column-change` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/modes/decncsm-keeps-screen-on-column-change#keeps-text` ❌, `dec-vt520/modes/decncsm-keeps-screen-on-column-change#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T195615Z-48c5`, single cold capture, recorded 2026-12-19T19:56:15Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment f064f5ec66057c9cff6cfbb7d8eee164c4e96a67868cc8f5a19686db49150811.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-rendering-decscusr-selects-visible-shape"></a>

## ✅ A block cursor and an underline cursor

Two pictures show the same cursor position between brackets. The first requests a steady block; the second requests a steady underline.

**What you should see:** In block, the blank between brackets on row 8 contains a filled cursor block. In underline, the same blank has only a thin underline. The bracket text does not change. Neither picture tests blinking.

![A block cursor and an underline cursor on Contour in an isolated X11 window (test demo)](../media/57/57a0d3387ecbc3075e50595fdf9a3c6dec9e6055aa98172aa27cbab64b2415d2.png)

![A block cursor and an underline cursor on Contour in an isolated X11 window (test demo)](../media/29/29193910c1739d5162d40fe5223ff8486c191115c7f75de8182974feaff11982.png)

![A block cursor and an underline cursor on Contour in an isolated X11 window (test scored)](../media/57/57a0d3387ecbc3075e50595fdf9a3c6dec9e6055aa98172aa27cbab64b2415d2.png)

![A block cursor and an underline cursor on Contour in an isolated X11 window (test scored)](../media/29/29193910c1739d5162d40fe5223ff8486c191115c7f75de8182974feaff11982.png)

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. The filled block between the brackets changed to a thin underline at the bottom of the same cell. All other pixels stayed the same.

[Compare with the original](../../library/dec-vt520/rendering/decscusr-selects-visible-shape/README.md)

<sub>`dec-vt520/rendering/decscusr-selects-visible-shape` · status draft · tests `dec-vt520/rendering/decscusr-selects-visible-shape#demo` ✅, `dec-vt520/rendering/decscusr-selects-visible-shape#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T093602Z-6af4`, primary cold run of a paired acquisition, recorded 2026-12-23T09:36:02Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment 714bcf9334e21bd73bdbd1f053ac55516fa3e52dfc81f3429a509b4d2d3bf104.
- Note from test `dec-vt520/rendering/decscusr-selects-visible-shape#demo`: The filled block between the brackets changed to a thin underline at the bottom of the same cell. All other pixels stayed the same.
- Note from test `dec-vt520/rendering/decscusr-selects-visible-shape#scored`: The filled block between the brackets changed to a thin underline at the bottom of the same cell. All other pixels stayed the same.
- Picture check for snapshot block: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot block: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot underline: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot underline: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot block: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot block: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot underline: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot underline: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-reports-dectid-selects-primary-da-answer"></a>

## ❌ Choosing which terminal model to identify as

A VT520 can be told to identify itself as an older DEC model, so that old programs which only recognise, say, a VT102 accept it. The choice only changes the answer to "what kind of device are you?"; the terminal keeps all its own features.

**What you should see:** The terminal was told to identify as a VT102 and then asked what kind of device it is. The line "Terminal answered:" must show ESC \[ ? 6 c, matching the "Correct answer:" line above it. A terminal that ignores the request keeps giving its own answer, for example ESC \[ ? 6 5 ; … c.

![Choosing which terminal model to identify as on Contour in an isolated X11 window (test demo)](../media/90/90ad9d3d7069b2d805cd16350e59adee4dd2974972a159de5f0394690da9c7ef.png)

**What went wrong**

- Test *vt102-id*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 6 5 ; 1 ; 3 ; 4 ; 7 ; 9 ; 1 8 ; 2 1 ; 2 2 ; 2 9 ; 5 2 ; 3 1 4 c`
- Test *vt220-id*: expected an answer like `ESC [ ? 6 2 ; … c`; it answered `ESC [ ? 6 5 ; 1 ; 3 ; 4 ; 7 ; 9 ; 1 8 ; 2 1 ; 2 2 ; 2 9 ; 5 2 ; 3 1 4 c`
- Test *demo*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 6 5 ; 1 ; 3 ; 4 ; 7 ; 9 ; 1 8 ; 2 1 ; 2 2 ; 2 9 ; 5 2 ; 3 1 4 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/reports/dectid-selects-primary-da-answer/README.md)

<sub>`dec-vt520/reports/dectid-selects-primary-da-answer` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/reports/dectid-selects-primary-da-answer#vt102-id` ❌, `dec-vt520/reports/dectid-selects-primary-da-answer#vt220-id` ❌, `dec-vt520/reports/dectid-selects-primary-da-answer#vt520-id` ✅, `dec-vt520/reports/dectid-selects-primary-da-answer#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110214Z-1fc8`, single session with resets between cases, recorded 2026-12-19T11:02:14Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-reports-da2-identifies-vt520"></a>

## ✅ Telling programs it is a VT520 when asked for model details

Besides the basic identification, a program can ask DEC terminals for a second, more detailed one: the exact model, its firmware version and the keyboard attached. The VT520 has its own model number in that answer, so programs can tell it from a VT420 or VT510.

**What you should see:** The terminal was asked for its model, firmware version and keyboard. The line "Terminal answered:" must start ESC \[ &gt; 6 4 (or 6 5 for the colour VT525), followed by the firmware version, then 0 or 1 for the keyboard and a final c, as the "Correct answer:" line above it describes. Another model number, such as 4 1 for a VT420 or 6 1 for a VT510, or no answer, means the terminal is not identifying as a VT520.

![Telling programs it is a VT520 when asked for model details on Contour in an isolated X11 window (test demo)](../media/a4/a452c260bf40b7b15cbde5d3ef20114aa023ca78a125e7ae19d40ee525e94fdb.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt520/reports/da2-identifies-vt520/README.md)

<sub>`dec-vt520/reports/da2-identifies-vt520` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/reports/da2-identifies-vt520#da2` ✅, `dec-vt520/reports/da2-identifies-vt520#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110214Z-1fc8`, single session with resets between cases, recorded 2026-12-19T11:02:14Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-tabs-decst8c-sets-stops-every-eight-columns"></a>

## ❌ Resetting tab stops to every 8 columns in one step

Tab stops are the columns the cursor jumps to when a tab character arrives. Programs that moved them can put back the usual layout, a stop every 8 columns, with one request instead of clearing them and setting each stop again, and anything that relies on tabs lining up depends on the old stops being gone afterwards.

**What you should see:** Row 6 shows the letters A to I in columns 9, 17, 25 and so on up to 73, each covering one of the dots drawn there first; each letter was written after a tab. The ^ marks on row 7 sit under columns 5 and 30, where stops had been set before the reset: nothing is written above them. A terminal that ignores the reset leaves dots uncovered and puts letters above the ^ marks or bunched elsewhere on the row.

![Resetting tab stops to every 8 columns in one step on Contour in an isolated X11 window (test demo)](../media/2f/2fa15f0ef7bd9fa791892fd1b0650a1a26cc893110f6d5f75c7af83e477c2230.png)

**What went wrong**

- Test *tab-walk*: expected the terminal to report the cursor at row 1, column 9; it reported row 1, column 5
- Test *stop-report*: expected the result this test checks for; it gave a different result
- Test *demo*: expected the terminal to report the cursor at row 6, column 74; it reported row 8, column 6

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/tabs/decst8c-sets-stops-every-eight-columns/README.md)

<sub>`dec-vt520/tabs/decst8c-sets-stops-every-eight-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#tab-walk` ❌, `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#stop-report` ❌, `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T110214Z-1fc8`, single session with resets between cases, recorded 2026-12-19T11:02:14Z.
- Terminal `contour 0.8.0.9335` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: CONTOUR; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 1 1 800 456; environment d2f7568341ede6131c3b19b8041085f5ff4c989871a7ea96c1538fd94b2a3cbf.
- Note from test `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#stop-report`: Readback: cursor-state and tab-stop report (DECRQPSR)
- Exact check for test `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#stop-report`: expected `(:TAB-STOPS (9 17 25 33 41 49 57 65 73))`; observed `(:TAB-STOPS (5))`
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **measured set** counts every behaviour whose rule can be scored: verified rules, rules still being verified, rules awaiting re-verification and drafts. A measurement records what the terminal did, not how recently the rule was checked. Results for a rule that is disputed or unsettled are shown but never scored. The **verified-only set** counts only the behaviours whose rule is verified today.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 5; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Measured set

Statuses counted: verified, verified-provisional, awaiting-reverification, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt520 | 59.3% (16/27) | 90% (27/30) | 30 | 16 | 10 | 0 | 1 | 3 | 0 | 0 |
| dec-vt520 (own) | 63.6% (7/11) | 84.6% (11/13) | 13 | 7 | 4 | 0 | 0 | 2 | 0 | 0 |
| dec-vt420 (own) | — (0/2, n<10) | 66.7% (2/3) | 3 | 0 | 2 | 0 | 0 | 1 | 0 | 0 |
| dec-vt320 (own) | — (1/2, n<10) | 100% (2/2) | 2 | 1 | 0 | 0 | 1 | 0 | 0 | 0 |
| dec-vt220 (own) | — (4/6, n<10) | 100% (6/6) | 6 | 4 | 2 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (2/4, n<10) | 100% (4/4) | 4 | 2 | 2 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (5/7, n<10) | 100% (7/7) | 7 | 5 | 2 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — (4/6, n<10) | 100% (6/6) | 6 | 4 | 2 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 | — (2/3, n<10) | 100% (3/3) | 3 | 2 | 0 | 0 | 1 | 0 | 0 | 0 |
| L4 dec-vt420 | — (3/9, n<10) | 90% (9/10) | 10 | 3 | 6 | 0 | 0 | 1 | 0 | 0 |
| L5 dec-vt520 | — (2/2, n<10) | 50% (2/4) | 4 | 2 | 0 | 0 | 0 | 2 | 0 | 0 |
| cumulative L1–L5 | 59.3% (16/27) | 90% (27/30) | 30 | 16 | 10 | 0 | 1 | 3 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt520 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt520 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L5 dec-vt520 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L5 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T093602Z-6af4`: primary cold run of a paired acquisition · no level limit · 1 behaviour
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-23T072632Z-1f8c`: primary cold run of a paired acquisition · no level limit · 6 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-22T212555Z-6010`: primary cold run of a paired acquisition · no level limit · 11 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-22T154707Z-7008`: primary cold run of a paired acquisition · no level limit · 2 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-19T195615Z-48c5`: single cold capture · no level limit · 1 behaviour
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.
- Run `2026-12-19T110214Z-1fc8`: single session with resets between cases · no level limit · 10 behaviours
- device attributes (DA1): `?65;1;3;4;7;9;18;21;22;29;52;314c`
- secondary device attributes (DA2): `>65;800;0c`
- version (XTVERSION): `contour 0.8.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 5
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:answered`
- xterm policy (OSC 60/61): `(:allowed ("1200;DejaVu Sans Mono;auto;auto;auto;emoji"))`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
