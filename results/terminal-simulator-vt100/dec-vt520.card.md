# How Genuine VT100 firmware (emulated) did against DEC VT520 / VT525 (DEC Level 5)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

The newest results recorded outcomes for 18 behaviours: 4 pass, 7 fail, 5 unobservable, 2 not-applicable. Of the unobservable ones: 2 blocked by another check, 3 not checked yet.

<sub>Verification of the rules themselves: 1 verified; 15 awaiting re-verification; 2 draft.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `dec-vt520`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 18 of the 241 behaviours in [DEC VT520 / VT525 (DEC Level 5)](../../library/README.md#dec-vt520) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 223 have not been run on Genuine VT100 firmware (emulated) for this card.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Jumping past the edge of the screen stops at the edge](#dec-vt100-cursor-cup-clamps-to-screen) | If a program jumps the cursor to a row or column beyond the edge of the screen, the terminal stops it on the last row or column instead, and nothing scrolls. |
| ✅ pass | [Cursor jumps inside a scrolling region (origin mode)](#dec-vt100-cursor-cup-honours-origin-mode) | A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ❌ fail | [Choosing a compatibility level also tidies up the terminal](#dec-vt220-level-decscl-performs-soft-reset) | A DEC terminal can be told to behave like an older model, or like its full self, by choosing a "conformance level". |
| ⏸️ blocked by another check | [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level), [Switching the terminal into its VT520 (level 5) mode](#dec-vt520-level-decscl-sixty-five-selects-level-five) | Not scored: they rely on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal. |
| ❌ fail | [Asking the terminal for its model number and version](#dec-vt220-reports-da2-reply-shape) | Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. |
| ➖ not-applicable | [Changing the colours of ordinary text (VT525)](#dec-vt520-colour-decac-assigns-normal-text-colours) | The colour VT525 lets a program choose which two colours ordinary text uses, the letters and the background behind them, out of its sixteen colours. |
| ➖ not-applicable | [Colours for bold, underlined or reverse text (VT525)](#dec-vt520-colour-decatc-assigns-attribute-colours) | Older terminals showed bold, underlined, blinking or reverse text in one colour. |
| ❔ not checked yet | [Asking for the standard cursor shape](#dec-vt520-cursor-decscusr-zero-selects-blinking-block) | A program can choose how the cursor looks: a block or an underline, blinking or steady.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ❔ not checked yet | [Choosing a block cursor, blinking or steady](#dec-vt520-cursor-decscusr-selects-block-styles) | A program can ask for the cursor to be a solid block that either blinks or stays lit.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ❔ not checked yet | [Choosing an underline cursor, blinking or steady](#dec-vt520-cursor-decscusr-selects-underline-styles) | Instead of a solid block, a program can ask for the cursor to be a thin line under the character position, blinking or steady.<br>*The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.* |
| ❌ fail | [Keeping the screen when switching between 80 and 132 columns](#dec-vt520-modes-decncsm-keeps-screen-on-column-change) | DEC terminals can switch between 80 and 132 characters per line, and normally wipe the screen when they do. |
| ❌ fail | [A block cursor and an underline cursor](#dec-vt520-rendering-decscusr-selects-visible-shape) | Two pictures show the same cursor position between brackets. |
| ❌ fail | [Choosing which terminal model to identify as](#dec-vt520-reports-dectid-selects-primary-da-answer) | A VT520 can be told to identify itself as an older DEC model, so that old programs which only recognise, say, a VT102 accept it. |
| ❌ fail | [Telling programs it is a VT520 when asked for model details](#dec-vt520-reports-da2-identifies-vt520) | Besides the basic identification, a program can ask DEC terminals for a second, more detailed one: the exact model, its firmware version and the keyboard attached. |
| ❌ fail | [Resetting tab stops to every 8 columns in one step](#dec-vt520-tabs-decst8c-sets-stops-every-eight-columns) | Tab stops are the columns the cursor jumps to when a tab character arrives. |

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

- Run `2026-12-21T074525Z-3dff`, primary cold run of a paired acquisition, recorded 2026-12-21T07:45:25Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 155ac2c85ab201e5837bfe26c3e16bae9e880cd66617f5939a5922195ac7eeeb.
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

- Run `2026-12-21T074525Z-3dff`, primary cold run of a paired acquisition, recorded 2026-12-21T07:45:25Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 155ac2c85ab201e5837bfe26c3e16bae9e880cd66617f5939a5922195ac7eeeb.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-cup-honours-origin-mode"></a>

## ✅ Cursor jumps inside a scrolling region (origin mode)

A program can set aside a band of rows as a scrolling region, so that only those rows scroll, and switch on origin mode; cursor jumps then count rows from the top of the band, and a jump past its bottom stops on its last row. A program that keeps a fixed header and footer on screen can then draw in the band between them as if it were a small screen of its own.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10. Inside it the letter A covers the dot on row 7, column 4 (row 3 of the region), and B covers the dot at the start of row 10, the region's last row, although B was sent to row 99. When origin mode is ignored, A appears on row 3 of the screen and B on the bottom row of the screen, and both dots stay visible.

![Cursor jumps inside a scrolling region (origin mode) on Genuine VT100 firmware (emulated) (test demo)](../media/1f/1f91322ec9a73858d6c16ec43db23ec0ac3aab43529e89871e60a0d4a0a0ae6e.png)

Screen measurements for test relative-line <img src="../media/81/81d30fbebd6eb8bdcabef8f6cf3d3255582927c72ebe6086788dc5fd24722992.png" alt="cursor on a space" width="240"> <img src="../media/81/81d30fbebd6eb8bdcabef8f6cf3d3255582927c72ebe6086788dc5fd24722992.png" alt="cursor on a space" width="240"> <img src="../media/a8/a8dc344edbeb933aab2e4ed22d95ec29bc55b8d9d8cbbfc67fe8fbb0c64da01d.png" alt="cursor on a space" width="240"> <img src="../media/81/81d30fbebd6eb8bdcabef8f6cf3d3255582927c72ebe6086788dc5fd24722992.png" alt="cursor on a space" width="240"> <img src="../media/81/81d30fbebd6eb8bdcabef8f6cf3d3255582927c72ebe6086788dc5fd24722992.png" alt="cursor on a space" width="240"> <img src="../media/a8/a8dc344edbeb933aab2e4ed22d95ec29bc55b8d9d8cbbfc67fe8fbb0c64da01d.png" alt="cursor on a space" width="240"> <img src="../media/20/203f5384eed8861ba9c1737c3ad337b22bcdba8e155d7e44ec1bbb55ebc8f0df.png" alt="cursor on A" width="240"> <img src="../media/20/203f5384eed8861ba9c1737c3ad337b22bcdba8e155d7e44ec1bbb55ebc8f0df.png" alt="cursor on A" width="240"> <img src="../media/a8/a8dc344edbeb933aab2e4ed22d95ec29bc55b8d9d8cbbfc67fe8fbb0c64da01d.png" alt="cursor on A" width="240"> <img src="../media/20/203f5384eed8861ba9c1737c3ad337b22bcdba8e155d7e44ec1bbb55ebc8f0df.png" alt="cursor on A" width="240"> <img src="../media/20/203f5384eed8861ba9c1737c3ad337b22bcdba8e155d7e44ec1bbb55ebc8f0df.png" alt="cursor on A" width="240"> <img src="../media/a8/a8dc344edbeb933aab2e4ed22d95ec29bc55b8d9d8cbbfc67fe8fbb0c64da01d.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test clamped-to-region <img src="../media/e5/e52065253bf79530aa6545f56311bf2e235331d4033ed0fa7382114c7b00d5b9.png" alt="cursor on a space" width="240"> <img src="../media/e5/e52065253bf79530aa6545f56311bf2e235331d4033ed0fa7382114c7b00d5b9.png" alt="cursor on a space" width="240"> <img src="../media/28/28ba7e6d6b03c31e500b7f07cc1c59acd1e23ef9932553330779fe7d72a8096c.png" alt="cursor on a space" width="240"> <img src="../media/e5/e52065253bf79530aa6545f56311bf2e235331d4033ed0fa7382114c7b00d5b9.png" alt="cursor on a space" width="240"> <img src="../media/e5/e52065253bf79530aa6545f56311bf2e235331d4033ed0fa7382114c7b00d5b9.png" alt="cursor on a space" width="240"> <img src="../media/28/28ba7e6d6b03c31e500b7f07cc1c59acd1e23ef9932553330779fe7d72a8096c.png" alt="cursor on a space" width="240"> <img src="../media/19/19d94ac8866f3bbdab6b43828fa1af81c1e7f1c30795dea9012ca836b7bb2d1a.png" alt="cursor on A" width="240"> <img src="../media/19/19d94ac8866f3bbdab6b43828fa1af81c1e7f1c30795dea9012ca836b7bb2d1a.png" alt="cursor on A" width="240"> <img src="../media/28/28ba7e6d6b03c31e500b7f07cc1c59acd1e23ef9932553330779fe7d72a8096c.png" alt="cursor on A" width="240"> <img src="../media/19/19d94ac8866f3bbdab6b43828fa1af81c1e7f1c30795dea9012ca836b7bb2d1a.png" alt="cursor on A" width="240"> <img src="../media/19/19d94ac8866f3bbdab6b43828fa1af81c1e7f1c30795dea9012ca836b7bb2d1a.png" alt="cursor on A" width="240"> <img src="../media/28/28ba7e6d6b03c31e500b7f07cc1c59acd1e23ef9932553330779fe7d72a8096c.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/4e/4e7acdb9f2ff29177c5b8f9c128f755606566bd65ce9af9c08b81e8858f41baf.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/b0/b09e6ac716d6ee07c5ff0639640e376dda1d594710963a3d3e8c90df779bfde6.png" alt="cursor on a space" width="240"> <img src="../media/b0/b09e6ac716d6ee07c5ff0639640e376dda1d594710963a3d3e8c90df779bfde6.png" alt="cursor on a space" width="240"> <img src="../media/ff/ffe4b396f3d6658abc9addfbdbd44e7e7ab249a5f515a8c54eee9921457f9e4d.png" alt="cursor on a space" width="240"> <img src="../media/b0/b09e6ac716d6ee07c5ff0639640e376dda1d594710963a3d3e8c90df779bfde6.png" alt="cursor on a space" width="240"> <img src="../media/b0/b09e6ac716d6ee07c5ff0639640e376dda1d594710963a3d3e8c90df779bfde6.png" alt="cursor on a space" width="240"> <img src="../media/ff/ffe4b396f3d6658abc9addfbdbd44e7e7ab249a5f515a8c54eee9921457f9e4d.png" alt="cursor on a space" width="240"> <img src="../media/5e/5ef54db8386135d7cbe06d2ddf03d0db25a511316e7d1f93c392493e1376a267.png" alt="cursor on A" width="240"> <img src="../media/5e/5ef54db8386135d7cbe06d2ddf03d0db25a511316e7d1f93c392493e1376a267.png" alt="cursor on A" width="240"> <img src="../media/ff/ffe4b396f3d6658abc9addfbdbd44e7e7ab249a5f515a8c54eee9921457f9e4d.png" alt="cursor on A" width="240"> <img src="../media/5e/5ef54db8386135d7cbe06d2ddf03d0db25a511316e7d1f93c392493e1376a267.png" alt="cursor on A" width="240"> <img src="../media/5e/5ef54db8386135d7cbe06d2ddf03d0db25a511316e7d1f93c392493e1376a267.png" alt="cursor on A" width="240"> <img src="../media/ff/ffe4b396f3d6658abc9addfbdbd44e7e7ab249a5f515a8c54eee9921457f9e4d.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="before reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="before reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="after reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/26/26cfab2e6f35335a935562edc7403ed0de09483166bfc8630e1832567f527c2b.png" alt="after reading the screen" width="240"> <img src="../media/bb/bb3478fc2413d4c2240a29b00bd41c3843ec4fb2d9be3d70e542811168ff8394.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-honours-origin-mode/README.md)

<sub>`dec-vt100/cursor/cup-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-honours-origin-mode#relative-line` ✅, `dec-vt100/cursor/cup-honours-origin-mode#clamped-to-region` ✅, `dec-vt100/cursor/cup-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T023307Z-a1ec`, primary cold run of a paired acquisition, recorded 2026-12-21T02:33:07Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment e73f039c90183cffa587676273c1a03b5ce2f66b4a449a9c9d9292235c639888.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Genuine VT100 firmware (emulated) (test demo)](../media/b1/b1f6ad233404e80b24a5d8fb864d00221752798b7bb65e2be94b0d5040d599d1.png)

Screen measurements for test home-of-region <img src="../media/11/11959306f3033da79efb8a66d6dd22612cc7d992c6dc58b472d58460bbe94c97.png" alt="cursor on a space" width="240"> <img src="../media/11/11959306f3033da79efb8a66d6dd22612cc7d992c6dc58b472d58460bbe94c97.png" alt="cursor on a space" width="240"> <img src="../media/39/39034daf9451f01963936876c2c9fa5f5f60fdfd289593d459ab3c9255ee1765.png" alt="cursor on a space" width="240"> <img src="../media/11/11959306f3033da79efb8a66d6dd22612cc7d992c6dc58b472d58460bbe94c97.png" alt="cursor on a space" width="240"> <img src="../media/11/11959306f3033da79efb8a66d6dd22612cc7d992c6dc58b472d58460bbe94c97.png" alt="cursor on a space" width="240"> <img src="../media/39/39034daf9451f01963936876c2c9fa5f5f60fdfd289593d459ab3c9255ee1765.png" alt="cursor on a space" width="240"> <img src="../media/f3/f30bd4df3ed9a87b91675e47b5286eb5fe0abb0c26aae4e448aeb3c8d8f2c454.png" alt="cursor on A" width="240"> <img src="../media/f3/f30bd4df3ed9a87b91675e47b5286eb5fe0abb0c26aae4e448aeb3c8d8f2c454.png" alt="cursor on A" width="240"> <img src="../media/39/39034daf9451f01963936876c2c9fa5f5f60fdfd289593d459ab3c9255ee1765.png" alt="cursor on A" width="240"> <img src="../media/f3/f30bd4df3ed9a87b91675e47b5286eb5fe0abb0c26aae4e448aeb3c8d8f2c454.png" alt="cursor on A" width="240"> <img src="../media/f3/f30bd4df3ed9a87b91675e47b5286eb5fe0abb0c26aae4e448aeb3c8d8f2c454.png" alt="cursor on A" width="240"> <img src="../media/39/39034daf9451f01963936876c2c9fa5f5f60fdfd289593d459ab3c9255ee1765.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test after-relative-motion <img src="../media/d5/d568b87e886dd1f16bb1addb3987e1a3d789d47e832bcbcbba60945751afd66e.png" alt="cursor on a space" width="240"> <img src="../media/d5/d568b87e886dd1f16bb1addb3987e1a3d789d47e832bcbcbba60945751afd66e.png" alt="cursor on a space" width="240"> <img src="../media/df/df4fbf9b91c91a3429eee3128e1ede4d07eb482b9ecb0144692568ff84b79b56.png" alt="cursor on a space" width="240"> <img src="../media/d5/d568b87e886dd1f16bb1addb3987e1a3d789d47e832bcbcbba60945751afd66e.png" alt="cursor on a space" width="240"> <img src="../media/d5/d568b87e886dd1f16bb1addb3987e1a3d789d47e832bcbcbba60945751afd66e.png" alt="cursor on a space" width="240"> <img src="../media/df/df4fbf9b91c91a3429eee3128e1ede4d07eb482b9ecb0144692568ff84b79b56.png" alt="cursor on a space" width="240"> <img src="../media/1e/1efb58a655c073e371a3b2c288841572d7428850b0a9e4ec5a3409c64c516cb4.png" alt="cursor on A" width="240"> <img src="../media/1e/1efb58a655c073e371a3b2c288841572d7428850b0a9e4ec5a3409c64c516cb4.png" alt="cursor on A" width="240"> <img src="../media/df/df4fbf9b91c91a3429eee3128e1ede4d07eb482b9ecb0144692568ff84b79b56.png" alt="cursor on A" width="240"> <img src="../media/1e/1efb58a655c073e371a3b2c288841572d7428850b0a9e4ec5a3409c64c516cb4.png" alt="cursor on A" width="240"> <img src="../media/1e/1efb58a655c073e371a3b2c288841572d7428850b0a9e4ec5a3409c64c516cb4.png" alt="cursor on A" width="240"> <img src="../media/df/df4fbf9b91c91a3429eee3128e1ede4d07eb482b9ecb0144692568ff84b79b56.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/49/492ecca03f1ed63c38768590d39353763085ea8b396e2ba1e8c8012c89b9ac2b.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test after-margin-clamp <img src="../media/da/dad967ec59941acc38ba18e351b34e83c16439959b1f87607920a047ea3063fb.png" alt="cursor on a space" width="240"> <img src="../media/da/dad967ec59941acc38ba18e351b34e83c16439959b1f87607920a047ea3063fb.png" alt="cursor on a space" width="240"> <img src="../media/a1/a18c08818769a2b87e6fb3193f308fc3b063b226252312127fd7f944a904bc52.png" alt="cursor on a space" width="240"> <img src="../media/da/dad967ec59941acc38ba18e351b34e83c16439959b1f87607920a047ea3063fb.png" alt="cursor on a space" width="240"> <img src="../media/da/dad967ec59941acc38ba18e351b34e83c16439959b1f87607920a047ea3063fb.png" alt="cursor on a space" width="240"> <img src="../media/a1/a18c08818769a2b87e6fb3193f308fc3b063b226252312127fd7f944a904bc52.png" alt="cursor on a space" width="240"> <img src="../media/9a/9a5b1b0467aed8cce324f6df19a3e7ec3db3f9c3ee4d944461e46c6d1e84f813.png" alt="cursor on A" width="240"> <img src="../media/9a/9a5b1b0467aed8cce324f6df19a3e7ec3db3f9c3ee4d944461e46c6d1e84f813.png" alt="cursor on A" width="240"> <img src="../media/a1/a18c08818769a2b87e6fb3193f308fc3b063b226252312127fd7f944a904bc52.png" alt="cursor on A" width="240"> <img src="../media/9a/9a5b1b0467aed8cce324f6df19a3e7ec3db3f9c3ee4d944461e46c6d1e84f813.png" alt="cursor on A" width="240"> <img src="../media/9a/9a5b1b0467aed8cce324f6df19a3e7ec3db3f9c3ee4d944461e46c6d1e84f813.png" alt="cursor on A" width="240"> <img src="../media/a1/a18c08818769a2b87e6fb3193f308fc3b063b226252312127fd7f944a904bc52.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="before reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="before reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/e9/e954d822cbb7b30fc72bfe91a295fac4619a629cb566889c78dd8a10dd530838.png" alt="after reading the screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="after reading the screen" width="240">

Screen measurements for test demo <img src="../media/bb/bbd7e1753658aa27ebb10e52998c99a958b394927e16c1a7fb966044811a8f98.png" alt="cursor on a space" width="240"> <img src="../media/bb/bbd7e1753658aa27ebb10e52998c99a958b394927e16c1a7fb966044811a8f98.png" alt="cursor on a space" width="240"> <img src="../media/6d/6de7c49d19874926e4580d59a36e11fefb9014b88938f341f2b9ecf3dc26fdc3.png" alt="cursor on a space" width="240"> <img src="../media/bb/bbd7e1753658aa27ebb10e52998c99a958b394927e16c1a7fb966044811a8f98.png" alt="cursor on a space" width="240"> <img src="../media/bb/bbd7e1753658aa27ebb10e52998c99a958b394927e16c1a7fb966044811a8f98.png" alt="cursor on a space" width="240"> <img src="../media/6d/6de7c49d19874926e4580d59a36e11fefb9014b88938f341f2b9ecf3dc26fdc3.png" alt="cursor on a space" width="240"> <img src="../media/27/27359655a268271f132fdefb5daaa76feeb56514c55617024947e5c928049965.png" alt="cursor on A" width="240"> <img src="../media/27/27359655a268271f132fdefb5daaa76feeb56514c55617024947e5c928049965.png" alt="cursor on A" width="240"> <img src="../media/6d/6de7c49d19874926e4580d59a36e11fefb9014b88938f341f2b9ecf3dc26fdc3.png" alt="cursor on A" width="240"> <img src="../media/27/27359655a268271f132fdefb5daaa76feeb56514c55617024947e5c928049965.png" alt="cursor on A" width="240"> <img src="../media/27/27359655a268271f132fdefb5daaa76feeb56514c55617024947e5c928049965.png" alt="cursor on A" width="240"> <img src="../media/6d/6de7c49d19874926e4580d59a36e11fefb9014b88938f341f2b9ecf3dc26fdc3.png" alt="cursor on A" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/bb/bbebcfa2fdd33607a096d15dd1013b1654a0628d5e2590730d759b4bf53b1bee.png" alt="cleared screen" width="240"> <img src="../media/de/dec1c4977f988330a5440d5a4584e9ef8192452583b16c9d4b606132b31e19ec.png" alt="cleared screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="before reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="before reading the screen" width="240"> <img src="../media/c4/c48f83a7bb48049b750447147c595288f09243428c2b5b02f57158516b341055.png" alt="before reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="before reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="before reading the screen" width="240"> <img src="../media/c4/c48f83a7bb48049b750447147c595288f09243428c2b5b02f57158516b341055.png" alt="before reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="after reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="after reading the screen" width="240"> <img src="../media/c4/c48f83a7bb48049b750447147c595288f09243428c2b5b02f57158516b341055.png" alt="after reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="after reading the screen" width="240"> <img src="../media/ba/ba793ff72e6b43d2eaf02c91985d1ac941f7c02b3547443c8d6a370ec1d048cf.png" alt="after reading the screen" width="240"> <img src="../media/c4/c48f83a7bb48049b750447147c595288f09243428c2b5b02f57158516b341055.png" alt="after reading the screen" width="240">

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T023307Z-a1ec`, primary cold run of a paired acquisition, recorded 2026-12-21T02:33:07Z.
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

2 behaviours on this card rely on this one and were not scored: [Asking which terminal generation the terminal is imitating](#dec-vt320-reports-decrqss-reports-conformance-level), [Switching the terminal into its VT520 (level 5) mode](#dec-vt520-level-decscl-sixty-five-selects-level-five).

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/level/decscl-performs-soft-reset/README.md)

<sub>`dec-vt220/level/decscl-performs-soft-reset` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt220/level/decscl-performs-soft-reset#origin-mode` ❌, `dec-vt220/level/decscl-performs-soft-reset#margins` ❌, `dec-vt220/level/decscl-performs-soft-reset#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T011212Z-db7e`, single cold capture, recorded 2026-12-20T01:12:12Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.
- Note from test `dec-vt220/level/decscl-performs-soft-reset#origin-mode`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#margins`: reprobed after DECSCL: level 1
- Note from test `dec-vt220/level/decscl-performs-soft-reset#demo`: reprobed after DECSCL: level 1
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reports-da2-reply-shape"></a>

## ❌ Asking the terminal for its model number and version

Besides asking what kind of device the terminal is, a program can ask a second question: which model it is, which firmware version it runs and which options are fitted. The answer is a short coded reply with a few numbers, which programs use to work around known quirks of particular models.

**What you should see:** The terminal was asked for its model number and version. The line "Terminal answered:" shows its reply character by character: ESC \[ &gt;, at least two numbers separated by ; and a final c, like the example on the line "Correct answer:" (a VT220 sends 1 as its first number and three numbers in all; the version and options vary). "(no answer)", a reply without the &gt;, or one with fewer than two numbers, is a failure.

![Asking the terminal for its model number and version on Genuine VT100 firmware (emulated) (test demo)](../media/f6/f64f0131afffaf7170d22b3b7e6e3b920c3336eda340b08e6fc889cced33e262.png)

**What went wrong**

- Test *no-parameter*: expected an answer like `ESC [ > n ; n ; … c`; it answered `ESC [ ? 1 ; 0 c`
- Test *zero-parameter*: expected an answer like `ESC [ > n ; n ; … c`; it answered `ESC [ ? 1 ; 0 c`
- Test *demo*: expected an answer like `ESC [ > n ; n ; … c`; it answered `ESC [ ? 1 ; 0 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reports/da2-reply-shape/README.md)

<sub>`dec-vt220/reports/da2-reply-shape` · status Awaiting re-verification (recorded: verified) · tests `dec-vt220/reports/da2-reply-shape#no-parameter` ❌, `dec-vt220/reports/da2-reply-shape#zero-parameter` ❌, `dec-vt220/reports/da2-reply-shape#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T032213Z-d67d`, primary cold run of a paired acquisition, recorded 2026-12-23T03:22:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `84d470e8cabf289e3cfb30ad43b32f8d074c4263`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 9daaafa7344f9189f5b14a4493bee7d83522059511e7024c32532ff0d9ba8df8.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt320-reports-decrqss-reports-conformance-level"></a>

## ⏸️ Asking which terminal generation the terminal is imitating

A VT320 can behave like an older VT100 or as a full VT300-series terminal, and a program can switch between them. Asking which one is in force tells the program which features it can use right now, because the answer to "what kind of terminal are you" names only the newest generation the terminal is capable of.

**What you should see:** The terminal was switched to VT300 behaviour with 7-bit replies, then asked which level is in force. The line "Terminal answered:" must start with "DECRQSS "\\"p" answered "63;1\\"p"", like the correct answer above it: 63 is Level 3 and 1 means 7-bit replies (a "(flag …)" number after it is not part of this check). A different first number means the terminal reports another level; "answered nothing" or "(no answer)" means it did not report it.

*No screenshot was captured for this behaviour in this run.*

**Why this could not be scored**

It depends on [“Choosing a compatibility level also tidies up the terminal”](#dec-vt220-level-decscl-performs-soft-reset), which came out fail on this terminal, so its own checks could not be trusted and were not scored.

[Compare with the original](../../library/dec-vt320/reports/decrqss-reports-conformance-level/README.md)

<sub>`dec-vt320/reports/decrqss-reports-conformance-level` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt320/reports/decrqss-reports-conformance-level#level-three-seven-bit` ⏸️, `dec-vt320/reports/decrqss-reports-conformance-level#demo` ⏸️</sub>

<details><summary>About this capture</summary>

- Run `2026-12-20T011212Z-db7e`, single cold capture, recorded 2026-12-20T01:12:12Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.

</details>

<a id="dec-vt520-colour-decac-assigns-normal-text-colours"></a>

## ➖ Changing the colours of ordinary text (VT525)

The colour VT525 lets a program choose which two colours ordinary text uses, the letters and the background behind them, out of its sixteen colours. Text written afterwards without any colour of its own comes out in that pair, and a program can ask the terminal which pair is in force.

**What you should see:** Normal text was set to colour 3 (yellow) on colour 4 (blue) and the terminal was then asked for that setting. The line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "1;3;4,|" (a "flag" number after it does not matter), and the last line, written after the change, is yellow on blue. A terminal without the VT525 colour functions shows "answered nothing" and leaves the last line in its usual colours.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt520/colour/decac-assigns-normal-text-colours/README.md)

<sub>`dec-vt520/colour/decac-assigns-normal-text-colours` · status draft · tests `dec-vt520/colour/decac-assigns-normal-text-colours#normal-text` ➖, `dec-vt520/colour/decac-assigns-normal-text-colours#demo` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144737Z-3d78`, single session with resets between cases, recorded 2026-12-19T14:47:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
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

- Run `2026-12-19T144737Z-3d78`, single session with resets between cases, recorded 2026-12-19T14:47:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Note from test `dec-vt520/colour/decatc-assigns-attribute-colours#reverse`: detection: DA1 does not list feature 22
- Note from test `dec-vt520/colour/decatc-assigns-attribute-colours#demo`: detection: DA1 does not list feature 22

</details>

<a id="dec-vt520-cursor-decscusr-zero-selects-blinking-block"></a>

## ❔ Asking for the standard cursor shape

A program can choose how the cursor looks: a block or an underline, blinking or steady. Asking for style 0, or leaving the number out, must give the standard look of these terminals, a blinking block, so a program that changed the cursor can put it back the way it was when it exits.

**What you should see:** The cursor style was first set to a steady underline and then reset with the number 0. The terminal was asked which style is now in force: the line "Terminal answered:" must end like the "Correct answer:" line above it, with answered "1 q", where 1 means a blinking block (a "flag" number after it does not matter). The cursor sits as a block on the gap between the brackets at the end of the last text line; it flashes on and off in the animation. A terminal that treats 0 as something else answers another number, such as "2 q" for a steady block, and one that ignores the change still shows "4 q" and an underline cursor.

![Asking for the standard cursor shape on Genuine VT100 firmware (emulated) (test demo)](../media/e9/e959379a03019c97262124ab5eadafea4e5b18179e02bc6792102491e4af2e12.gif)

*Change seen during 4.0 seconds (target region).*

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *zero*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *no-parameter*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.
- Test *demo*: The terminal answered the delivery check. No setting report (DECRQSS) arrived before that answer.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/cursor/decscusr-zero-selects-blinking-block/README.md)

<sub>`dec-vt520/cursor/decscusr-zero-selects-blinking-block` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/cursor/decscusr-zero-selects-blinking-block#zero` ❔, `dec-vt520/cursor/decscusr-zero-selects-blinking-block#no-parameter` ❔, `dec-vt520/cursor/decscusr-zero-selects-blinking-block#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T190703Z-6546`, single cold capture, recorded 2026-12-19T19:07:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 6060471867d4b06b65b8725d434b01316f24b9305c0bbd2ec7f812847f75f86f.
- Note from test `dec-vt520/cursor/decscusr-zero-selects-blinking-block#zero`: DECRQSS not answered
- Note from test `dec-vt520/cursor/decscusr-zero-selects-blinking-block#no-parameter`: DECRQSS not answered
- Note from test `dec-vt520/cursor/decscusr-zero-selects-blinking-block#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-cursor-decscusr-selects-block-styles"></a>

## ❔ Choosing a block cursor, blinking or steady

A program can ask for the cursor to be a solid block that either blinks or stays lit. Editors use this to show which mode they are in, for example a block while moving around and something thinner while typing, and they rely on the terminal to keep the style they chose.

**What you should see:** The cursor is a block flashing on and off in the gap between the brackets on row 9. The terminal was switched from an underline to a blinking block, and "Terminal answered:" should report "1 q", matching "Correct answer:". A steady block or an underline is not the requested blinking block.

![Choosing a block cursor, blinking or steady on Genuine VT100 firmware (emulated) (test demo)](../media/58/580312db9c2a6ac5c03205e80d945cbf07c78c5eaffbe39efc4b00aeea3607a9.gif)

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

- Run `2026-12-19T190703Z-6546`, single cold capture, recorded 2026-12-19T19:07:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 6060471867d4b06b65b8725d434b01316f24b9305c0bbd2ec7f812847f75f86f.
- Note from test `dec-vt520/cursor/decscusr-selects-block-styles#blinking-block`: DECRQSS not answered
- Note from test `dec-vt520/cursor/decscusr-selects-block-styles#steady-block`: DECRQSS not answered
- Note from test `dec-vt520/cursor/decscusr-selects-block-styles#demo`: DECRQSS not answered
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-cursor-decscusr-selects-underline-styles"></a>

## ❔ Choosing an underline cursor, blinking or steady

Instead of a solid block, a program can ask for the cursor to be a thin line under the character position, blinking or steady. Editors commonly switch to it while text is being typed, so a terminal that ignores the request leaves the user unsure which mode they are in.

**What you should see:** The cursor is a thin underline flashing on and off in the gap between the brackets on row 10. The terminal was switched from a block to a blinking underline, and "Terminal answered:" should report "3 q", matching "Correct answer:". A steady line or a block is not the requested blinking underline.

![Choosing an underline cursor, blinking or steady on Genuine VT100 firmware (emulated) (test demo)](../media/41/413ac3a789b6539478b11fb5b8e361eb5f60f4c6d614a9be2fdbd2faf92ee06c.gif)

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

- Run `2026-12-19T190703Z-6546`, single cold capture, recorded 2026-12-19T19:07:03Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 6060471867d4b06b65b8725d434b01316f24b9305c0bbd2ec7f812847f75f86f.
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

- Run `2026-12-20T011212Z-db7e`, single cold capture, recorded 2026-12-20T01:12:12Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 047bd9fe7d32ebbd1b83d1ffcbee0707043306c53b2df6345c8ad573cb223c6c.

</details>

<a id="dec-vt520-modes-decncsm-keeps-screen-on-column-change"></a>

## ❌ Keeping the screen when switching between 80 and 132 columns

DEC terminals can switch between 80 and 132 characters per line, and normally wipe the screen when they do. A program can ask the terminal to keep what is on the screen during the switch, so that widening or narrowing the display does not lose the text the user was looking at.

**What you should see:** The whole top part of the screen, from the title down to the row of digit groups, was drawn before the terminal was switched to 132 columns and back to 80, and is still there. While the terminal was 132 columns wide the cursor was sent to the far right of row 1; the line "Terminal answered:" shows where it went and must match the "Correct answer: row 1, column 132" line above it, which proves the switch really happened. A terminal that wipes the screen on the switch shows only the answer line and the last sentence, drawn afterwards, on an otherwise empty screen.

*No screenshot was captured for this behaviour in this run.*

![Keeping the screen when switching between 80 and 132 columns on Genuine VT100 firmware (emulated) (test demo)](../media/0b/0baaf1ebbaf45c5a6a45a79292576af7757b745e9add8603006f957a8b77281b.png)

**What went wrong**

- Test *keeps-text*: expected row 3 to read “KEEP THIS LINE”; row 3 was blank
- Test *demo*: expected row 1 to read “Keeping the screen when switching between 80 and 132 columns”; row 1 was blank; expected row 8 to read “0123456789 0123456789 0123456789 0123456789 0123456789 0123456789 012345678”; row 8 was blank

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/modes/decncsm-keeps-screen-on-column-change/README.md)

<sub>`dec-vt520/modes/decncsm-keeps-screen-on-column-change` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/modes/decncsm-keeps-screen-on-column-change#keeps-text` ❌, `dec-vt520/modes/decncsm-keeps-screen-on-column-change#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-21T074525Z-3dff`, primary cold run of a paired acquisition, recorded 2026-12-21T07:45:25Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 155ac2c85ab201e5837bfe26c3e16bae9e880cd66617f5939a5922195ac7eeeb.
- Note from test `dec-vt520/modes/decncsm-keeps-screen-on-column-change#keeps-text`: Readback: screen grid
- Note from test `dec-vt520/modes/decncsm-keeps-screen-on-column-change#demo`: Readback: screen grid
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-rendering-decscusr-selects-visible-shape"></a>

## ❌ A block cursor and an underline cursor

Two pictures show the same cursor position between brackets. The first requests a steady block; the second requests a steady underline.

**What you should see:** In block, the blank between brackets on row 8 contains a filled cursor block. In underline, the same blank has only a thin underline. The bracket text does not change. Neither picture tests blinking.

![A block cursor and an underline cursor on Genuine VT100 firmware (emulated) (test demo)](../media/fd/fd46d865afbdef03d96500b3ba95b25c896d2d07b609734078d61377913ff693.png)

![A block cursor and an underline cursor on Genuine VT100 firmware (emulated) (test demo)](../media/3d/3dce19e38c075933ddd58da9eed48d3521c573d5488ad9ba64b6143dc2e96c69.png)

![A block cursor and an underline cursor on Genuine VT100 firmware (emulated) (test scored)](../media/fd/fd46d865afbdef03d96500b3ba95b25c896d2d07b609734078d61377913ff693.png)

![A block cursor and an underline cursor on Genuine VT100 firmware (emulated) (test scored)](../media/3d/3dce19e38c075933ddd58da9eed48d3521c573d5488ad9ba64b6143dc2e96c69.png)

**What went wrong**

- Test *demo*: Each shape request printed its final q. Both letters match the VT100 character chart and the cursor is a block after the second letter. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Test *scored*: Each shape request printed its final q. Both letters match the VT100 character chart and the cursor is a block after the second letter. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.

ttest measured the pixels in each picture. Two independent launches gave identical pixels for each capture.

[Compare with the original](../../library/dec-vt520/rendering/decscusr-selects-visible-shape/README.md)

<sub>`dec-vt520/rendering/decscusr-selects-visible-shape` · status draft · tests `dec-vt520/rendering/decscusr-selects-visible-shape#demo` ❌, `dec-vt520/rendering/decscusr-selects-visible-shape#scored` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T095513Z-4710`, primary cold run of a paired acquisition, recorded 2026-12-23T09:55:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eac84a737ec9e659268c8cad148b1428e9f4243c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment d3bbc7c8f3e9e2a599b3d79ed53448e6d73d8fde6f174e40f4a87470b75f6ec2.
- Note from test `dec-vt520/rendering/decscusr-selects-visible-shape#demo`: Each shape request printed its final q. Both letters match the VT100 character chart and the cursor is a block after the second letter. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
- Note from test `dec-vt520/rendering/decscusr-selects-visible-shape#scored`: Each shape request printed its final q. Both letters match the VT100 character chart and the cursor is a block after the second letter. The VT100 comparison checks the ten active scans of each cell and verifies every blank scan line between them.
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

![Choosing which terminal model to identify as on Genuine VT100 firmware (emulated) (test demo)](../media/93/9357050fbe6af3eebebea38b405a78c9a69454bc6fe80848a0e8229a80bce618.png)

**What went wrong**

- Test *vt102-id*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 1 ; 0 c`
- Test *vt220-id*: expected an answer like `ESC [ ? 6 2 ; … c`; it answered `ESC [ ? 1 ; 0 c`
- Test *vt520-id*: expected an answer like `ESC [ ? 6 5 ; … c`; it answered `ESC [ ? 1 ; 0 c`
- Test *demo*: expected an answer like `ESC [ ? 6 c`; it answered `ESC [ ? 1 ; 0 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/reports/dectid-selects-primary-da-answer/README.md)

<sub>`dec-vt520/reports/dectid-selects-primary-da-answer` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/reports/dectid-selects-primary-da-answer#vt102-id` ❌, `dec-vt520/reports/dectid-selects-primary-da-answer#vt220-id` ❌, `dec-vt520/reports/dectid-selects-primary-da-answer#vt520-id` ❌, `dec-vt520/reports/dectid-selects-primary-da-answer#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T144737Z-3d78`, single session with resets between cases, recorded 2026-12-19T14:47:37Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment cc6a1b08272563af4858acc80ef2a1966cb6db0748458cb0219405fcd734c07e.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-reports-da2-identifies-vt520"></a>

## ❌ Telling programs it is a VT520 when asked for model details

Besides the basic identification, a program can ask DEC terminals for a second, more detailed one: the exact model, its firmware version and the keyboard attached. The VT520 has its own model number in that answer, so programs can tell it from a VT420 or VT510.

**What you should see:** The terminal was asked for its model, firmware version and keyboard. The line "Terminal answered:" must start ESC \[ &gt; 6 4 (or 6 5 for the colour VT525), followed by the firmware version, then 0 or 1 for the keyboard and a final c, as the "Correct answer:" line above it describes. Another model number, such as 4 1 for a VT420 or 6 1 for a VT510, or no answer, means the terminal is not identifying as a VT520.

![Telling programs it is a VT520 when asked for model details on Genuine VT100 firmware (emulated) (test demo)](../media/f0/f0f267af1817e5ba893d73b3c435aa0be57b29eab7dae8fd6ee035257778df2a.png)

**What went wrong**

- Test *da2*: expected an answer like `ESC [ > (6 4 or 6 5) ; n ; (0 or 1) c`; it answered `ESC [ ? 1 ; 0 c`
- Test *demo*: expected an answer like `ESC [ > (6 4 or 6 5) ; n ; (0 or 1) c`; it answered `ESC [ ? 1 ; 0 c`

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/reports/da2-identifies-vt520/README.md)

<sub>`dec-vt520/reports/da2-identifies-vt520` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/reports/da2-identifies-vt520#da2` ❌, `dec-vt520/reports/da2-identifies-vt520#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-23T032213Z-d67d`, primary cold run of a paired acquisition, recorded 2026-12-23T03:22:13Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `84d470e8cabf289e3cfb30ad43b32f8d074c4263`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 9daaafa7344f9189f5b14a4493bee7d83522059511e7024c32532ff0d9ba8df8.
- Note from test `dec-vt520/reports/da2-identifies-vt520#da2`: The secondary identification request returned the primary identity before the cursor reply.
- Note from test `dec-vt520/reports/da2-identifies-vt520#demo`: The secondary identification request returned the primary identity before the cursor reply.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt520-tabs-decst8c-sets-stops-every-eight-columns"></a>

## ❌ Resetting tab stops to every 8 columns in one step

Tab stops are the columns the cursor jumps to when a tab character arrives. Programs that moved them can put back the usual layout, a stop every 8 columns, with one request instead of clearing them and setting each stop again, and anything that relies on tabs lining up depends on the old stops being gone afterwards.

**What you should see:** Row 6 shows the letters A to I in columns 9, 17, 25 and so on up to 73, each covering one of the dots drawn there first; each letter was written after a tab. The ^ marks on row 7 sit under columns 5 and 30, where stops had been set before the reset: nothing is written above them. A terminal that ignores the reset leaves dots uncovered and puts letters above the ^ marks or bunched elsewhere on the row.

![Resetting tab stops to every 8 columns in one step on Genuine VT100 firmware (emulated) (test demo)](../media/4e/4e67d5b3ab59764b6692cfb1a3f136fdc10865eb4a1c043c9dbb78fe4cbb85f1.png)

*No screenshot was captured for this behaviour in this run.*

**What went wrong**

- Test *demo*: expected the terminal to report the cursor at row 6, column 74; it reported row 8, column 6
- Test *tab-walk*: expected the terminal to report the cursor at row 1, column 9; it reported row 1, column 5
- Test *stop-report*: expected the terminal to report the cursor at row 1, column 73; it reported row 1, column 80

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt520/tabs/decst8c-sets-stops-every-eight-columns/README.md)

<sub>`dec-vt520/tabs/decst8c-sets-stops-every-eight-columns` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#demo` ❌, `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#tab-walk` ❌, `dec-vt520/tabs/decst8c-sets-stops-every-eight-columns#stop-report` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T153935Z-093e`, single session with resets between cases, recorded 2026-12-19T15:39:35Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment bd46909e35ece1e915d032a364eb6093665d9b14c191c0115c28df217917f4b6.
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
| dec-vt520 | 36.4% (4/11) | 68.8% (11/16) | 18 | 4 | 7 | 0 | 0 | 5 | 2 | 0 |
| dec-vt520 (own) | — (0/5, n<10) | 55.6% (5/9) | 11 | 0 | 5 | 0 | 0 | 4 | 2 | 0 |
| dec-vt320 (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| dec-vt220 (own) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

**Measured set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (4/4, n<10) | 100% (4/4) | 4 | 4 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | — (0/2, n<10) | 100% (2/2) | 2 | 0 | 2 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | — (0/4, n<10) | 57.1% (4/7) | 7 | 0 | 4 | 0 | 0 | 3 | 0 | 0 |
| L5 dec-vt520 (not claimed on the wire) | — (0/1, n<10) | 50% (1/2) | 4 | 0 | 1 | 0 | 0 | 1 | 2 | 0 |
| cumulative L1–L5 | 36.4% (4/11) | 68.8% (11/16) | 18 | 4 | 7 | 0 | 0 | 5 | 2 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt520 | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt520 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

**Verified-only set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L3 dec-vt320 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L4 dec-vt420 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L5 dec-vt520 (not claimed on the wire) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L5 | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-23T095513Z-4710`: primary cold run of a paired acquisition · no level limit · 1 behaviour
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
- Run `2026-12-23T032213Z-d67d`: primary cold run of a paired acquisition · no level limit · 2 behaviours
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
- Run `2026-12-21T074525Z-3dff`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- Run `2026-12-21T023307Z-a1ec`: primary cold run of a paired acquisition · no level limit · 3 behaviours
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
- Run `2026-12-20T011212Z-db7e`: single cold capture · no level limit · 3 behaviours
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
- Run `2026-12-19T190703Z-6546`: single cold capture · no level limit · 3 behaviours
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
- Run `2026-12-19T153935Z-093e`: single session with resets between cases · no level limit · 1 behaviour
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
- Run `2026-12-19T144737Z-3d78`: single session with resets between cases · no level limit · 4 behaviours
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

</details>
