# How Genuine VT100 firmware (emulated) did against DEC VT100 (strict; AVO optional)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

This run recorded outcomes for 4 behaviours: 4 pass.

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `dec-vt100`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set. |
| ✅ pass | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. |
| ✅ pass | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/4/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T002631Z-cdc9`, whole run, recorded 2026-11-24T00:26:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eebb278b8f2da78d7855d215a251df666511e46c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5dff0bbdc5a6c41620e45d5e6601b2ce24e37602f3d961c58c9b2fa3089656ea.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ✅ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s0-1.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s0-2.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s1-2.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s1-3.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s2-2.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s2-3.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated), enlarged (test line-pieces)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s0-1.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s0-2.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s1-2.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s1-3.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s2-2.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s2-3.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated), enlarged (test ascii-unaffected)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test line-pieces: before the test <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s0-3.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s1-1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s2-1.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test ascii-unaffected: before the test <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s0-3.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s1-1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s2-1.png" alt="Whole screen with the reference characters added" width="240">.

- Test *line-pieces*: The cells the test wrote look exactly like this terminal's own ┘┐┌└┼─├┤┴┬│, pixel for pixel, and not like its jklmnqtuvwx. The ┘┐┌└┼─├┤┴┬│ was also checked against the pinned font.
- Test *ascii-unaffected*: The cells the test wrote look exactly like this terminal's own ABC, pixel for pixel. The ABC was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status verified-provisional · tests `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ✅, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T002631Z-cdc9`, whole run, recorded 2026-11-24T00:26:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eebb278b8f2da78d7855d215a251df666511e46c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5dff0bbdc5a6c41620e45d5e6601b2ce24e37602f3d961c58c9b2fa3089656ea.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: (:route :glyph)
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: (:route :glyph)

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ✅ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "Price: £5" followed by "(ABC unchanged)": the line was written with the British set selected, using # for the pound sign. When the set is not supported, it reads "Price: #5".

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0-1.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0-2.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0-3.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s1-2.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s1-3.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2-2.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2-3.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2-4.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2-5.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated), enlarged (test pound)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test pound: before the test <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0-4.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s1-1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/7/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2-1.png" alt="Whole screen with the reference characters added" width="240">.

- Test *pound*: The cells the test wrote look exactly like this terminal's own £1£, pixel for pixel, and not like its #1#. The £1£ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status verified-provisional · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T002631Z-cdc9`, whole run, recorded 2026-11-24T00:26:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eebb278b8f2da78d7855d215a251df666511e46c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5dff0bbdc5a6c41620e45d5e6601b2ce24e37602f3d961c58c9b2fa3089656ea.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: (:route :glyph)

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ✅ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/8/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s0-1.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/8/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s0-2.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/8/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s1-2.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/8/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s1-3.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/8/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s2-2.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/8/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s2-3.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated), enlarged (test restores-line-drawing)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/8/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/9/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s0-1.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/9/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s0-2.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/9/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s1-2.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/9/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s1-3.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/9/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s2-2.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/9/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s2-3.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated), enlarged (test restores-ascii)](run.lisp.evidence/2026-11-24T002631Z-cdc9/1/9/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test restores-line-drawing: before the test <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/8/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s0-3.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/8/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s1-1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/8/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s2-1.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test restores-ascii: before the test <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/9/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s0-3.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/9/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s1-1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-24T002631Z-cdc9/1/9/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s2-1.png" alt="Whole screen with the reference characters added" width="240">.

- Test *restores-line-drawing*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.
- Test *restores-ascii*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status verified-provisional · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-24T002631Z-cdc9`, whole run, recorded 2026-11-24T00:26:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eebb278b8f2da78d7855d215a251df666511e46c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5dff0bbdc5a6c41620e45d5e6601b2ce24e37602f3d961c58c9b2fa3089656ea.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: (:route :glyph)
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: (:route :glyph)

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
| dec-vt100 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (3/3, n<10) | 100% (3/3) | 3 | 3 | 0 | 0 | 0 | 0 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?1;0c` |
| secondary device attributes (DA2) | — |
| version (XTVERSION) | — |
| screen size | 24 rows × 80 columns, found by jumping to the far corner and asking where the cursor is |
| DEC level claimed on the wire | Level 1 |
| mode report (DECRQM) | `:unanswered` |
| setting report (DECRQSS) | `:unanswered` |
| cursor and tab-stop report (DECRQPSR) | `:unanswered` |
| xterm policy (OSC 60/61) | `nil` |
| screen checksum (DECRQCRA) | `:unanswered` |

<details><summary>About this capture</summary>

- Run `2026-11-24T002631Z-cdc9`, whole run, recorded 2026-11-24T00:26:31Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `eebb278b8f2da78d7855d215a251df666511e46c`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5dff0bbdc5a6c41620e45d5e6601b2ce24e37602f3d961c58c9b2fa3089656ea.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
