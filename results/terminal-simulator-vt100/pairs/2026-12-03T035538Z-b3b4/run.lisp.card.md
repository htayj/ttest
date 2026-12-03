# How Genuine VT100 firmware (emulated) did against DEC VT100 (strict; AVO optional)

terminal-simulator running DEC's original VT100 firmware on an emulated VT100 board, a base VT100 without the Advanced Video Option. It is an emulator, not the physical terminal, and its picture comes through a CRT effect, so it is slightly curved and glows. ttest uses it only as the original to compare with, never scores it as a product.

This run recorded outcomes for 10 behaviours: 10 pass.

<sub>Verification of the rules themselves: 9 awaiting re-verification; 1 draft.</sub>

<sub>ttest scorecard · terminal `terminal-simulator-vt100` 0-unstable-2024-03-03 · standard `dec-vt100`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set. |
| ✅ pass | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. |
| ✅ pass | [A zero row or column in a cursor jump means 1](#dec-vt100-cursor-cup-zero-parameter-means-one) | DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. |
| ✅ pass | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |
| ✅ pass | [Cursor reports inside a scrolling region (origin mode)](#dec-vt100-reports-cpr-honours-origin-mode) | With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. |
| ✅ pass | [Identifying as a VT100](#dec-vt100-reports-da1-vt100-parameters) | Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. |
| ✅ pass | [Asking the terminal for its line settings](#dec-vt100-reports-decreqtparm-reply-shape) | A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. |
| ✅ pass | [Setting a scrolling region sends the cursor home](#dec-vt100-scroll-decstbm-homes-cursor) | A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. |
| ✅ pass | [Setting a scrolling region with origin mode on sends the cursor to the top of the region](#dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode) | Origin mode makes the screen act as if it started at the top of the scrolling region. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/4/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, whole run, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ✅ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s0-1.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s0-2.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s1-1.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s1-3.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s2-1.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test line-pieces)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s2-3.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated), enlarged (test line-pieces)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s0-1.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s0-2.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s1-1.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s1-3.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s2-1.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test ascii-unaffected)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s2-3.png)

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated), enlarged (test ascii-unaffected)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Drawing boxes with the line-drawing characters on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/7/captures/dec-vt100-charset-special-graphics-draws-lines--demo.png)

Whole-screen captures for test line-pieces: before the test <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s0-3.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s1-2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/5/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s2-2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test ascii-unaffected: before the test <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s0-3.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s1-2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/6/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s2-2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *line-pieces*: The cells the test wrote look exactly like this terminal's own ┘┐┌└┼─├┤┴┬│, pixel for pixel, and not like its jklmnqtuvwx. The ┘┐┌└┼─├┤┴┬│ was also checked against the pinned font.
- Test *ascii-unaffected*: The cells the test wrote look exactly like this terminal's own ABC, pixel for pixel. The ABC was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ✅, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ✅, `dec-vt100/charset/special-graphics-draws-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, whole run, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: Readback: glyph comparison
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: Readback: glyph comparison
- Note from test `dec-vt100/charset/special-graphics-draws-lines#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ✅ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0-1.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0-2.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s1-1.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s1-3.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2-1.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test pound)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2-3.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated), enlarged (test pound)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s1-2.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s0-1.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s0-2.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s1-1.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s1-3.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s2-1.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s2-3.png)

![The British character set shows a pound sign for # on Genuine VT100 firmware (emulated), enlarged (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test pound: before the test <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0-3.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s1-2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/8/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2-2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s0-3.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s1-2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/9/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s2-2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *pound*: The cells the test wrote look exactly like this terminal's own £1£, pixel for pixel, and not like its #1#. The £1£ was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own £1ABC, pixel for pixel, and not like its #1ABC. The £1ABC was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ✅, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, whole run, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: Readback: glyph comparison
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: Readback: glyph comparison

</details>

<a id="dec-vt100-cursor-cup-zero-parameter-means-one"></a>

## ✅ A zero row or column in a cursor jump means 1

DEC terminals read a 0 in a cursor jump as 1, so row 0 is the top row and column 0 the first column. The first edition of the ECMA-48 standard said the same and later editions dropped the rule, but software written for DEC terminals still sends 0 and expects this.

**What you should see:** On the top row the letters A and B sit in columns 1 and 6, each covering the dot that marked its place, and the letter C sits at the start of row 10, covering its dot. A legend explains each jump, and the line "Letters that land here missed their jump:" has nothing after the colon. When 0 is not taken as 1, a dot stays visible and its letter turns up somewhere else, often after that line.

![A zero row or column in a cursor jump means 1 on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/13/captures/dec-vt100-cursor-cup-zero-parameter-means-one--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/cursor/cup-zero-parameter-means-one/README.md)

<sub>`dec-vt100/cursor/cup-zero-parameter-means-one` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/cursor/cup-zero-parameter-means-one#both-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#line-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#column-zero` ✅, `dec-vt100/cursor/cup-zero-parameter-means-one#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, whole run, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ✅ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/14/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s0-1.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/14/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s0-2.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/14/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s1-1.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/14/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s1-3.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/14/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s2-1.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-line-drawing)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/14/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s2-3.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated), enlarged (test restores-line-drawing)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/14/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/15/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s0-1.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/15/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s0-2.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/15/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s1-1.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/15/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s1-3.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/15/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s2-1.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated) (test restores-ascii)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/15/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s2-3.png)

![Saving and restoring the character set on Genuine VT100 firmware (emulated), enlarged (test restores-ascii)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/15/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test restores-line-drawing: before the test <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/14/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s0-3.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/14/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s1-2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/14/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s2-2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test restores-ascii: before the test <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/15/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s0-3.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/15/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s1-2.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-12-03T035538Z-b3b4/1/15/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s2-2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *restores-line-drawing*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.
- Test *restores-ascii*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, whole run, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: Readback: glyph comparison
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: Readback: glyph comparison

</details>

<a id="dec-vt100-reports-cpr-honours-origin-mode"></a>

## ✅ Cursor reports inside a scrolling region (origin mode)

With origin mode on, the terminal reports the cursor's row counted from the top of the scrolling region, not from the top of the screen, the same way cursor jumps are counted in that mode. A program working inside the region gets the position back in the terms it used to move there.

**What you should see:** Two bars of = mark the scrolling region, rows 5 to 10, and the cursor was moved into the gap of the brackets on row 7 before the terminal was asked where it is. The line "Terminal answered:" matches the line above it, "Correct answer: ESC \[ 3 ; 4 R": row 3 counted from the top of the region, column 4. A terminal that counts from the top of the screen shows ESC \[ 7 ; 4 R instead.

![Cursor reports inside a scrolling region (origin mode) on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/27/captures/dec-vt100-reports-cpr-honours-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/cpr-honours-origin-mode/README.md)

<sub>`dec-vt100/reports/cpr-honours-origin-mode` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/cpr-honours-origin-mode#home-of-region` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion` ✅, `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp` ✅, `dec-vt100/reports/cpr-honours-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, whole run, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#home-of-region`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-relative-motion`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#after-margin-clamp`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/reports/cpr-honours-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-da1-vt100-parameters"></a>

## ✅ Identifying as a VT100

Asked what kind of device it is, a VT100 answers with the code for a VT100 followed by its options: 0 for none, 2 for the Advanced Video Option, an add-on board that gives more character styles. Programs written for DEC terminals read this answer to decide which features they can use.

**What you should see:** The terminal was asked what kind of device it is. The line "Terminal answered:" shows ESC \[ ? 1 ; 0 c (a VT100 without options) or ESC \[ ? 1 ; 2 c (a VT100 with the Advanced Video Option), matching one of the two correct answers printed below it. Any other code means the terminal is not identifying as a plain VT100 or one with the Advanced Video Option (the VT100 has other option codes, for its processor and graphics options, but this standard does not accept them).

![Identifying as a VT100 on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/17/captures/dec-vt100-reports-da1-vt100-parameters--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/da1-vt100-parameters/README.md)

<sub>`dec-vt100/reports/da1-vt100-parameters` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/da1-vt100-parameters#da1` ✅, `dec-vt100/reports/da1-vt100-parameters#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, whole run, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-reports-decreqtparm-reply-shape"></a>

## ✅ Asking the terminal for its line settings

A program can ask a VT100 for its serial-line settings, such as parity, bits per character and line speeds, and the terminal answers with a coded report. Old communication programs used it; the answer's first number says whether the terminal may also send the report on its own.

**What you should see:** The terminal was asked for its line settings twice. Each "Terminal answered:" line shows ESC \[ followed by seven numbers separated by ; and a final x: the first answer starts with 2 and the second with 3, and both have 1 in the sixth place. "(no answer)" or a different shape means the request is not supported.

![Asking the terminal for its line settings on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/21/captures/dec-vt100-reports-decreqtparm-reply-shape--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/reports/decreqtparm-reply-shape/README.md)

<sub>`dec-vt100/reports/decreqtparm-reply-shape` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/reports/decreqtparm-reply-shape#unsolicited-allowed` ✅, `dec-vt100/reports/decreqtparm-reply-shape#no-parameter` ✅, `dec-vt100/reports/decreqtparm-reply-shape#on-request-only` ✅, `dec-vt100/reports/decreqtparm-reply-shape#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, whole run, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor"></a>

## ✅ Setting a scrolling region sends the cursor home

A program can set aside a band of rows as a scrolling region, so that only those rows move when text scrolls. Setting the region also puts the cursor back at the top-left corner, so the program always knows where the cursor is afterwards.

**What you should see:** The letter H covers the dot at the very start of the top row, just before the title: it was written right after a scrolling region was set while the cursor was near the bottom-right corner. Two bars of = mark the region, rows 5 to 10. When setting a region leaves the cursor where it was, H appears near the bottom of the screen and the dot stays visible.

![Setting a scrolling region sends the cursor home on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/23/captures/dec-vt100-scroll-decstbm-homes-cursor--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor` · status Awaiting re-verification (recorded: verified) · tests `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset` ✅, `dec-vt100/scroll/decstbm-homes-cursor#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, whole run, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#origin-mode-reset`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/decstbm-homes-cursor#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode"></a>

## ✅ Setting a scrolling region with origin mode on sends the cursor to the top of the region

Origin mode makes the screen act as if it started at the top of the scrolling region. Setting the region while it is on puts the cursor at the top-left of the region, and the terminal's cursor report then counts rows from the top of the region, so the cursor reads as row 1, column 1 even though it sits on a lower row of the screen.

**What you should see:** Two bars of = mark a region, rows 5 to 10. The letter O covers the dot at the start of row 5, the first row of the region: it was written right after the region was set with origin mode on while the cursor was near the bottom-right corner. When setting a region leaves the cursor where it was, or homes it to the top of the screen, O appears elsewhere and the dot stays visible.

![Setting a scrolling region with origin mode on sends the cursor to the top of the region on Genuine VT100 firmware (emulated) (test demo)](run.lisp.evidence/2026-12-03T035538Z-b3b4/1/29/captures/dec-vt100-scroll-decstbm-homes-cursor-in-origin-mode--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode/README.md)

<sub>`dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode` · status draft · tests `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set` ✅, `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-12-03T035538Z-b3b4`, whole run, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#origin-mode-set`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
- Note from test `dec-vt100/scroll/decstbm-homes-cursor-in-origin-mode#demo`: grid assertions skipped: no route: needs one of :grid, :checksum (the backend has no grid readback)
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
| dec-vt100 | 100% (10/10) | 100% (10/10) | 10 | 10 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — (9/9, n<10) | 100% (9/9) | 9 | 9 | 0 | 0 | 0 | 0 | 0 | 0 |
| ecma-48 (own) | — (1/1, n<10) | 100% (1/1) | 1 | 1 | 0 | 0 | 0 | 0 | 0 | 0 |

### Verified-only set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt100 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt100 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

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

- Run `2026-12-03T035538Z-b3b4`, whole run, recorded 2026-12-03T03:55:38Z.
- Terminal `terminal-simulator-vt100 0-unstable-2024-03-03` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `d60d4d08bb9cce6fb9f5f64235570ec493ca9aa7`
- Capture: VT100; 10 pt; renderer OpenGL renderer string: llvmpipe (LLVM 21.1.8, 256 bits); grid 24 × 80; crop 5 5 800 480; environment 5a0f6d3a782273c394909dde0b8b876af1534c5e8164f68ce3846dcd01b68464.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal does not answer DECRQM, so mode checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQSS, so setting checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQPSR, so cursor-state and tab-stop checks used other routes where a test offers one and were otherwise not scored.
- The terminal does not answer DECRQCRA checksums, so screen contents could not be read back from it.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.
