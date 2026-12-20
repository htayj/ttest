# How Ghostty GUI in an isolated X11 window did against xterm, the terminal (default VT420 personality plus its own extensions)

Ghostty GUI running on a private display with a fixed font and a fresh configuration. Screenshots show this application's own output; they are not borrowed from another terminal.

The newest results recorded outcomes for 4 behaviours: 2 pass, 2 not-applicable.

<sub>Verification of the rules themselves: 1 verified; 1 awaiting re-verification; 2 draft.</sub>

<sub>ttest scorecard · terminal `ghostty` 1.4.0 · standard `xterm-terminal`</sub>

Scope: cross-check only; this terminal does not declare this claim.

This card covers 4 of the 273 behaviours in [xterm, the terminal (default VT420 personality plus its own extensions)](../../library/made-of.md#xterm-terminal) that can be scored. One more behaviour there has a disputed or unsettled rule and is never scored. The other 266 have not been run on Ghostty GUI in an isolated X11 window for this card. 3 cannot be run on this route: [Arrow keys switch their reports](../../library/dec-vt100/keyboard/decckm-selects-cursor-encoding/README.md), [The keypad can send application reports](../../library/dec-vt100/keyboard/deckpam-selects-application-keypad/README.md), [The keypad returns to numbers](../../library/dec-vt100/keyboard/deckpnm-restores-numeric-keypad/README.md) (The X11 test setup can send a key press but cannot confirm that Ghostty received it). Excluded from passed/total.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ➖ not-applicable | [Turning to the next page of the terminal's memory](#dec-vt420-pages-np-moves-to-home-of-next-page) | A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. |
| ➖ not-applicable | [Turning back to the previous page of the terminal's memory](#dec-vt420-pages-pp-moves-to-home-of-preceding-page) | A VT420 keeps several pages of text in its memory. |
| ✅ pass | [Asking where the cursor is, including the page](#dec-vt420-reports-decxcpr-reports-page) | Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Ghostty GUI in an isolated X11 window (test demo)](../media/99/99ecbb657ac20384821042946b7ef8032293ce715eb0832bf3e839800e3b342a.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status verified · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183913Z-d61f`, single session with resets between cases, recorded 2026-12-19T18:39:13Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7700e97bc6e2d176740971c7fcdd5e745918e0067ea27731d7c9647dbf7e7bb1.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt420-pages-np-moves-to-home-of-next-page"></a>

## ➖ Turning to the next page of the terminal's memory

A VT420 keeps several screens' worth of text, called pages, in its memory, and a program can turn to the next page much like turning the page of a book: the cursor goes to the top-left corner of a fresh page and the previous page is kept for later. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows a page with just the line "Page 2: the terminal turned to a new, empty page." at the top. The explanation written on page 1 is no longer on the screen. If the terminal has no pages, that line is written over the top of the explanation instead, which stays visible.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt420/pages/np-moves-to-home-of-next-page/README.md)

<sub>`dec-vt420/pages/np-moves-to-home-of-next-page` · status draft · tests `dec-vt420/pages/np-moves-to-home-of-next-page#home-of-next-page` ➖, `dec-vt420/pages/np-moves-to-home-of-next-page#demo` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183913Z-d61f`, single session with resets between cases, recorded 2026-12-19T18:39:13Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7700e97bc6e2d176740971c7fcdd5e745918e0067ea27731d7c9647dbf7e7bb1.
- Note from test `dec-vt420/pages/np-moves-to-home-of-next-page#home-of-next-page`: detection: DECRQM says ?64 is not recognised (0)
- Note from test `dec-vt420/pages/np-moves-to-home-of-next-page#demo`: detection: DECRQM says ?64 is not recognised (0)

</details>

<a id="dec-vt420-pages-pp-moves-to-home-of-preceding-page"></a>

## ➖ Turning back to the previous page of the terminal's memory

A VT420 keeps several pages of text in its memory. After turning forward, a program can turn back to the previous page, finding its text as it left it, with the cursor in the top-left corner. Only terminals with page memory can do this, so it is optional.

**What you should see:** The screen shows page 1 again: the title and the explanation written there, with the line "Back on page 1" on row 10. Page 2 was used in between and its text, "This is page 2", is not on the screen. If the terminal has no pages, both texts are mixed on one screen.

*No screenshot was captured for this behaviour in this run.*

[Compare with the original](../../library/dec-vt420/pages/pp-moves-to-home-of-preceding-page/README.md)

<sub>`dec-vt420/pages/pp-moves-to-home-of-preceding-page` · status draft · tests `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page` ➖, `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo` ➖</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183913Z-d61f`, single session with resets between cases, recorded 2026-12-19T18:39:13Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7700e97bc6e2d176740971c7fcdd5e745918e0067ea27731d7c9647dbf7e7bb1.
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#home-of-preceding-page`: detection: DECRQM says ?64 is not recognised (0)
- Note from test `dec-vt420/pages/pp-moves-to-home-of-preceding-page#demo`: detection: DECRQM says ?64 is not recognised (0)

</details>

<a id="dec-vt420-reports-decxcpr-reports-page"></a>

## ✅ Asking where the cursor is, including the page

Besides the ordinary question "where is the cursor?", a VT420 answers an extended form whose reply also names the page the cursor is on, for terminals that keep several pages in memory.

**What you should see:** The cursor was placed on row 5, column 10, and the terminal was asked for its extended position report. The line "Terminal answered:" must match the line "Correct answer:" above it, ESC \[ ? 5 ; 1 0 ; 1 R: row 5, column 10, page 1. A reply without the page number, or without the question mark, means the terminal sends a different form of the report.

![Asking where the cursor is, including the page on Ghostty GUI in an isolated X11 window (test demo)](../media/b2/b23a6fad38d7299f15e37e3cea5e81b41627835a3d1810aa6dfeed6737be64cf.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt420/reports/decxcpr-reports-page/README.md)

<sub>`dec-vt420/reports/decxcpr-reports-page` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt420/reports/decxcpr-reports-page#position-and-page` ✅, `dec-vt420/reports/decxcpr-reports-page#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-19T183913Z-d61f`, single session with resets between cases, recorded 2026-12-19T18:39:13Z.
- Terminal `ghostty 1.4.0` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `5c69906dee7a46bd396b7579b9741f920ba12345`
- Capture: GHOSTTY; 12 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 0 0 800 456; environment 7700e97bc6e2d176740971c7fcdd5e745918e0067ea27731d7c9647dbf7e7bb1.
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
| xterm-terminal | — (2/2, n<10) | 100% (2/2) | 4 | 2 | 0 | 0 | 0 | 0 | 2 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt420 (own) | — (1/1, n<10) | 100% (1/1) | 3 | 1 | 0 | 0 | 0 | 0 | 2 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| xterm-terminal | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |
| xterm-terminal (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Where these results come from

Each case uses its latest compatible result. A behaviour can combine cases from several captures. The terminal settings, readback method and DEC level limit for each capture are listed below.

<details><summary>About these captures</summary>

- Run `2026-12-19T183913Z-d61f`: single session with resets between cases · no level limit · 4 behaviours
- device attributes (DA1): `?62;22;52c`
- secondary device attributes (DA2): `>1;10;0c`
- version (XTVERSION): `ghostty 1.4.0`
- screen size: 24 rows × 80 columns, found by asking the window size
- DEC level claimed on the wire: Level 2
- mode report (DECRQM): `:answered`
- setting report (DECRQSS): `:answered`
- cursor and tab-stop report (DECRQPSR): `:unanswered`
- xterm policy (OSC 60/61): `nil`
- screen checksum (DECRQCRA): `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)`
- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.

</details>
