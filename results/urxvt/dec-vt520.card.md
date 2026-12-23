# How rxvt-unicode in an isolated X11 window did against DEC VT520 / VT525 (DEC Level 5)

rxvt-unicode running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 30 behaviours: 8 pass, 9 fail, 3 unsupported, 6 unobservable, 4 not-applicable. Of the unobservable ones: 3 blocked by another check, 3 not checked yet.

<sub>Verification of the rules themselves: 2 verified; 24 awaiting re-verification; 4 draft.</sub>

<sub>ttest scorecard · terminal `urxvt` 9.31 · standard `dec-vt520`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 30 of the 241 behaviours in [DEC VT520 / VT525 (DEC Level 5)](../../library/README.md#dec-vt520) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 211 have not been run on rxvt-unicode in an isolated X11 window for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Jumping the cursor to a row and column](#ecma-48-cursor-cup) | A program can tell the terminal to move the cursor straight to a given row and column, counted from 1 at the top-left corner. |
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ❌ fail | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ❌ fail | [Identifying as a VT520](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT520 answers with 65, the code for a level 5 DEC terminal, followed by a list of numbers naming its optional features, such as 132 columns or a printer port. |
| ✅ pass | [Writing in the last column waits before wrapping](#dec-vt100-wrap-decawm-pending-wrap) | With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. |
| ❌ fail | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ⏸️ blocked by another check | [Still identifying as a VT520 after switching to an older mode](#dec-vt320-level-da1-keeps-level-three-after-decscl), [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level), [Switching the terminal into its VT520 (level 5) mode](#dec-vt520-level-decscl-sixty-five-selects-level-five) | Not scored: they rely on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal. |
| ✅ pass | [Asking the terminal for its model number and version](#dec-vt220-reports-da2-reply-shape) | Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. |
| ❌ fail | [A soft reset does not move the cursor](#dec-vt220-reset-decstr-keeps-cursor-position) | A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. |
| ✅ pass | [A soft reset undoes a scrolling region and relative addressing](#dec-vt220-reset-decstr-resets-origin-mode-and-margins) | Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. |
| 🚫 unsupported | [Asking for the saved-cursor details: origin mode and the waiting wrap](#dec-vt320-reports-deccir-reports-origin-and-wrap-flags) | The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. |
| ❌ fail | [Setting the left and right margins](#dec-vt420-margins-decslrm-sets-left-and-right-margins) | Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. |
| ❌ fail | [With origin mode, rows and columns count from the margins](#dec-vt420-margins-cup-honours-left-right-margins) | In origin mode a program gives positions relative to the top-left corner of its margin area instead of the whole screen, and the cursor cannot leave that area. |
| ➖ not-applicable | [Turning to the next page of the terminal's memory](#dec-vt420-pages-np-moves-to-home-of-next-page) | A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. |
| ➖ not-applicable | [Turning back to the previous page of the terminal's memory](#dec-vt420-pages-pp-moves-to-home-of-preceding-page) | A VT420 keeps several pages of text in its memory. |
| 🚫 unsupported | [Asking where the cursor is, including the page](#dec-vt420-reports-decxcpr-reports-page) | Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory. |
| ➖ not-applicable | [Changing the colours of ordinary text (VT525)](#dec-vt520-colour-decac-assigns-normal-text-colours) | The colour VT525 lets a program choose which two colours ordinary text uses, the letters and the background behind them, out of its sixteen colours. |
| ➖ not-applicable | [Colours for bold, underlined or reverse text (VT525)](#dec-vt520-colour-decatc-assigns-attribute-colours) | Older terminals showed bold, underlined, blinking or reverse text in one colour. |
| ❔ not checked yet | [Asking for the standard cursor shape](#dec-vt520-cursor-decscusr-zero-selects-blinking-block) | A program can choose how the cursor looks: a block or an underline, blinking or steady.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ❔ not checked yet | [Choosing a block cursor, blinking or steady](#dec-vt520-cursor-decscusr-selects-block-styles) | A program can ask for the cursor to be a solid block that either blinks or stays lit.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ❔ not checked yet | [Choosing an underline cursor, blinking or steady](#dec-vt520-cursor-decscusr-selects-underline-styles) | Instead of a solid block, a program can ask for the cursor to be a thin line under the character position, blinking or steady.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| 🚫 unsupported | [Keeping the screen when switching between 80 and 132 columns](#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC terminals can switch between 80 and 132 characters per line, and normally wipe the screen when they do. |
| ✅ pass | [A block cursor and an underline cursor](#dec-vt520-rendering-decscusr-selects-visible-shape) | Two pictures show the same cursor position between brackets. |
| ❌ fail | [Choosing which terminal model to identify as](#dec-vt520-reports-dectid-selects-primary-da-answer) | A VT520 can be told to identify itself as an older DEC model, so that old programs which only recognise, say, a VT102 accept it. |
| ❌ fail | [Telling programs it is a VT520 when asked for model details](#dec-vt520-reports-da2-identifies-vt520) | Besides the basic identification, a program can ask DEC terminals for a second, more detailed one: the exact model, its firmware version and the keyboard attached. |
| ❌ fail | [Resetting tab stops to every 8 columns in one step](#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns) | Tab stops are the columns the cursor jumps to when a tab character arrives. |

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

- Run `2026-12-22T160143Z-022f`, primary cold run of a paired acquisition, recorded 2026-12-22T16:01:43Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cec60caca804766e2a4e7fb78f93831244ae30f7f43e1014cd3d51a0fde36b2.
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

- Run `2026-12-23T051519Z-0e14`, primary cold run of a paired acquisition, recorded 2026-12-23T05:15:19Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5ea4f30442fe1ea2c2172f84eebca8b0bf1cb191b0e2c7c42c64945687376c2c.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-clamps-to-screen"></a>

## ✅ Jumping past the edge of the screen stops at the edge

If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. Programs rely on this to find the size of the screen: they jump to row 999, column 999 and ask where the cursor ended up.

**What you should see:** The title stays on the top row, the letter R sits in the top-right corner, B in the bottom-left corner and C in the bottom-right corner, with the cursor on C; a legend below the title says where each letter belongs. When a jump past the edge is ignored or wraps around, its letter appears somewhere else; when the screen scrolls, the title and the legend move up or disappear.

![Jumping past the edge of the screen stops at the edge on rxvt-unicode in an isolated X11 window (test demo)](../media/3e/3e087427515719fb6f148ab68eb88d01842ecb368a90ca0db10b00146415a561.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-clamps-to-screen/README.md)

<sub>`dec-vt100/cursor/cup-clamps-to-screen` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-clamps-to-screen#row-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#col-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#both-overflow` ✅, `dec-vt100/cursor/cup-clamps-to-screen#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T160143Z-022f`, primary cold run of a paired acquisition, recorded 2026-12-22T16:01:43Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cec60caca804766e2a4e7fb78f93831244ae30f7f43e1014cd3d51a0fde36b2.
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#row-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#both-overflow`: Readback: printed screen contents
- Note from test `dec-vt100/cursor/cup-clamps-to-screen#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on rxvt-unicode in an isolated X11 window (test demo)](../media/94/949667f84d6415ea8c9758a28641be9fa89345f40b34bf5c3a915d0cf2f51ed1.png)

Screen measurements for test relative-line <img src="../media/09/091c370ceac89095789e95b74de7f1ebbca7e5e60ed02066956322a5db030265.png" alt="cursor on a space" width="240"> <img src="../media/28/28ece60313c56c470f9e69adb17419a5e82409d46a44864d14236dc7564153dd.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="before reading the screen" width="240"> <img src="../media/f0/f049f7e98ab0054b593aed6f01acd23ab4791cdea1ec648fdcc22d95c1b72db5.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/44/44b451e390a0e7f2c583b82ae948324299e72acc0b5293b1aaf632c6d3112278.png" alt="cursor on a space" width="240"> <img src="../media/f0/f01f8d9e3252782c7a38d87faa12ce64ad0595598fb2e5ea263c891d321a065e.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="before reading the screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="after reading the screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="before reading the screen" width="240"> <img src="../media/80/80d6a75b6648cf4c40f88f39be8e8144d32a221dbb6caeeb88493d7b382bf882.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/74/74b2e9eca375f8819615ff509c2e95d45f6f76864cff62853b979a551c8ec999.png" alt="cursor on a space" width="240"> <img src="../media/26/2626ad8b1f85e543f18ec328a888ab81cc6c9a05511747c0fd9984d8439d3736.png" alt="cursor on A" width="240"> <img src="../media/4c/4c4e3e306d604ec6cc5d9914f867e52c022d62b7a252db3891dac5ea14cdb946.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="before reading the screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="after reading the screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="before reading the screen" width="240"> <img src="../media/31/31d4402ec7ac41988afe078b58bd68616205499ad61fde6a280876374e3f0385.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T160143Z-022f`, primary cold run of a paired acquisition, recorded 2026-12-22T16:01:43Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cec60caca804766e2a4e7fb78f93831244ae30f7f43e1014cd3d51a0fde36b2.
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#relative-line`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt100/cursor/cup-honours-origin-mode#demo`: Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ❌ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on rxvt-unicode in an isolated X11 window (test demo)](../media/c7/c784608245acf89d0394f7817134f1af11b0e1f511f3076fb4bf24796fc1cf74.png)

Screen measurements for test home-of-region <img src="../media/55/556bbf883a86f96a918844c18f2b25e4869ae60b3d5c024d51bf0d9a7ca38112.png" alt="cursor on a space" width="240"> <img src="../media/7d/7d6ed9b0d4832ba684bd1774c7fd9523f12532a552261d8f76cc4faaeb17aa6e.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/41/419627e319fca68cea65d0e8927763f6e6daf5982fdf9589c634cd94adadc6b9.png" alt="cursor on a space" width="240"> <img src="../media/c9/c96499ea8fb15829beffe8c04c4dcd55ad7c59e23e5d4305f226eadf0eac81f1.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/bf/bf8e312bb88bf8aad130de01954677cf197b7bddb5afa8253964357171d4fd72.png" alt="cursor on a space" width="240"> <img src="../media/64/64afe65398f86d3961078a35881c6e0da8ae0d80e330900ad1f6626e388a6500.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240">

Screen measurements for test demo <img src="../media/45/45ceb9f20404360edc4ce185677a83ef778747e517fb2c28223eaa4577469576.png" alt="cursor on a space" width="240"> <img src="../media/d5/d5507036aacf6dc48b0c011d8571c75f707fd1a1b6c8d00d2d0bc78dc9fecc17.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/61/61b4ed9dbf45d5257a57ac4159af33c3a7356931638d2c03decab6997097e876.png" alt="before reading the screen" width="240"> <img src="../media/61/61b4ed9dbf45d5257a57ac4159af33c3a7356931638d2c03decab6997097e876.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *home-of-region*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 1
- Test *after-relative-motion*: expected the terminal to report the cursor at row 3, column 4; it reported row 7, column 4
- Test *after-margin-clamp*: expected the terminal to report the cursor at row 1, column 1; it reported row 5, column 1
- Test *demo*: expected an answer like `ESC [ 3 ; 4 R`; it answered `ESC [ 7 ; 4 R`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ❌, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ❌, `dec-vt100/reports/cpr-honours-origin-mode#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T160143Z-022f`, primary cold run of a paired acquisition, recorded 2026-12-22T16:01:43Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cec60caca804766e2a4e7fb78f93831244ae30f7f43e1014cd3d51a0fde36b2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ❌ Identifying as a VT520

Asked what kind of device it is, a VT520 answers with 65, the code for a level 5 DEC terminal, followed by a list of numbers naming its optional features, such as 132 columns or a printer port. Programs read the first number to learn which generation of DEC functions they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" must start with ESC \[ ? 6 5, as the "Correct answer:" line above it does; the numbers after 65 list optional features and may differ from terminal to terminal, and a long answer continues on the next line. A VT100-style answer such as ESC \[ ? 1 ; 2 c, or 6 4 (a VT420 or VT510) in place of 6 5, means the terminal is not identifying as a VT520.

![Identifying as a VT520 on rxvt-unicode in an isolated X11 window (test demo)](../media/0f/0f87deb78927b2173bc37318c1265eefa130170fc69ae75516e647378cc7deb6.png)

**What went wrong**

- Test *da1*: expected an answer like `ESC [ ? 6 5 ; … c`; it answered `ESC [ ? 1 ; 2 c`
- Test *demo*: expected an answer like `ESC [ ? 6 5 ; … c`; it answered `ESC [ ? 1 ; 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md#in-dec-vt520)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt520 · tests `dec-vt100/reports/da1-vt100-parameters#da1` ❌, `dec-vt100/reports/da1-vt100-parameters#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113251Z-75fc`, single session with resets between cases, recorded 2026-12-19T11:32:51Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-wrap-decawm-pending-wrap"></a>

## ✅ Writing in the last column waits before wrapping

With automatic wrapping on, a character written in the last column of a line stays there and the cursor waits on it; only when the next character arrives does the terminal move to the start of the next line and put it there. This lets a program fill a line right up to its last column, or write in the bottom-right corner of the screen, without the screen jumping to the next line or scrolling.

**What you should see:** X sits in the last column of row 5, and Y covers the dot at the start of row 6: the wrap happened only when Y arrived. Right after X was written, the terminal was asked where the cursor is; the line "Terminal answered:" must match the line above it, "Correct answer: row 5, column 80", the column X is in. Z sits in the bottom-right corner with the cursor on it, and the title is still on the top row, because writing Z did not scroll the screen. A terminal that moves the cursor off the edge answers column 81 or row 6, column 1, even when the letters land in the right places; a terminal that wraps as soon as it writes in the last column also scrolls everything up one row when Z is written: the title disappears and Z ends up on the second-to-last row.

![Writing in the last column waits before wrapping on rxvt-unicode in an isolated X11 window (test demo)](../media/94/94046b7d5d4a10f508d0524740e921bbf2434229e3d4c770bca25f299164479d.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/wrap/decawm-pending-wrap/README.md)

<sub>`dec-vt100/wrap/decawm-pending-wrap` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/wrap/decawm-pending-wrap#advance` ✅, `dec-vt100/wrap/decawm-pending-wrap#mid-screen` ✅, `dec-vt100/wrap/decawm-pending-wrap#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T160143Z-022f`, primary cold run of a paired acquisition, recorded 2026-12-22T16:01:43Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cec60caca804766e2a4e7fb78f93831244ae30f7f43e1014cd3d51a0fde36b2.
- Note from test `dec-vt100/wrap/decawm-pending-wrap#advance`: Readback: printed screen contents
- Note from test `dec-vt100/wrap/decawm-pending-wrap#mid-screen`: Readback: printed screen contents
- Note from test `dec-vt100/wrap/decawm-pending-wrap#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-level-decscl-performs-soft-reset"></a>

## ❌ Choosing a compatibility level also tidies up the terminal

A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". Choosing a level also resets the terminal's settings to known defaults, so a program that starts by choosing a level knows exactly what state it is in.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal was told to switch to its own compatibility level. The A covers the dot at the start of row 12 and the B the dot at the start of row 11, because the level switch undid the scrolling region and the relative counting. If the A sits on row 10 instead, or the sentence on row 6 moved up to row 5, the level switch did not reset the terminal.

![Choosing a compatibility level also tidies up the terminal on rxvt-unicode in an isolated X11 window (test demo)](../media/37/37216dcb68eaaa13e5afb7944453eefbfa6e77d19a3be83f4173b5c5a1a6b8c6.png)

**What went wrong**

- Test *demo*: expected the terminal to report the cursor at row 11, column 2; it reported row 10, column 2
- Test *margins*: expected the terminal to report the cursor at row 11, column 1; it reported row 10, column 1
- Test *origin-mode*: expected the terminal to report the cursor at row 24, column 1; it reported row 10, column 1

3 behaviours on this card rely on this one and were not scored: [Still identifying as a VT520 after switching to an older mode](#dec-vt320-level-da1-keeps-level-three-after-decscl), [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level), [Switching the terminal into its VT520 (level 5) mode](#dec-vt520-level-decscl-sixty-five-selects-level-five).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#demo` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T160143Z-022f`, primary cold run of a paired acquisition, recorded 2026-12-22T16:01:43Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cec60caca804766e2a4e7fb78f93831244ae30f7f43e1014cd3d51a0fde36b2.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-da2-reply-shape"></a>

## ✅ Asking the terminal for its model number and version

Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. The answer is a short coded reply with a few numbers, which programs use to work around known quirks of particular models.

**What you should see:** The terminal was asked for its model number and version. The line "Terminal answered:" shows its reply character by character: ESC \[ &gt;, at least two numbers separated by ; and a final c, like the example on the line "Correct answer:" (a VT220 sends 1 as its first number and three numbers in all; the version and options vary). "(no answer)", a reply without the &gt;, or one with fewer than two numbers, is a failure.

![Asking the terminal for its model number and version on rxvt-unicode in an isolated X11 window (test demo)](../media/fe/fe8113685114fab9933015c6adf708c213e4de408ca0cd3190f49d4371a3a498.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reports/da2-reply-shape/README.md)

<sub>`dec-vt220/reports/da2-reply-shape` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/reports/da2-reply-shape#no-parameter` ✅, `dec-vt220/reports/da2-reply-shape#zero-parameter` ✅, `dec-vt220/reports/da2-reply-shape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113251Z-75fc`, single session with resets between cases, recorded 2026-12-19T11:32:51Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-keeps-cursor-position"></a>

## ❌ A soft reset does not move the cursor

A program can ask the terminal for a "soft reset", which puts its settings back to their defaults without clearing the screen. Unlike a full reset, it must leave the cursor where it was, so a program can tidy up the terminal's settings in the middle of drawing and carry on writing at the same place.

**What you should see:** The cursor was put on the dot after "Soft reset here -&gt;" in row 8, and then the terminal got a soft reset. A \* was written straight after the reset, so it should cover that dot. The line "Terminal answered:" must match the line above it, "Correct answer: row 8, column 41", the place just after the \*. A terminal that sends the cursor home on a soft reset puts the \* in the top-left corner over the first letter of the title, and answers row 1, column 2.

![A soft reset does not move the cursor on rxvt-unicode in an isolated X11 window (test demo)](../media/89/8934d8835d8face92554a2ad8c47240847831079cb18c4c21e9101e2a1b27e38.png)

**What went wrong**

- Test *bottom-right*: expected the terminal to report the cursor at row 20, column 70; it reported row 1, column 1
- Test *demo*: expected the terminal to report the cursor at row 8, column 41; it reported row 1, column 2
- Test *mid-screen*: expected the terminal to report the cursor at row 7, column 15; it reported row 1, column 1

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-keeps-cursor-position/README.md)

<sub>`dec-vt220/reset/decstr-keeps-cursor-position` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-keeps-cursor-position#bottom-right` ❌, `dec-vt220/reset/decstr-keeps-cursor-position#demo` ❌, `dec-vt220/reset/decstr-keeps-cursor-position#mid-screen` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T160143Z-022f`, primary cold run of a paired acquisition, recorded 2026-12-22T16:01:43Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cec60caca804766e2a4e7fb78f93831244ae30f7f43e1014cd3d51a0fde36b2.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-origin-mode-and-margins"></a>

## ✅ A soft reset undoes a scrolling region and relative addressing

Programs can fence off a band of rows as a scrolling region and tell the terminal to count cursor positions from the top of that band. A soft reset must undo both, so the next program finds the whole screen scrolling and row numbers counted from the top of the screen.

**What you should see:** Rows 5 to 10 were made a scrolling region with positions counted from its top, then the terminal got a soft reset. The A covers the dot at the start of row 12 (counted from the top of the screen), and the B covers the dot at the start of row 11, because a line feed from row 10 simply moved down. The sentence on row 6 has not moved. If origin mode survived, the A lands on row 10 instead; if the scrolling region survived, the line feed scrolls rows 5 to 10 up, the sentence moves to row 5 and the B ends up on row 10.

![A soft reset undoes a scrolling region and relative addressing on rxvt-unicode in an isolated X11 window (test demo)](../media/81/810e1406379f6a11019169bcbb2f5a6ae0c6b1dbe57060921f01f0b95e91f942.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-origin-mode-and-margins/README.md)

<sub>`dec-vt220/reset/decstr-resets-origin-mode-and-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/reset/decstr-resets-origin-mode-and-margins#origin-mode` ✅, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#margins` ✅, `dec-vt220/reset/decstr-resets-origin-mode-and-margins#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T160143Z-022f`, primary cold run of a paired acquisition, recorded 2026-12-22T16:01:43Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cec60caca804766e2a4e7fb78f93831244ae30f7f43e1014cd3d51a0fde36b2.
- Note from test `dec-vt220/reset/decstr-resets-origin-mode-and-margins#demo`: Readback: printed screen contents
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-level-da1-keeps-level-three-after-decscl"></a>

## ⏸️ Still identifying as a VT520 after switching to an older mode

When a VT520 is told to behave like an older terminal, it still tells programs that ask what it is that it is a level 5 terminal. A program can therefore find out what the terminal really is, even after some other program has switched it into a compatibility mode.

**What you should see:** The terminal was switched to its level 1 (VT100) mode and then asked what kind of device it is. The line "Terminal answered:" must start with ESC \[ ? 6 5, as the "Correct answer:" line above it does; the numbers after 65 list optional features and may differ, and a long answer continues on the next line. A terminal that changes its identity with the level answers something else, for example ESC \[ ? 1 ; 2 c, the answer of a VT100.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out unobservable on this terminal when this check ran (its newest result is fail), so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt320/level/da1-keeps-level-three-after-decscl/README.md#in-dec-vt520)

<sub>`dec-vt320/level/da1-keeps-level-three-after-decscl` · status Awaiting re-verification (recorded: verified-provisional) · overridden in dec-vt520 · tests `dec-vt320/level/da1-keeps-level-three-after-decscl#vt100-mode` ⏸️, `dec-vt320/level/da1-keeps-level-three-after-decscl#level-four` ⏸️, `dec-vt320/level/da1-keeps-level-three-after-decscl#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T213059Z-9b50`, single cold capture, recorded 2026-12-19T21:30:59Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 4b4b3fe479e89920fcf36b4eff7d6ffc2ee4ad8a1d74238c9d9ed5c847fbea02.

</details>

<a id="dec-vt320-reports-decrqss-reports-conformance-level"></a>

## ⏸️ Asking which terminal generation the terminal is imitating

A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. Asking which one is in force tells the program which features it can use right now, because the answer to "what kind of terminal are you" names only the newest generation the terminal is capable of.

**What you should see:** The terminal was switched to VT300 behaviour with 7-bit replies, then asked which level is in force. The line "Terminal answered:" must start with "DECRQSS "\\"p" answered "63;1\\"p"", like the correct answer above it: 63 is Level 3 and 1 means 7-bit replies (a "(flag …)" number after it is not part of this check). A different first number means the terminal reports another level; "answered nothing" or "(no answer)" means it did not report it.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out unobservable on this terminal when this check ran (its newest result is fail), so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-conformance-level/README.md)

<sub>`dec-vt320/reports/decrqss-reports-conformance-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit` ⏸️, `dec-vt320/reports/decrqss-reports-conformance-level#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T213059Z-9b50`, single cold capture, recorded 2026-12-19T21:30:59Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 4b4b3fe479e89920fcf36b4eff7d6ffc2ee4ad8a1d74238c9d9ed5c847fbea02.

</details>

<a id="dec-vt320-reports-deccir-reports-origin-and-wrap-flags"></a>

## 🚫 Asking for the saved-cursor details: origin mode and the waiting wrap

The fuller cursor report also carries flags: whether cursor positions currently count from the top of the scrolling area (origin mode), and whether the cursor is waiting in the last column to wrap with the next character. A program that saves and restores the cursor through this report loses those details if the flags are wrong.

**What you should see:** X was written in the last column of row 5 and the terminal was asked for the report at once: the first "Terminal answered:" line must match "DECCIR reports pending-wrap T" (T means yes). Then origin mode was switched on and the report requested again: the second line must match "DECCIR reports origin T". NIL instead of T means the flag is missing from the report; "(no answer)" means the terminal does not send this report. If the first answer is wrong or missing, the second "Terminal answered:" line reads "(not checked: an earlier step failed)".

![Asking for the saved-cursor details: origin mode and the waiting wrap on rxvt-unicode in an isolated X11 window (test demo)](../media/60/605b49db3167bb1c388663b3d4ea968016a26a56847e2d2e2bb4496575d73aa6.png)

**What went wrong**

- Test *demo*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *origin*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *pending-ss2*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *pending-ss3*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Test *pending-wrap*: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt320/reports/deccir-reports-origin-and-wrap-flags/README.md)

<sub>`dec-vt320/reports/deccir-reports-origin-and-wrap-flags` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#demo` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#origin` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss2` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss3` 🚫, `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-wrap` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T160143Z-022f`, primary cold run of a paired acquisition, recorded 2026-12-22T16:01:43Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cec60caca804766e2a4e7fb78f93831244ae30f7f43e1014cd3d51a0fde36b2.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#demo`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#origin`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss2`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-ss3`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Note from test `dec-vt320/reports/deccir-reports-origin-and-wrap-flags#pending-wrap`: The terminal identified as level 1. It answered the delivery check and the reset check without sending the requested VT320 cursor information report (DECCIR). This result covers only that report.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-decslrm-sets-left-and-right-margins"></a>

## ❌ Setting the left and right margins

Once side margins are switched on, a program can choose the first and last column of the area in which text wraps and scrolls. Split-screen programs use this to keep a side panel still while the text in the rest of the screen moves.

**What you should see:** Row 8 shows a row of dots between two square brackets, at columns 9 and 21. With margins set to columns 10 and 20 and origin mode on, L was sent to the first column of the margin area and R to column 99; R must stop at the right margin. So L and R sit just inside the brackets, covering the first and the last dot. If the margins were not set, L lands at the left edge of the screen and R at the far right edge, and both dots stay visible.

![Setting the left and right margins on rxvt-unicode in an isolated X11 window (test demo)](../media/75/75a77963facb3874436ae36add3e10bd38856dbe473f42e241ae3b364e464bf1.png)

Screen measurements for test clamped-by-right-margin <img src="../media/48/481e8246c915bd3a360637db3093f301fceb2014c0f89d54e275e52451192325.png" alt="cursor on a space" width="240"> <img src="../media/40/40bec39020839a150bf6c407bfb5bc58780365592f1e7a2b9a539ef6693cb23e.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/52/52d12994d9ae41f6084c5d1af7897a5322204183013919e48a051f7f9f93cad2.png" alt="before reading the screen" width="240"> <img src="../media/52/52d12994d9ae41f6084c5d1af7897a5322204183013919e48a051f7f9f93cad2.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/79/79c0d239a6b442eaea0a860e9ce69d9436e620702311b7ee9d179bcf81706927.png" alt="cursor on a space" width="240"> <img src="../media/70/70e76058fb0f5fdb63705efec4d26c6ec670642c85b7aa88d0d4b8643262a00b.png" alt="cursor on A" width="240"> <img src="../media/0b/0b6b9929abe3b6454a1494b1bc0246b77b84cfddeeb2e35323157bc0cd9bf16b.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/af/af9c4c840d1aa42c2ae2b6864def2086cb0c8d730cf6568fb4d037cb9dbbe576.png" alt="before reading the screen" width="240"> <img src="../media/af/af9c4c840d1aa42c2ae2b6864def2086cb0c8d730cf6568fb4d037cb9dbbe576.png" alt="after reading the screen" width="240">

1 required case still lack a current result. A measured failure already settles this rule.

**What went wrong**

- Test *clamped-by-right-margin*: expected the cursor at row 1, column 20; the cursor was at row 1, column 80
- Test *demo*: expected the cursor at row 8, column 20; the cursor was at row 8, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/decslrm-sets-left-and-right-margins/README.md)

<sub>`dec-vt420/margins/decslrm-sets-left-and-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/decslrm-sets-left-and-right-margins#clamped-by-right-margin` ❌, `dec-vt420/margins/decslrm-sets-left-and-right-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T160143Z-022f`, primary cold run of a paired acquisition, recorded 2026-12-22T16:01:43Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cec60caca804766e2a4e7fb78f93831244ae30f7f43e1014cd3d51a0fde36b2.
- Note from test `dec-vt420/margins/decslrm-sets-left-and-right-margins#clamped-by-right-margin`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Note from test `dec-vt420/margins/decslrm-sets-left-and-right-margins#demo`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-margins-cup-honours-left-right-margins"></a>

## ❌ With origin mode, rows and columns count from the margins

In origin mode a program gives positions relative to the top-left corner of its margin area instead of the whole screen, and the cursor cannot leave that area. With side margins, column 1 is the left margin, so a program can draw inside a panel without knowing where the panel sits on the screen.

**What you should see:** A frame of + - and | characters stands in the middle of the screen with the letter A in its top-left inside corner and Z in its bottom-right inside corner. Origin mode was on with the margins just inside the frame; A was sent to row 1, column 1 and Z to row 99, column 99. If positions counted from the screen instead, A lands in the top-left corner of the screen over the title, and Z in the bottom-right corner of the screen.

![With origin mode, rows and columns count from the margins on rxvt-unicode in an isolated X11 window (test demo)](../media/ea/ea4a699efd9cf6a832fc41ec2a75bf1ef2b7f3594193b402c524e3b116beb491.png)

Screen measurements for test clamped-at-right-margin <img src="../media/49/49d83c40620658febb466c1dc63a0c500152727de9cca5b4d9fbe2c91cb0d2c5.png" alt="cursor on a space" width="240"> <img src="../media/ca/ca430c3cee98ed75713d9830378a528f5e36bc435f3b4dfbdd0d22b28e792319.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/52/52d12994d9ae41f6084c5d1af7897a5322204183013919e48a051f7f9f93cad2.png" alt="before reading the screen" width="240"> <img src="../media/52/52d12994d9ae41f6084c5d1af7897a5322204183013919e48a051f7f9f93cad2.png" alt="after reading the screen" width="240">

Screen measurements for test counts-from-margins <img src="../media/23/23e4ae5fbddf9efe0a8cefa35a87931aa0d8550d668d1143150facc021b645b2.png" alt="cursor on a space" width="240"> <img src="../media/c4/c4a82aabc3f0f6e6f45771f994c7b4f27c244a4703b6318572a590ccf02e1c9d.png" alt="cursor on A" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/10/1001dece41d61bba6f3e570c1c014756469df3ac43cc21ea6b755386414a2523.png" alt="before reading the screen" width="240"> <img src="../media/10/1001dece41d61bba6f3e570c1c014756469df3ac43cc21ea6b755386414a2523.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/3a/3aa8387a104ccc9a546ae8299ae603aeaae8f7026fb6a4a09dc1f2b920c3f1ff.png" alt="cursor on a space" width="240"> <img src="../media/e0/e0a6334e87c00bd1e95ea0c78d829b1b2aaaa615a9a56d2ca26e6eab97a8499b.png" alt="cursor on A" width="240"> <img src="../media/70/70d86abd167bedec10973ee2c216ee6d3a6cb6f3815c99a2e295a4b793005b35.png" alt="cursor on a printed character" width="240"> <img src="../media/a9/a9c2cb416b6d938670926241de55a5bb493fdd6c8bbc95da106cba1b891f2e65.png" alt="cleared screen" width="240"> <img src="../media/c4/c4c20cb15328a6497ef6a67081a88c0c5b2638c1617ac9da08f6da5312e3150b.png" alt="before reading the screen" width="240"> <img src="../media/c4/c4c20cb15328a6497ef6a67081a88c0c5b2638c1617ac9da08f6da5312e3150b.png" alt="after reading the screen" width="240">

**What went wrong**

- Test *clamped-at-right-margin*: expected the cursor at row 1, column 20; the cursor was at row 1, column 80
- Test *counts-from-margins*: expected the cell at row 5, column 10 to hold “X”; the cell at row 5, column 10 held an empty cell; expected the cell at row 7, column 13 to hold “Y”; the cell at row 7, column 13 held an empty cell
- Test *demo*: expected the cursor at row 11, column 50; the cursor was at row 11, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/margins/cup-honours-left-right-margins/README.md)

<sub>`dec-vt420/margins/cup-honours-left-right-margins` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/margins/cup-honours-left-right-margins#clamped-at-right-margin` ❌, `dec-vt420/margins/cup-honours-left-right-margins#counts-from-margins` ❌, `dec-vt420/margins/cup-honours-left-right-margins#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-22T160143Z-022f`, primary cold run of a paired acquisition, recorded 2026-12-22T16:01:43Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `75c306249040b75861cf135bf328d7b71ecb06a9`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9cec60caca804766e2a4e7fb78f93831244ae30f7f43e1014cd3d51a0fde36b2.
- Note from test `dec-vt420/margins/cup-honours-left-right-margins#clamped-at-right-margin`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Note from test `dec-vt420/margins/cup-honours-left-right-margins#counts-from-margins`: Measured on two matching screen images without a cursor report
- Note from test `dec-vt420/margins/cup-honours-left-right-margins#demo`: The cursor was in a different screen cell; Measured on two matching screen images without a cursor report
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-pages-np-moves-to-home-of-next-page"></a>

## ➖ Turning to the next page of the terminal's memory

A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows a page with just the line "Page 2: the terminal turned to a new, empty page." at the top. The explanation written on page 1 is no longer on the screen. If the terminal has no pages, that line is written over the top of the explanation instead, which stays visible.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt420/pages/np-moves-to-home-of-next-page/README.md)

<sub>`dec-vt420/pages/np-moves-to-home-of-next-page` · status draft · tests `dec-vt420/pages/np-moves-to-home-of-next-page#demo` ➖, `dec-vt420/pages/np-moves-to-home-of-next-page#home-of-next-page` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T051519Z-0e14`, primary cold run of a paired acquisition, recorded 2026-12-23T05:15:19Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5ea4f30442fe1ea2c2172f84eebca8b0bf1cb191b0e2c7c42c64945687376c2c.
- Note from test `dec-vt420/pages/np-moves-to-home-of-next-page#demo`: detection: DECRQM says ?64 is not recognised (0)
- Note from test `dec-vt420/pages/np-moves-to-home-of-next-page#home-of-next-page`: detection: DECRQM says ?64 is not recognised (0)

</details>

<a id="dec-vt420-pages-pp-moves-to-home-of-preceding-page"></a>

## ➖ Turning back to the previous page of the terminal's memory

A VT420 keeps several pages of text in its memory. After turning forward, a program can turn back to the previous page, finding its text as it left it, with the cursor in the top-left corner. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows page 1 again: the title and the explanation written there, with the line "Back on page 1" on row 10. Page 2 was used in between and its text, "This is page 2", is not on the screen. If the terminal has no pages, both texts are mixed on one screen.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt420/pages/pp-moves-to-home-of-preceding-page/README.md)

<sub>`dec-vt420/pages/pp-moves-to-home-of-preceding-page` · status draft · tests `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo` ➖, `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T051519Z-0e14`, primary cold run of a paired acquisition, recorded 2026-12-23T05:15:19Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5ea4f30442fe1ea2c2172f84eebca8b0bf1cb191b0e2c7c42c64945687376c2c.
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo`: detection: DECRQM says ?64 is not recognised (0)
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page`: detection: DECRQM says ?64 is not recognised (0)

</details>

<a id="dec-vt420-reports-decxcpr-reports-page"></a>

## 🚫 Asking where the cursor is, including the page

Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory.

**What you should see:** The cursor was placed on row 5, column 10, and the terminal was asked for its extended position report. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ ? 5 ; 1 0 ; 1 R: row 5, column 10, page 1. A reply without the page number, or without the question mark, means the terminal sends a different form of the report.

![Asking where the cursor is, including the page on rxvt-unicode in an isolated X11 window (test demo)](../media/08/08f500ef271978b735a9be382c9d341b19f1e9a80d6ae6acf4e85dab3858e6b6.png)

**What went wrong**

- Test *position-and-page*: The terminal answered the delivery check. No matching reply to the test request arrived before it.
- Test *demo*: The terminal answered the delivery check. No matching reply to the test request arrived before it.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt420/reports/decxcpr-reports-page/README.md)

<sub>`dec-vt420/reports/decxcpr-reports-page` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/decxcpr-reports-page#position-and-page` 🚫, `dec-vt420/reports/decxcpr-reports-page#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T051519Z-0e14`, primary cold run of a paired acquisition, recorded 2026-12-23T05:15:19Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `673dcf0121dbd3097e6c16f4b344d3bfdf67de51`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 5ea4f30442fe1ea2c2172f84eebca8b0bf1cb191b0e2c7c42c64945687376c2c.
- Note from test `dec-vt420/reports/decxcpr-reports-page#position-and-page`: no reply before the sentinel
- Note from test `dec-vt420/reports/decxcpr-reports-page#demo`: no reply before the sentinel
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-colour-decac-assigns-normal-text-colours"></a>

## ➖ Changing the colours of ordinary text (VT525)

The colour VT525 lets a program choose which two colours ordinary text uses, the letters and the background behind them, out of its sixteen colours. Text written afterwards without any colour of its own comes out in that pair, and a program can ask the terminal which pair is in force.

**What you should see:** Normal text was set to colour 3 (yellow) on colour 4 (blue) and the terminal was then asked for that setting. The line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "1;3;4,|" (a "flag" number after it does not matter), and the last line, written after the change, is yellow on blue. A terminal without the VT525 colour functions shows "answered nothing" and leaves the last line in its usual colours.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt520/colour/decac-assigns-normal-text-colours/README.md)

<sub>`dec-vt520/colour/decac-assigns-normal-text-colours` · status draft · tests `dec-vt520/colour/decac-assigns-normal-text-colours#normal-text` ➖, `dec-vt520/colour/decac-assigns-normal-text-colours#demo` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113251Z-75fc`, single session with resets between cases, recorded 2026-12-19T11:32:51Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Note from test `dec-vt520/colour/decac-assigns-normal-text-colours#normal-text`: detection: DA1 does not list feature 22
- Note from test `dec-vt520/colour/decac-assigns-normal-text-colours#demo`: detection: DA1 does not list feature 22

</details>

<a id="dec-vt520-colour-decatc-assigns-attribute-colours"></a>

## ➖ Colours for bold, underlined or reverse text (VT525)

Older terminals showed bold, underlined, blinking or reverse text in one colour. The colour VT525 can instead show each combination of these styles in its own pair of colours, chosen by the program, and can be asked which pair it uses for each one.

**What you should see:** The terminal was told to show reverse text as colour 1 (red) on colour 6 (cyan) in its alternate colour mode and then asked for that setting. The line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "2;1;6,}" (a "flag" number after it does not matter). Nothing else on the screen changes, because the terminal is not in alternate colour mode. A terminal without the VT525 colour functions shows "answered nothing".

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt520/colour/decatc-assigns-attribute-colours/README.md)

<sub>`dec-vt520/colour/decatc-assigns-attribute-colours` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/colour/decatc-assigns-attribute-colours#reverse` ➖, `dec-vt520/colour/decatc-assigns-attribute-colours#demo` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113251Z-75fc`, single session with resets between cases, recorded 2026-12-19T11:32:51Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Note from test `dec-vt520/colour/decatc-assigns-attribute-colours#reverse`: detection: DA1 does not list feature 22
- Note from test `dec-vt520/colour/decatc-assigns-attribute-colours#demo`: detection: DA1 does not list feature 22

</details>

<a id="dec-vt520-cursor-decscusr-zero-selects-blinking-block"></a>

## ❔ Asking for the standard cursor shape

A program can choose how the cursor looks: a block or an underline, blinking or steady. Asking for style 0, or leaving the number out, must give the standard look of these terminals, a blinking block, so a program that changed the cursor can put it back the way it was when it exits.

**What you should see:** The cursor style was first set to a steady underline and then reset with the number 0. The terminal was asked which style is now in force: the line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "1 q", where 1 means a blinking block (a "flag" number after it does not matter). The cursor sits as a block on the gap between the brackets at the end of the last text line; it flashes on and off in the animation. A terminal that treats 0 as something else answers another number, such as "2 q" for a steady block, and one that ignores the change still shows "4 q" and an underline cursor.

![Asking for the standard cursor shape on rxvt-unicode in an isolated X11 window (test demo)](../media/44/44796b1f5608dcf8a7a5765b767d28298077d15bbe9f637b42e3ea530fbd713f.gif)

*Change seen during 4.1 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *zero*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *no-parameter*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/cursor/decscusr-zero-selects-blinking-block/README.md)

<sub>`dec-vt520/cursor/decscusr-zero-selects-blinking-block` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/cursor/decscusr-zero-selects-blinking-block#zero` ❔, `dec-vt520/cursor/decscusr-zero-selects-blinking-block#no-parameter` ❔, `dec-vt520/cursor/decscusr-zero-selects-blinking-block#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145949Z-238a`, single session with resets between cases, recorded 2026-12-19T14:59:49Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 305731110e2af1223ec3121270864dcdef3694fd9af4e431a0f8b2b134736d4d.
- Note from test `dec-vt520/cursor/decscusr-zero-selects-blinking-block#zero`: DECRQSS not answered
- Note from test `dec-vt520/cursor/decscusr-zero-selects-blinking-block#no-parameter`: DECRQSS not answered
- Note from test `dec-vt520/cursor/decscusr-zero-selects-blinking-block#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-cursor-decscusr-selects-block-styles"></a>

## ❔ Choosing a block cursor, blinking or steady

A program can ask for the cursor to be a solid block that either blinks or stays lit. Editors use this to show which mode they are in, for example a block while moving around and something thinner while typing, and they rely on the terminal to keep the style they chose.

**What you should see:** The cursor is a block flashing on and off in the gap between the brackets on row 9. The terminal was switched from an underline to a blinking block, and "Terminal answered:" should report "1 q", matching "Correct answer:". A steady block or an underline is not the requested blinking block.

![Choosing a block cursor, blinking or steady on rxvt-unicode in an isolated X11 window (test demo)](../media/80/800c4cb27e85bf60e17103f242432fd303a01da535967033b487d78337f88ef1.gif)

*Change seen during 4.0 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *blinking-block*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *steady-block*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/cursor/decscusr-selects-block-styles/README.md)

<sub>`dec-vt520/cursor/decscusr-selects-block-styles` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/cursor/decscusr-selects-block-styles#blinking-block` ❔, `dec-vt520/cursor/decscusr-selects-block-styles#steady-block` ❔, `dec-vt520/cursor/decscusr-selects-block-styles#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145949Z-238a`, single session with resets between cases, recorded 2026-12-19T14:59:49Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 305731110e2af1223ec3121270864dcdef3694fd9af4e431a0f8b2b134736d4d.
- Note from test `dec-vt520/cursor/decscusr-selects-block-styles#blinking-block`: DECRQSS not answered
- Note from test `dec-vt520/cursor/decscusr-selects-block-styles#steady-block`: DECRQSS not answered
- Note from test `dec-vt520/cursor/decscusr-selects-block-styles#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-cursor-decscusr-selects-underline-styles"></a>

## ❔ Choosing an underline cursor, blinking or steady

Instead of a solid block, a program can ask for the cursor to be a thin line under the character position, blinking or steady. Editors commonly switch to it while text is being typed, so a terminal that ignores the request leaves the user unsure which mode they are in.

**What you should see:** The cursor is a thin underline flashing on and off in the gap between the brackets on row 10. The terminal was switched from a block to a blinking underline, and "Terminal answered:" should report "3 q", matching "Correct answer:". A steady line or a block is not the requested blinking underline.

![Choosing an underline cursor, blinking or steady on rxvt-unicode in an isolated X11 window (test demo)](../media/c1/c13523b23b4c9b239c12addcd1d59f016452e1633a572e4b8d0a706dd9e8a755.gif)

*Change seen during 4.0 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *blinking-underline*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *steady-underline*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/cursor/decscusr-selects-underline-styles/README.md)

<sub>`dec-vt520/cursor/decscusr-selects-underline-styles` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/cursor/decscusr-selects-underline-styles#blinking-underline` ❔, `dec-vt520/cursor/decscusr-selects-underline-styles#steady-underline` ❔, `dec-vt520/cursor/decscusr-selects-underline-styles#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T145949Z-238a`, single session with resets between cases, recorded 2026-12-19T14:59:49Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 305731110e2af1223ec3121270864dcdef3694fd9af4e431a0f8b2b134736d4d.
- Note from test `dec-vt520/cursor/decscusr-selects-underline-styles#blinking-underline`: DECRQSS not answered
- Note from test `dec-vt520/cursor/decscusr-selects-underline-styles#steady-underline`: DECRQSS not answered
- Note from test `dec-vt520/cursor/decscusr-selects-underline-styles#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-level-decscl-sixty-five-selects-level-five"></a>

## ⏸️ Switching the terminal into its VT520 (level 5) mode

DEC terminals can be told to behave like an older, simpler model, which DEC calls a conformance level; the VT520 adds level 5, its own full feature set. A program that switches the level, or wants to know which one is in force, needs the terminal to accept level 5 and to say so when asked.

**What you should see:** The terminal was switched to level 5 with 7-bit replies and then asked which level is in force. The line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "65;1\\"p": 65 means level 5 and 1 means 7-bit replies (the backslash only marks the quote mark that belongs to the answer, and a "flag" number after it does not matter). A terminal without level 5 answers a lower number such as 64, or nothing.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Asking which terminal generation the terminal is imitating”](#dec-vt320-reports-decrqss-reports-conformance-level), which came out unobservable on this terminal, so its own checks could not be trusted and were not scored.

That in turn relies on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal.

[Compare with the original](../../library/dec-vt520/level/decscl-sixty-five-selects-level-five/README.md)

<sub>`dec-vt520/level/decscl-sixty-five-selects-level-five` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/level/decscl-sixty-five-selects-level-five#report` ⏸️, `dec-vt520/level/decscl-sixty-five-selects-level-five#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T213059Z-9b50`, single cold capture, recorded 2026-12-19T21:30:59Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 4b4b3fe479e89920fcf36b4eff7d6ffc2ee4ad8a1d74238c9d9ed5c847fbea02.

</details>

<a id="dec-vt520-modes-decncsm-keeps-screen-on-column-change"></a>

## 🚫 Keeping the screen when switching between 80 and 132 columns

DEC terminals can switch between 80 and 132 characters per line, and normally wipe the screen when they do. A program can ask the terminal to keep what is on the screen during the switch, so that widening or narrowing the display does not lose the text the user was looking at.

**What you should see:** The whole top part of the screen, from the title down to the row of digit groups, was drawn before the terminal was switched to 132 columns and back to 80, and is still there. While the terminal was 132 columns wide the cursor was sent to the far right of row 1; the line "Terminal answered:" shows where it went and must match the "Correct answer: row 1, column 132" line above it, which proves the switch really happened. A terminal that wipes the screen on the switch shows only the answer line and the last sentence, drawn afterwards, on an otherwise empty screen.

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *keeps-text*: The terminal reported that it does not recognise mode ?95 (DECRQM status 0).
- Test *demo*: The terminal reported that it does not recognise mode ?95 (DECRQM status 0).

[Compare with the original](../../library/dec-vt520/modes/decncsm-keeps-screen-on-column-change/README.md)

<sub>`dec-vt520/modes/decncsm-keeps-screen-on-column-change` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/modes/decncsm-keeps-screen-on-column-change#keeps-text` 🚫, `dec-vt520/modes/decncsm-keeps-screen-on-column-change#demo` 🚫</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T213059Z-9b50`, single cold capture, recorded 2026-12-19T21:30:59Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 4b4b3fe479e89920fcf36b4eff7d6ffc2ee4ad8a1d74238c9d9ed5c847fbea02.
- Note from test `dec-vt520/modes/decncsm-keeps-screen-on-column-change#keeps-text`: detection: DECRQM says ?95 is not recognised (0)
- Note from test `dec-vt520/modes/decncsm-keeps-screen-on-column-change#demo`: detection: DECRQM says ?95 is not recognised (0)

</details>

<a id="dec-vt520-rendering-decscusr-selects-visible-shape"></a>

## ✅ A block cursor and an underline cursor

Two pictures show the same cursor position between brackets. The first requests a steady block; the second requests a steady underline.

**What you should see:** In block, the blank between brackets on row 8 contains a filled cursor block. In underline, the same blank has only a thin underline. The bracket text does not change. Neither picture tests blinking.

![A block cursor and an underline cursor on rxvt-unicode in an isolated X11 window (test demo)](../media/57/57a0d3387ecbc3075e50595fdf9a3c6dec9e6055aa98172aa27cbab64b2415d2.png)

![A block cursor and an underline cursor on rxvt-unicode in an isolated X11 window (test demo)](../media/84/842ff0408671b21595853a745dc69b37a70509cd562d15c82ddbfdc4a8185092.png)

![A block cursor and an underline cursor on rxvt-unicode in an isolated X11 window (test scored)](../media/57/57a0d3387ecbc3075e50595fdf9a3c6dec9e6055aa98172aa27cbab64b2415d2.png)

![A block cursor and an underline cursor on rxvt-unicode in an isolated X11 window (test scored)](../media/84/842ff0408671b21595853a745dc69b37a70509cd562d15c82ddbfdc4a8185092.png)

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture. The filled block between the brackets changed to a thin underline at the bottom of the same cell. All other pixels stayed the same.

[Compare with the original](../../library/dec-vt520/rendering/decscusr-selects-visible-shape/README.md)

<sub>`dec-vt520/rendering/decscusr-selects-visible-shape` · status draft · tests `dec-vt520/rendering/decscusr-selects-visible-shape#demo` ✅, `dec-vt520/rendering/decscusr-selects-visible-shape#scored` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T094231Z-887e`, primary cold run of a paired acquisition, recorded 2026-12-23T09:42:31Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 9f110604f22b99d22a665f4b201aae6b51524296fa9d69dab616bf1b8f7a004f.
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

![Choosing which terminal model to identify as on rxvt-unicode in an isolated X11 window (test demo)](../media/4f/4f475b9b4f8a734aa6c61c8fbd84339614e2fb4b17426c6312642d87aaa5d30e.png)

**What went wrong**

- Test *vt102-id*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 1 ; 2 c`
- Test *vt220-id*: expected an answer like `ESC [ ? 6 2 ; … c`; it answered `ESC [ ? 1 ; 2 c`
- Test *vt520-id*: expected an answer like `ESC [ ? 6 5 ; … c`; it answered `ESC [ ? 1 ; 2 c`
- Test *demo*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 1 ; 2 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/reports/dectid-selects-primary-da-answer/README.md)

<sub>`dec-vt520/reports/dectid-selects-primary-da-answer` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/reports/dectid-selects-primary-da-answer#vt102-id` ❌, `dec-vt520/reports/dectid-selects-primary-da-answer#vt220-id` ❌, `dec-vt520/reports/dectid-selects-primary-da-answer#vt520-id` ❌, `dec-vt520/reports/dectid-selects-primary-da-answer#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113251Z-75fc`, single session with resets between cases, recorded 2026-12-19T11:32:51Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-reports-da2-identifies-vt520"></a>

## ❌ Telling programs it is a VT520 when asked for model details

Besides the basic identification, a program can ask DEC terminals for a second, more detailed one: the exact model, its firmware version and the keyboard attached. The VT520 has its own model number in that answer, so programs can tell it from a VT420 or VT510.

**What you should see:** The terminal was asked for its model, firmware version and keyboard. The line "Terminal answered:" must start ESC \[ &gt; 6 4 (or 6 5 for the colour VT525), followed by the firmware version, then 0 or 1 for the keyboard and a final c, as the "Correct answer:" line above it describes. Another model number, such as 4 1 for a VT420 or 6 1 for a VT510, or no answer, means the terminal is not identifying as a VT520.

![Telling programs it is a VT520 when asked for model details on rxvt-unicode in an isolated X11 window (test demo)](../media/af/afbeb6baaf445870767a1a495be96ad0933ae0b287f8b744c3cae00687253ab7.png)

**What went wrong**

- Test *da2*: expected an answer like `ESC [ > (6 4 or 6 5) ; n ; (0 or 1) c`; it answered `ESC [ > 8 5 ; 9 5 ; 0 c`
- Test *demo*: expected an answer like `ESC [ > (6 4 or 6 5) ; n ; (0 or 1) c`; it answered `ESC [ > 8 5 ; 9 5 ; 0 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/reports/da2-identifies-vt520/README.md)

<sub>`dec-vt520/reports/da2-identifies-vt520` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/reports/da2-identifies-vt520#da2` ❌, `dec-vt520/reports/da2-identifies-vt520#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113251Z-75fc`, single session with resets between cases, recorded 2026-12-19T11:32:51Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-tabs-decst8c-sets-stops-every-eight-columns"></a>

## ❌ Resetting tab stops to every 8 columns in one step

Tab stops are the columns the cursor jumps to when a tab character arrives. Programs that moved them can put back the usual layout, a stop every 8 columns, with one request instead of clearing them and setting each stop again, and anything that relies on tabs lining up depends on the old stops being gone afterwards.

**What you should see:** Row 6 shows the letters A to I in columns 9, 17, 25 and so on up to 73, each covering one of the dots drawn there first; each letter was written after a tab. The ^ marks on row 7 sit under columns 5 and 30, where stops had been set before the reset: nothing is written above them. A terminal that ignores the reset leaves dots uncovered and puts letters above the ^ marks or bunched elsewhere on the row.

![Resetting tab stops to every 8 columns in one step on rxvt-unicode in an isolated X11 window (test demo)](../media/2f/2fa15f0ef7bd9fa791892fd1b0650a1a26cc893110f6d5f75c7af83e477c2230.png)

**What went wrong**

- Test *tab-walk*: expected the terminal to report the cursor at row 1, column 9; it reported row 1, column 5
- Test *stop-report*: expected the terminal to report the cursor at row 1, column 73; it reported row 1, column 80
- Test *demo*: expected the terminal to report the cursor at row 6, column 74; it reported row 8, column 6

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/tabs/decst8c-sets-stops-every-eight-columns/README.md)

<sub>`dec-vt520/tabs/decst8c-sets-stops-every-eight-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#tab-walk` ❌, `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#stop-report` ❌, `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T113251Z-75fc`, single session with resets between cases, recorded 2026-12-19T11:32:51Z.
- Terminal `urxvt 9.31` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: URXVT; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 069eb3360af7a0a4b9196cc6f2361dcd4f33e15880be04934b233f583a29c275.
- Note from test `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#stop-report`: Readback: cursor position report (CPR)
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
| dec-vt520 | 40% (8/20) | 76.9% (20/26) | 30 | 8 | 9 | 0 | 3 | 6 | 4 | 0 |
| dec-vt520 (own) | — (1/6, n<10) | 54.5% (6/11) | 13 | 1 | 4 | 0 | 1 | 5 | 2 | 0 |
| dec-vt420 (own) | — (0/3, n<10) | 100% (3/3) | 5 | 0 | 2 | 0 | 1 | 0 | 2 | 0 |
| dec-vt320 (own) | — (0/1, n<10) | 50% (1/2) | 2 | 0 | 0 | 0 | 1 | 1 | 0 | 0 |
| dec-vt220 (own) | — (2/4, n<10) | 100% (4/4) | 4 | 2 | 2 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (3/4, n<10) | 100% (4/4) | 4 | 3 | 1 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (5/7, n<10) | 100% (7/7) | 7 | 5 | 2 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | — (2/4, n<10) | 100% (4/4) | 4 | 2 | 2 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — (0/1, n<10) | 33.3% (1/3) | 3 | 0 | 0 | 0 | 1 | 2 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | — (1/7, n<10) | 70% (7/10) | 12 | 1 | 4 | 0 | 2 | 3 | 2 | 0 |
| L5 dec-vt520 (not claimed on the wire) | — (0/1, n<10) | 50% (1/2) | 4 | 0 | 1 | 0 | 0 | 1 | 2 | 0 |
| cumulative L1–L5 | 40% (8/20) | 76.9% (20/26) | 30 | 8 | 9 | 0 | 3 | 6 | 4 | 0 |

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
| L2 dec-vt220 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L5 dec-vt520 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L5 | — (2/2, n<10) | 100% (2/2) | 2 | 2 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T094231Z-887e`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-12-23T051519Z-0e14`: primary cold run of a paired acquisition · no level limit · 4 behaviours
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
- Run `2026-12-22T160143Z-022f`: primary cold run of a paired acquisition · no level limit · 11 behaviours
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
- Run `2026-12-19T213059Z-9b50`: single cold capture · no level limit · 4 behaviours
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
- Run `2026-12-19T145949Z-238a`: single session with resets between cases · no level limit · 3 behaviours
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
- Run `2026-12-19T113251Z-75fc`: single session with resets between cases · no level limit · 7 behaviours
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
