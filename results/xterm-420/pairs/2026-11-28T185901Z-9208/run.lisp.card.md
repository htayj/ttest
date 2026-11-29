# How xterm acting as a VT420 did against DEC VT220 (DEC Level 2)

xterm, the long-standing terminal for the X Window System, set to identify itself as a DEC VT420 (decTerminalID 420), in an 80×24 window. It stands in for a real VT420, and it is also the reference for xterm's own features and for reading the screen back with checksums.

This run recorded outcomes for 13 behaviours: 9 pass, 1 fail, 3 unobservable.

<sub>ttest scorecard · terminal `xterm-420` 412 · standard `dec-vt220`</sub>

Scope: declared claim.

## Summary

| outcome | behaviour | what it means |
|---|---|---|
| ✅ pass | [Asking the terminal where the cursor is](#ecma-48-reports-cpr-reply) | A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. |
| ✅ pass | [Switching the main character set](#ecma-35-designation-scs-into-g0-takes-effect-at-once) | A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. |
| ✅ pass | [Loading the second character set does not switch to it](#ecma-35-designation-scs-into-g1-waits-for-shift-out) | The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. |
| ✅ pass | [Flipping between the two character sets](#ecma-35-designation-locking-shifts-invoke-g0-and-g1) | With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. |
| ✅ pass | [Switching sets does not forget what was loaded](#ecma-35-designation-designation-survives-locking-shifts) | Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. |
| ❔ unobservable | [Using character slot G2 until switching back](#ecma-35-invocation-ls2-invokes-g2-until-shift-in) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ❔ unobservable | [Using character slot G2 for just one character](#ecma-35-invocation-ss2-invokes-g2-for-one-character) | A program can load line drawing into character slot G2 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 until switching back](#ecma-35-invocation-ls3-invokes-g3-until-shift-in) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ✅ pass | [Using character slot G3 for just one character](#ecma-35-invocation-ss3-invokes-g3-for-one-character) | A program can load line drawing into character slot G3 without replacing ordinary letters in G0. |
| ✅ pass | [Drawing boxes with the line-drawing characters](#dec-vt100-charset-special-graphics-draws-lines) | DEC terminals have a line-drawing character set. |
| ❌ fail | [The British character set shows a pound sign for #](#dec-vt100-charset-scs-uk-set-shows-pound) | The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. |
| ✅ pass | [Saving and restoring the character set](#dec-vt100-cursor-decsc-saves-character-set) | The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. |
| ❔ unobservable | [A soft reset brings back ordinary letters](#dec-vt220-reset-decstr-resets-character-sets) | Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. |

<a id="ecma-48-reports-cpr-reply"></a>

## ✅ Asking the terminal where the cursor is

A program can ask the terminal where the cursor is, and the terminal answers with a short coded reply giving the row and column, which reaches the program as if it had been typed. Shells and line editors use it to find where a prompt ended, and full-screen programs use it to learn the size of the screen.

**What you should see:** The cursor was moved into the gap of the brackets on row 6 (row 6, column 20) and the terminal was asked where it is. The line "Terminal answered:" shows its reply character by character and matches the line above it, "Correct answer: ESC \[ 6 ; 2 0 R" (row 6, column 20). A different reply means the terminal reported the wrong place; "(no answer)" means it never replied.

![Asking the terminal where the cursor is on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/14/captures/ecma-48-reports-cpr-reply--demo.png)

The picture has not been compared with an approved picture for this terminal.

This pass checks what the terminal stored and reported, not how the screen looks.

[Compare with the original](../../library/ecma-48/reports/cpr-reply/README.md)

<sub>`ecma-48/reports/cpr-reply` · status Awaiting re-verification (recorded: verified) · tests `ecma-48/reports/cpr-reply#answered` ✅, `ecma-48/reports/cpr-reply#home-is-one-one` ✅, `ecma-48/reports/cpr-reply#reports-position` ✅, `ecma-48/reports/cpr-reply#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g0-takes-effect-at-once"></a>

## ✅ Switching the main character set

A terminal has a few slots for character sets, and the one in use for ordinary text is called G0. A program can put a different set into G0, such as the DEC line-drawing set, and the very next characters it sends are shown from that set; putting ASCII back returns to ordinary letters.

**What you should see:** Row 6 shows a horizontal line of line-drawing segments followed by the word ascii in ordinary letters: the line was written as the letter q after the line-drawing set was put into G0, and ascii after ASCII was put back. When the switch is ignored, row 6 reads qqqqqqqqqqascii; when it is not undone, the word ascii is garbled into line pieces.

![Switching the main character set on xterm acting as a VT420, enlarged (test designate-special-graphics)](run.lisp.evidence/2026-11-28T185901Z-9208/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching the main character set on xterm acting as a VT420, enlarged (test designate-ascii-again)](run.lisp.evidence/2026-11-28T185901Z-9208/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching the main character set on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/3/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--demo.png)

Whole-screen captures for test designate-special-graphics: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/1/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-special-graphics-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test designate-ascii-again: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/2/captures/ecma-35-designation-scs-into-g0-takes-effect-at-once--designate-ascii-again-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *designate-special-graphics*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.
- Test *designate-ascii-again*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g0-takes-effect-at-once/README.md)

<sub>`ecma-35/designation/scs-into-g0-takes-effect-at-once` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again` ✅, `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-special-graphics`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#designate-ascii-again`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g0-takes-effect-at-once#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-scs-into-g1-waits-for-shift-out"></a>

## ✅ Loading the second character set does not switch to it

The second character-set slot, G1, can be loaded with a set such as line drawing ahead of time. Loading it changes nothing on its own; the terminal switches to it only when the program sends the "shift out" control. Programs load G1 once at start-up and then flip between the two sets cheaply.

**What you should see:** Row 6 reads qqqqqqqqqq in ordinary letters: the line-drawing set was loaded into G1 just before, but no shift was sent. Row 8 shows a horizontal line: the same q's written after the shift-out control. When loading G1 switches sets immediately, row 6 is a line too; when shift-out is ignored, row 8 shows q's.

![Loading the second character set does not switch to it on xterm acting as a VT420, enlarged (test no-effect-before-so)](run.lisp.evidence/2026-11-28T185901Z-9208/1/23/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Loading the second character set does not switch to it on xterm acting as a VT420, enlarged (test effect-after-so)](run.lisp.evidence/2026-11-28T185901Z-9208/1/24/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Loading the second character set does not switch to it on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/25/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--demo.png)

Whole-screen captures for test no-effect-before-so: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/23/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/23/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/23/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--no-effect-before-so-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test effect-after-so: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/24/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/24/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/24/captures/ecma-35-designation-scs-into-g1-waits-for-shift-out--effect-after-so-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *no-effect-before-so*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.
- Test *effect-after-so*: The cells the test wrote look exactly like this terminal's own ─│, pixel for pixel, and not like its qx. The ─│ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/scs-into-g1-waits-for-shift-out/README.md)

<sub>`ecma-35/designation/scs-into-g1-waits-for-shift-out` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so` ✅, `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#no-effect-before-so`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#effect-after-so`: (:route :glyph)
- Note from test `ecma-35/designation/scs-into-g1-waits-for-shift-out#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-locking-shifts-invoke-g0-and-g1"></a>

## ✅ Flipping between the two character sets

With ordinary letters in the first slot (G0) and line drawing in the second (G1), the shift-out control switches to the second set and shift-in switches back. The switch stays in effect for every following character, so a program can draw a whole frame and then return to text with two single-byte controls.

**What you should see:** Row 6 alternates: a short line, the word text, another short line, the word text. Each line was written as q's after shift-out and each word after shift-in, with line drawing in G1 and ASCII in G0. When the shifts are ignored, the row reads qqqqtextqqqqtext; when shift-in does not switch back, the words are garbled into line pieces.

![Flipping between the two character sets on xterm acting as a VT420, enlarged (test so-then-si)](run.lisp.evidence/2026-11-28T185901Z-9208/1/4/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on xterm acting as a VT420, enlarged (test shift-lasts)](run.lisp.evidence/2026-11-28T185901Z-9208/1/5/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Flipping between the two character sets on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/6/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--demo.png)

Whole-screen captures for test so-then-si: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/4/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/4/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/4/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--so-then-si-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test shift-lasts: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/5/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/5/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/5/captures/ecma-35-designation-locking-shifts-invoke-g0-and-g1--shift-lasts-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *so-then-si*: The cells the test wrote look exactly like this terminal's own ─q, pixel for pixel, and not like its qq or its ──. The ─q was also checked against the pinned font.
- Test *shift-lasts*: The rows the test wrote look exactly like this terminal's own ─── / │, pixel for pixel, and not like its qqq / x. The ─── / │ was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/locking-shifts-invoke-g0-and-g1/README.md)

<sub>`ecma-35/designation/locking-shifts-invoke-g0-and-g1` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts` ✅, `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#so-then-si`: (:route :glyph)
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#shift-lasts`: (:route :glyph)
- Note from test `ecma-35/designation/locking-shifts-invoke-g0-and-g1#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-designation-designation-survives-locking-shifts"></a>

## ✅ Switching sets does not forget what was loaded

Flipping back and forth between the two character-set slots does not empty them: the line-drawing set loaded into the second slot is still there after any number of switches, until the program loads something else. Programs load the set once and rely on it staying loaded.

**What you should see:** Rows 6, 7 and 8 each show a short horizontal line: each was written as q's after a shift-out, with shift-ins and shift-outs in between but the line-drawing set loaded into G1 only once, before row 6. Row 10 reads qqqq in ordinary letters: ASCII was loaded into G1 before it. When a shift forgets the loaded set, rows 7 and 8 show q's.

![Switching sets does not forget what was loaded on xterm acting as a VT420, enlarged (test after-several-shifts)](run.lisp.evidence/2026-11-28T185901Z-9208/1/26/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching sets does not forget what was loaded on xterm acting as a VT420, enlarged (test until-redesignated)](run.lisp.evidence/2026-11-28T185901Z-9208/1/27/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Switching sets does not forget what was loaded on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/28/captures/ecma-35-designation-designation-survives-locking-shifts--demo.png)

Whole-screen captures for test after-several-shifts: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/26/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/26/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/26/captures/ecma-35-designation-designation-survives-locking-shifts--after-several-shifts-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test until-redesignated: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/27/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/27/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/27/captures/ecma-35-designation-designation-survives-locking-shifts--until-redesignated-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *after-several-shifts*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.
- Test *until-redesignated*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/ecma-35/designation/designation-survives-locking-shifts/README.md)

<sub>`ecma-35/designation/designation-survives-locking-shifts` · status Awaiting re-verification (recorded: verified-provisional) · tests `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts` ✅, `ecma-35/designation/designation-survives-locking-shifts#until-redesignated` ✅, `ecma-35/designation/designation-survives-locking-shifts#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/designation/designation-survives-locking-shifts#after-several-shifts`: (:route :glyph)
- Note from test `ecma-35/designation/designation-survives-locking-shifts#until-redesignated`: (:route :glyph)
- Note from test `ecma-35/designation/designation-survives-locking-shifts#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="ecma-35-invocation-ls2-invokes-g2-until-shift-in"></a>

## ❔ Using character slot G2 until switching back

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 until switching back on xterm acting as a VT420, enlarged (test scored)](run.lisp.evidence/2026-11-28T185901Z-9208/1/29/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G2 until switching back on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/30/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 until switching back on xterm acting as a VT420, enlarged (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/30/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/29/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/29/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/29/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/30/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/30/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/30/captures/ecma-35-invocation-ls2-invokes-g2-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The check could not run: the terminal did not draw the reference ──q the way it did in a clean state (see the enlarged picture).
- Test *demo*: The check could not run: the terminal did not draw the reference ──q the way it did in a clean state (see the enlarged picture).

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls2-invokes-g2-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls2-invokes-g2-until-shift-in` · status draft · tests `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored` ❔, `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ls2-invokes-g2-until-shift-in#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ss2-invokes-g2-for-one-character"></a>

## ❔ Using character slot G2 for just one character

A program can load line drawing into character slot G2 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G2 for just one character on xterm acting as a VT420, enlarged (test scored)](run.lisp.evidence/2026-11-28T185901Z-9208/1/31/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![Using character slot G2 for just one character on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/32/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G2 for just one character on xterm acting as a VT420, enlarged (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/32/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/31/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/31/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/31/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/32/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/32/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/32/captures/ecma-35-invocation-ss2-invokes-g2-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

- Test *scored*: The check could not run: the terminal did not draw the reference ─qq the way it did in a clean state (see the enlarged picture).
- Test *demo*: The check could not run: the terminal did not draw the reference ─qq the way it did in a clean state (see the enlarged picture).

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss2-invokes-g2-for-one-character/README.md)

<sub>`ecma-35/invocation/ss2-invokes-g2-for-one-character` · status draft · tests `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored` ❔, `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ss2-invokes-g2-for-one-character#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ls3-invokes-g3-until-shift-in"></a>

## ✅ Using character slot G3 until switching back

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A locking shift selects that slot for following text; shift-in returns to ordinary letters.

**What you should see:** Row 6 shows two joined horizontal line segments followed by one ordinary q letter. All three characters were sent as q; the first two used the selected slot, and shift-in restored ordinary text before the third. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 until switching back on xterm acting as a VT420, enlarged (test scored)](run.lisp.evidence/2026-11-28T185901Z-9208/1/33/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G3 until switching back on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/34/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 until switching back on xterm acting as a VT420, enlarged (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/34/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/33/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/33/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/33/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/34/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/34/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/34/captures/ecma-35-invocation-ls3-invokes-g3-until-shift-in--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ──q, pixel for pixel, and not like its qqq or its ───. The ──q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ls3-invokes-g3-until-shift-in/README.md)

<sub>`ecma-35/invocation/ls3-invokes-g3-until-shift-in` · status draft · tests `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored` ✅, `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ls3-invokes-g3-until-shift-in#demo`: (:route :glyph)

</details>

<a id="ecma-35-invocation-ss3-invokes-g3-for-one-character"></a>

## ✅ Using character slot G3 for just one character

A program can load line drawing into character slot G3 without replacing ordinary letters in G0. A single shift borrows one character from that slot and then returns to the previous set automatically.

**What you should see:** Row 6 shows one horizontal line segment followed by two ordinary q letters. All three characters were sent as q; only the first used the borrowed character slot. The EXPECTED row below is a plain-language guide, not another character-set trial.

![Using character slot G3 for just one character on xterm acting as a VT420, enlarged (test scored)](run.lisp.evidence/2026-11-28T185901Z-9208/1/35/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Using character slot G3 for just one character on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/36/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![Using character slot G3 for just one character on xterm acting as a VT420, enlarged (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/36/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

Whole-screen captures for test scored: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/35/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/35/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/35/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--scored-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/36/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/36/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/36/captures/ecma-35-invocation-ss3-invokes-g3-for-one-character--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *scored*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.
- Test *demo*: The cells the test wrote look exactly like this terminal's own ─qq, pixel for pixel, and not like its qqq or its ─── or its ──q. The ─qq was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/ecma-35/invocation/ss3-invokes-g3-for-one-character/README.md)

<sub>`ecma-35/invocation/ss3-invokes-g3-for-one-character` · status draft · tests `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored` ✅, `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#scored`: (:route :glyph)
- Note from test `ecma-35/invocation/ss3-invokes-g3-for-one-character#demo`: (:route :glyph)

</details>

<a id="dec-vt100-charset-special-graphics-draws-lines"></a>

## ✅ Drawing boxes with the line-drawing characters

DEC terminals have a line-drawing character set. After switching to it, some lowercase letters appear as pieces of lines and corners, which programs use to draw boxes, menus and tables. A terminal that gets the mapping wrong draws broken frames or plain letters.

**What you should see:** A closed rectangular frame with a vertical divider down its middle and a crossing where a horizontal divider meets it, drawn with continuous lines and corners. Below it, the eleven letters j k l m n q t u v w x are each followed by the piece they stand for. When the set is not supported, the frame shows as plain letters such as lqqqk and x.

![Drawing boxes with the line-drawing characters on xterm acting as a VT420, enlarged (test line-pieces)](run.lisp.evidence/2026-11-28T185901Z-9208/1/15/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Drawing boxes with the line-drawing characters on xterm acting as a VT420, enlarged (test ascii-unaffected)](run.lisp.evidence/2026-11-28T185901Z-9208/1/16/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Drawing boxes with the line-drawing characters on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/17/captures/dec-vt100-charset-special-graphics-draws-lines--demo.png)

Whole-screen captures for test line-pieces: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/15/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/15/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/15/captures/dec-vt100-charset-special-graphics-draws-lines--line-pieces-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test ascii-unaffected: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/16/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/16/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/16/captures/dec-vt100-charset-special-graphics-draws-lines--ascii-unaffected-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *line-pieces*: The cells the test wrote look exactly like this terminal's own ┘┐┌└┼─├┤┴┬│, pixel for pixel, and not like its jklmnqtuvwx. The ┘┐┌└┼─├┤┴┬│ was also checked against the pinned font.
- Test *ascii-unaffected*: The cells the test wrote look exactly like this terminal's own ABC, pixel for pixel. The ABC was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/charset/special-graphics-draws-lines/README.md)

<sub>`dec-vt100/charset/special-graphics-draws-lines` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/charset/special-graphics-draws-lines#line-pieces` ✅, `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected` ✅, `dec-vt100/charset/special-graphics-draws-lines#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `dec-vt100/charset/special-graphics-draws-lines#line-pieces`: (:route :glyph)
- Note from test `dec-vt100/charset/special-graphics-draws-lines#ascii-unaffected`: (:route :glyph)
- Note from test `dec-vt100/charset/special-graphics-draws-lines#demo`: checksum route cannot read U+250C
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt100-charset-scs-uk-set-shows-pound"></a>

## ❌ The British character set shows a pound sign for #

The VT100 has a British variant of its character set, which is ASCII with one change: the # key and code show the pound sign £. British users and programs written for them select it so that prices come out right.

**What you should see:** Row 6 reads "£1ABC": the line was written with the British set selected, using # for the pound sign, and the letters ABC look the same as in ordinary text. When the set is not supported, it reads "#1ABC".

![The British character set shows a pound sign for # on xterm acting as a VT420, enlarged (test pound)](run.lisp.evidence/2026-11-28T185901Z-9208/1/18/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

![The British character set shows a pound sign for # on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/19/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s1.png)

*The screen as the demo left it, captured just before ttest added its reference characters for the comparison.*

![The British character set shows a pound sign for # on xterm acting as a VT420, enlarged (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/19/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters. Red outlines mark pixels that differ from the cells the test wrote.*

Whole-screen captures for test pound: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/18/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/18/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/18/captures/dec-vt100-charset-scs-uk-set-shows-pound--pound-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test demo: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/19/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/19/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/19/captures/dec-vt100-charset-scs-uk-set-shows-pound--demo-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**What went wrong**

- Test *pound*: The cells show the same picture this terminal draws for #1#, where £1£ was expected. The pinned font agrees.
- Test *demo*: The cells show the same picture this terminal draws for #1ABC, where £1ABC was expected. The pinned font agrees.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

[Compare with the original](../../library/dec-vt100/charset/scs-uk-set-shows-pound/README.md)

<sub>`dec-vt100/charset/scs-uk-set-shows-pound` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/charset/scs-uk-set-shows-pound#pound` ❌, `dec-vt100/charset/scs-uk-set-shows-pound#demo` ❌</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#pound`: (:route :glyph)
- Note from test `dec-vt100/charset/scs-uk-set-shows-pound#demo`: (:route :glyph)

</details>

<a id="dec-vt100-cursor-decsc-saves-character-set"></a>

## ✅ Saving and restoring the character set

The terminal also remembers which character set is in use when a program saves the cursor, for example the line-drawing set used to draw boxes, and brings it back on restore. A program can switch to plain letters to write a label and return to drawing lines just by restoring.

**What you should see:** Row 6 ends in a horizontal line of four line-drawing segments (────) and row 8 ends in the four letters qqqq. The line was written after restoring a cursor saved while the line-drawing set was selected (plain letters were selected in between); the letters after restoring a cursor saved with plain letters selected. When the set is not restored, row 6 shows qqqq, or row 8 shows a line.

![Saving and restoring the character set on xterm acting as a VT420, enlarged (test restores-line-drawing)](run.lisp.evidence/2026-11-28T185901Z-9208/1/20/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Saving and restoring the character set on xterm acting as a VT420, enlarged (test restores-ascii)](run.lisp.evidence/2026-11-28T185901Z-9208/1/21/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![Saving and restoring the character set on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/22/captures/dec-vt100-cursor-decsc-saves-character-set--demo.png)

Whole-screen captures for test restores-line-drawing: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/20/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/20/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/20/captures/dec-vt100-cursor-decsc-saves-character-set--restores-line-drawing-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test restores-ascii: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/21/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/21/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/21/captures/dec-vt100-cursor-decsc-saves-character-set--restores-ascii-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

- Test *restores-line-drawing*: The cell the test wrote looks exactly like this terminal's own ─, pixel for pixel, and not like its q. The ─ was also checked against the pinned font.
- Test *restores-ascii*: The cell the test wrote looks exactly like this terminal's own q, pixel for pixel, and not like its ─. The q was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt100/cursor/decsc-saves-character-set/README.md)

<sub>`dec-vt100/cursor/decsc-saves-character-set` · status Awaiting re-verification (recorded: verified-provisional) · tests `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing` ✅, `dec-vt100/cursor/decsc-saves-character-set#restores-ascii` ✅, `dec-vt100/cursor/decsc-saves-character-set#demo` ✅</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-line-drawing`: (:route :glyph)
- Note from test `dec-vt100/cursor/decsc-saves-character-set#restores-ascii`: (:route :glyph)
- Note from test `dec-vt100/cursor/decsc-saves-character-set#demo`: checksum route cannot read U+2500
- Picture check for snapshot default: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

<a id="dec-vt220-reset-decstr-resets-character-sets"></a>

## ❔ A soft reset brings back ordinary letters

Terminals can switch to a line-drawing alphabet, in which letters such as q and x show up as pieces of boxes. A soft reset must switch back to the ordinary alphabet, or a program that crashed while drawing boxes would leave every later letter turned into lines.

**What you should see:** The before-reset picture shows the letters lqqk as the top of a small box on row 6; rows 8 and 9 are still blank. In after-reset, row 6 still shows the box top, while rows 8 and 9 must show the plain letters lqqk. Row 8 tries a soft reset after redefining the normal alphabet; row 9 tries another reset after switching to a second alphabet. A terminal that keeps the line-drawing alphabet draws box pieces on row 8 or row 9 instead.

![A soft reset brings back ordinary letters on xterm acting as a VT420, enlarged (test g0-designation)](run.lisp.evidence/2026-11-28T185901Z-9208/1/7/captures/dec-vt220-reset-decstr-resets-character-sets--g0-designation-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![A soft reset brings back ordinary letters on xterm acting as a VT420, enlarged (test locking-shift)](run.lisp.evidence/2026-11-28T185901Z-9208/1/8/captures/dec-vt220-reset-decstr-resets-character-sets--locking-shift-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![A soft reset brings back ordinary letters on xterm acting as a VT420, enlarged (test designation-and-shift)](run.lisp.evidence/2026-11-28T185901Z-9208/1/9/captures/dec-vt220-reset-decstr-resets-character-sets--designation-and-shift-glyph.png)

*Enlarged six times. The first panel shows the cells as the test left them. The following panels show this terminal's own drawing of each candidate, made in the same screenshot, and the pinned font's drawing of the expected characters.*

![A soft reset brings back ordinary letters on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/10/captures/dec-vt220-reset-decstr-resets-character-sets--demo-before-reset.png)

![A soft reset brings back ordinary letters on xterm acting as a VT420 (test demo)](run.lisp.evidence/2026-11-28T185901Z-9208/1/10/captures/dec-vt220-reset-decstr-resets-character-sets--demo-after-reset.png)

Whole-screen captures for test g0-designation: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/7/captures/dec-vt220-reset-decstr-resets-character-sets--g0-designation-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/7/captures/dec-vt220-reset-decstr-resets-character-sets--g0-designation-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/7/captures/dec-vt220-reset-decstr-resets-character-sets--g0-designation-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test locking-shift: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/8/captures/dec-vt220-reset-decstr-resets-character-sets--locking-shift-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/8/captures/dec-vt220-reset-decstr-resets-character-sets--locking-shift-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/8/captures/dec-vt220-reset-decstr-resets-character-sets--locking-shift-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

Whole-screen captures for test designation-and-shift: before the test <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/9/captures/dec-vt220-reset-decstr-resets-character-sets--designation-and-shift-glyph-s0.png" alt="Whole screen before the test" width="240">; as the test left it <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/9/captures/dec-vt220-reset-decstr-resets-character-sets--designation-and-shift-glyph-s1.png" alt="Whole screen as the test left it" width="240">; with the reference characters added <img src="run.lisp.evidence/2026-11-28T185901Z-9208/1/9/captures/dec-vt220-reset-decstr-resets-character-sets--designation-and-shift-glyph-s2.png" alt="Whole screen with the reference characters added" width="240">.

**Why this could not be scored**

The demo still ran to take the picture above. No automatic check confirmed it, so judge the picture against *What you should see*.

- Test *demo*: the test could not determine which glyph the terminal drew

- Test *g0-designation*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.
- Test *locking-shift*: The cells the test wrote look exactly like this terminal's own qx, pixel for pixel, and not like its ─│. The qx was also checked against the pinned font.
- Test *designation-and-shift*: The rows the test wrote look exactly like this terminal's own lqqk / lqqk, pixel for pixel, and not like its ┌──┐ / lqqk or its lqqk / ┌──┐ or its ┌──┐ / ┌──┐. The lqqk / lqqk was also checked against the pinned font.

This checks which character the terminal chose to draw, by comparing against the terminal's own drawing of that character in the same picture. It does not judge the font's shape and it does not read stored cell contents.

The picture has not been compared with an approved picture for this terminal.

[Compare with the original](../../library/dec-vt220/reset/decstr-resets-character-sets/README.md)

<sub>`dec-vt220/reset/decstr-resets-character-sets` · status draft · tests `dec-vt220/reset/decstr-resets-character-sets#g0-designation` ✅, `dec-vt220/reset/decstr-resets-character-sets#locking-shift` ✅, `dec-vt220/reset/decstr-resets-character-sets#designation-and-shift` ✅, `dec-vt220/reset/decstr-resets-character-sets#demo` ❔</sub>

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.
- Note from test `dec-vt220/reset/decstr-resets-character-sets#g0-designation`: (:route :glyph)
- Note from test `dec-vt220/reset/decstr-resets-character-sets#locking-shift`: (:route :glyph)
- Note from test `dec-vt220/reset/decstr-resets-character-sets#designation-and-shift`: (:route :glyph)
- Note from test `dec-vt220/reset/decstr-resets-character-sets#demo`: no route: needs one of :grid
- Picture check for snapshot before-reset: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot before-reset: visual-unconfirmed (capture has no reviewed regression comparison).
- Picture check for snapshot after-reset: visual-unconfirmed (Baseline or capture unavailable, incompatible or invalid; no visual verdict.).
- Picture check for snapshot after-reset: visual-unconfirmed (capture has no reviewed regression comparison).

</details>

## The numbers

**Det-score** is the share of behaviours with a definite answer that passed: passes divided by passes, failures, documented deviations and missing required features. It shows as — when fewer than 10 behaviours had a definite answer, because a percentage of so few would mislead.

**Coverage** is the share of the behaviours that apply to this terminal whose outcome could be determined at all; the rest could not be observed or the test hit an error.

The **headline set** counts only behaviours whose sources have been checked and verified; the **provisional set** also counts behaviours still being verified, so it is less certain. Neither set counts behaviours awaiting re-verification.

Each table has one row for the whole standard and one row per standard its behaviours come from; *(own)* marks the behaviours that standard defines itself or changes for this one, and another standard appears only when it contributes behaviours to that set. The columns count behaviours: *n* in the set, then *pass*, *fail*, *dev* (deviates in a documented way), *unsup* (a required feature is missing), *unobs* (could not be observed), *n/a* (does not apply to this terminal) and *err* (the test could not run).

The **probe** records what the terminal said about itself when asked (its device attributes, version and screen size); it is reported, never scored.

The **by DEC level** tables count the same behaviours again, split by the DEC conformance level at which each first appears: Level 1 is the VT102, Level 2 the VT220, Level 3 the VT320, Level 4 the VT420 and Level 5 the VT520. The cumulative row adds the levels up. This terminal's device attributes claim Level 4; a row above that is marked *not claimed on the wire*. Passes on such a row show a terminal doing more than it claims; ttest reports that and draws no verdict from it.

### Headline set

Statuses counted: verified.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| dec-vt220 (own) | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

**Headline set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| L2 dec-vt220 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| cumulative L1–L2 | — | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |

### Provisional set

Statuses counted: verified, verified-provisional, draft.

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| dec-vt220 | — (2/2, n<10) | 40% (2/5) | 5 | 2 | 0 | 0 | 0 | 3 | 0 | 0 |
| dec-vt220 (own) | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| ecma-35 (own) | — (2/2, n<10) | 50% (2/4) | 4 | 2 | 0 | 0 | 0 | 2 | 0 | 0 |

**Provisional set by DEC level**

| row | det-score | coverage | n | pass | fail | dev | unsup | unobs | n/a | err |
|---|---|---|--:|--:|--:|--:|--:|--:|--:|--:|
| L1 dec-vt102 | — (2/2, n<10) | 50% (2/4) | 4 | 2 | 0 | 0 | 0 | 2 | 0 | 0 |
| L2 dec-vt220 | — | 0% (0/1) | 1 | 0 | 0 | 0 | 0 | 1 | 0 | 0 |
| cumulative L1–L2 | — (2/2, n<10) | 40% (2/5) | 5 | 2 | 0 | 0 | 0 | 3 | 0 | 0 |

### Probe

| | |
|---|---|
| device attributes (DA1) | `?64;1;2;6;9;15;16;17;18;21;22;28;29c` |
| secondary device attributes (DA2) | `>41;412;0c` |
| version (XTVERSION) | `XTerm(412)` |
| screen size | 24 rows × 80 columns, found by asking the window size |
| DEC level claimed on the wire | Level 4 |
| mode report (DECRQM) | `:answered` |
| setting report (DECRQSS) | `:answered` |
| cursor and tab-stop report (DECRQPSR) | `:answered` |
| xterm policy (OSC 60/61) | `(:allowed ("allowColorOps" "allowFontOps" "allowMouseOps" "allowTcapOps" "allowTitleOps" "allowWindowOps") :disallowed-window-ops ("GetIconTitle" "GetWinTitle" "SetXprop" "GetSelection" "SetSelection" "GetChecksum"))` |
| screen checksum (DECRQCRA) | `(:calibrated :negated t :erased 0 :space 32 :attributes (:reverse 32 :underline 16 :bold 128 :blink 64 :invisible 8) :protected 4 :pid-echo t)` |

<details><summary>About this capture</summary>

- Run `2026-11-28T185901Z-9208`, whole run, recorded 2026-11-28T18:59:01Z.
- Terminal `xterm-420 412` · backend `tty` · nixpkgs `d5cc6833999746cffdfe0598f7bc801a57b887a9` · catalog `uncommitted`
- Capture: XTERM; 12 pt; renderer X11 Xft; grid 24 × 80; crop 0 0 800 456; environment 762ecbb2e36abbb1df459de9a8ca80af0f42bb5242f89c3c777c87a442883aba.

</details>

**How ttest looked at the terminal**

- The terminal answers cursor position reports (CPR), so cursor checks were read back directly.
- The terminal answers DECRQM, so mode checks were read back directly.
- The terminal answers DECRQSS, so setting checks were read back directly.
- The terminal answers DECRQPSR, so cursor-state and tab-stop checks were read back directly.
- The terminal answers DECRQCRA checksums and ttest calibrated their recipe, so screen contents were read back one cell at a time.
- For character-set checks, ttest compares the cells the test wrote with this terminal's own reference characters in the same screenshot. Only decisive comparisons that agree with the pinned font are scored.

<sub>Checksum readback (DECRQCRA) sums character codes, so it cannot read characters above code 255, wide characters, combining sequences, or glyphs from a translated character set (the line-drawing set reports the letter l, not ┌); checks that need those use another route or are not scored this way. Only the reply's shape and whether equal text gives equal sums are scored as behaviours; the recipe itself is calibrated, not judged.</sub>
